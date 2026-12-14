package com.railmind.common;

import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.annotation.Order;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.time.Instant;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Component
@Order(2)
public class RateLimitFilter extends OncePerRequestFilter {
    private final Map<String, Window> windows = new ConcurrentHashMap<>();
    private final int unauthenticatedLimit;
    private final int authenticatedLimit;
    private final int authenticationEndpointLimit;
    private final long windowSeconds;
    private final ObjectMapper mapper = new ObjectMapper();

    public RateLimitFilter(
            @Value("${railmind.rate-limit.unauthenticated-limit:60}") int unauthenticatedLimit,
            @Value("${railmind.rate-limit.authenticated-limit:300}") int authenticatedLimit,
            @Value("${railmind.rate-limit.authentication-endpoint-limit:20}") int authenticationEndpointLimit,
            @Value("${railmind.rate-limit.window-seconds:60}") long windowSeconds) {
        this.unauthenticatedLimit = unauthenticatedLimit;
        this.authenticatedLimit = authenticatedLimit;
        this.authenticationEndpointLimit = authenticationEndpointLimit;
        this.windowSeconds = windowSeconds;
    }

    @Override
    protected void doFilterInternal(jakarta.servlet.http.HttpServletRequest request,
                                    HttpServletResponse response,
                                    FilterChain filterChain) throws ServletException, IOException {
        String path = request.getRequestURI();
        if (path.startsWith("/actuator/health") || path.startsWith("/actuator/info")
                || path.startsWith("/actuator/prometheus")) {
            filterChain.doFilter(request, response);
            return;
        }

        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        boolean authenticated = authentication != null && authentication.isAuthenticated()
                && !"anonymousUser".equals(authentication.getPrincipal());
        String key = (authenticated ? "user:" + authentication.getName() : "ip:" + request.getRemoteAddr())
                + ":" + (isAuthSensitive(path) ? "auth" : "api");
        boolean authSensitive = isAuthSensitive(path);
        int limit = authSensitive ? authenticationEndpointLimit
                : authenticated ? authenticatedLimit : unauthenticatedLimit;

        long now = Instant.now().toEpochMilli();
        Window window = windows.compute(key, (k, existing) -> {
            if (existing == null || now - existing.startedAt >= windowSeconds * 1000) {
                return new Window(now, 1);
            }
            existing.count++;
            return existing;
        });
        if (window.count > limit) {
            response.setStatus(429);
            response.setContentType("application/json");
            response.setHeader("Retry-After", String.valueOf(windowSeconds));
            mapper.writeValue(response.getOutputStream(),
                    ApiError.of(429, "RATE_LIMITED", "Too many requests. Please try again later.", path));
            return;
        }
        filterChain.doFilter(request, response);
    }

    private boolean isAuthSensitive(String path) {
        return path.startsWith("/api/v1/auth/login") || path.startsWith("/api/v1/auth/refresh");
    }

    private static final class Window {
        private final long startedAt;
        private int count;
        private Window(long startedAt, int count) {
            this.startedAt = startedAt;
            this.count = count;
        }
    }
}
