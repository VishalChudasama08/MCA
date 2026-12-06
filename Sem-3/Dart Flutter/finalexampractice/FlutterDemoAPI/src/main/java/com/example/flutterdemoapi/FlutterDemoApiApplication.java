package com.example.flutterdemoapi;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * Main entry point for the FlutterDemoAPI Spring Boot application.
 */
@SpringBootApplication
public class FlutterDemoApiApplication {

    public static void main(String[] args) {
        SpringApplication.run(FlutterDemoApiApplication.class, args);
    }

    @Bean
    public BCryptPasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}
