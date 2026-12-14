package com.railmind.auth;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Service;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Date;
import java.util.Arrays;
import java.util.List;
import java.util.UUID;

/**
 * Issues and validates short-lived access tokens and longer-lived refresh tokens.
 * Both are signed JWTs; refresh tokens carry a "type":"refresh" claim so an access
 * token can never be replayed as a refresh token.
 */
@Service
public class JwtService {

    private final SecretKey key;
    private final long accessTtlMinutes;
    private final long refreshTtlDays;
    private static final List<String> UNSAFE_SECRETS = List.of(
            "dev-only-change-me-dev-only-change-me-32bytes-min",
            "change-me",
            "secret",
            "railmind-default-secret",
            "railmind-local-development-only-secret-change-me"
    );

    public JwtService(
            @Value("${railmind.jwt.secret}") String secret,
            @Value("${railmind.jwt.access-token-ttl-minutes}") long accessTtlMinutes,
            @Value("${railmind.jwt.refresh-token-ttl-days}") long refreshTtlDays,
            Environment environment
    ) {
        boolean developmentProfile = Arrays.asList(environment.getActiveProfiles()).stream()
                .anyMatch(profile -> profile.equals("dev") || profile.equals("test"));
        boolean unsafe = secret == null || secret.isBlank()
                || secret.length() < 32
                || UNSAFE_SECRETS.contains(secret);
        if (unsafe && !developmentProfile) {
            throw new IllegalStateException("RAILMIND_JWT_SECRET must be configured with a secure value outside dev/test profiles.");
        }
        this.key = Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8));
        this.accessTtlMinutes = accessTtlMinutes;
        this.refreshTtlDays = refreshTtlDays;
    }

    public String generateAccessToken(User user) {
        Instant now = Instant.now();
        return Jwts.builder()
                .id(UUID.randomUUID().toString())
                .subject(user.getEmail())
                .claim("uid", user.getId())
                .claim("roles", user.getRoles())
                .claim("type", "access")
                .issuedAt(Date.from(now))
                .expiration(Date.from(now.plus(accessTtlMinutes, ChronoUnit.MINUTES)))
                .signWith(key, SignatureAlgorithm.HS256)
                .compact();
    }

    public String generateRefreshToken(User user) {
        Instant now = Instant.now();
        return Jwts.builder()
                .id(UUID.randomUUID().toString())
                .subject(user.getEmail())
                .claim("uid", user.getId())
                .claim("type", "refresh")
                .issuedAt(Date.from(now))
                .expiration(Date.from(now.plus(refreshTtlDays, ChronoUnit.DAYS)))
                .signWith(key, SignatureAlgorithm.HS256)
                .compact();
    }

    public long accessTokenTtlSeconds() {
        return accessTtlMinutes * 60;
    }

    public Claims parseClaims(String token) {
        return Jwts.parser().verifyWith(key).build().parseSignedClaims(token).getPayload();
    }

    public boolean isRefreshToken(Claims claims) {
        return "refresh".equals(claims.get("type", String.class));
    }

    public String extractEmail(String token) {
        return parseClaims(token).getSubject();
    }

    /** SHA-256 hex digest, used so refresh tokens are stored/looked-up by hash, never in raw form. */
    public String hashToken(String token) {
        try {
            java.security.MessageDigest digest = java.security.MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(token.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) sb.append(String.format("%02x", b));
            return sb.toString();
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new IllegalStateException("SHA-256 not available", e);
        }
    }

    public Instant refreshTokenExpiry() {
        return Instant.now().plus(refreshTtlDays, ChronoUnit.DAYS);
    }
}
