package com.railmind.auth;

import org.junit.jupiter.api.Test;
import org.springframework.mock.env.MockEnvironment;

import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.assertThatCode;

class JwtServiceConfigurationTest {
    @Test
    void rejectsUnsafeSecretOutsideDevelopmentProfiles() {
        MockEnvironment environment = new MockEnvironment();
        assertThatThrownBy(() -> new JwtService("change-me", 15, 7, environment))
                .isInstanceOf(IllegalStateException.class)
                .hasMessageContaining("JWT_SECRET");
    }

    @Test
    void allowsDevelopmentProfile() {
        MockEnvironment environment = new MockEnvironment();
        environment.setActiveProfiles("dev");
        assertThatCode(() -> new JwtService("railmind-local-development-only-secret-change-me", 15, 7, environment))
                .doesNotThrowAnyException();
    }
}
