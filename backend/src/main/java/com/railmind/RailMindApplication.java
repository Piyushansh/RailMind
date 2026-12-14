package com.railmind;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@EnableScheduling
@EnableJpaRepositories(basePackages = "com.railmind", considerNestedRepositories = true)
public class RailMindApplication {
    public static void main(String[] args) {
        SpringApplication.run(RailMindApplication.class, args);
    }
}
