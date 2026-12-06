package com.example.flutterdemoapi.service;

import com.example.flutterdemoapi.dto.AuthResponse;
import com.example.flutterdemoapi.dto.LoginRequest;
import com.example.flutterdemoapi.dto.RegisterRequest;
import com.example.flutterdemoapi.entity.User;
import com.example.flutterdemoapi.exception.DuplicateResourceException;
import com.example.flutterdemoapi.exception.InvalidCredentialsException;
import com.example.flutterdemoapi.repository.UserRepository;
import com.example.flutterdemoapi.util.DtoMapper;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

/**
 * Business logic for user registration, login verification, and logout.
 */
@Service
public class AuthService {

    private final UserRepository userRepository;
    private final BCryptPasswordEncoder passwordEncoder;

    public AuthService(UserRepository userRepository, BCryptPasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    public AuthResponse register(RegisterRequest request) {
        String normalizedEmail = request.getEmail().trim();
        String normalizedUsername = request.getUsername().trim();

        if (userRepository.existsByEmailIgnoreCase(normalizedEmail)) {
            throw new DuplicateResourceException("Email is already registered");
        }
        if (userRepository.existsByUsernameIgnoreCase(normalizedUsername)) {
            throw new DuplicateResourceException("Username is already taken");
        }

        User user = new User(
                request.getName().trim(),
                normalizedEmail,
                normalizedUsername,
                passwordEncoder.encode(request.getPassword())
        );

        User savedUser = userRepository.save(user);
        return DtoMapper.toAuthResponse(savedUser);
    }

    public AuthResponse login(LoginRequest request) {
        String username = request.getUsername().trim();
        User user = userRepository.findByUsernameIgnoreCase(username)
                .orElseThrow(() -> new InvalidCredentialsException("Invalid username or password"));

        if (!passwordEncoder.matches(request.getPassword(), user.getPassword())) {
            throw new InvalidCredentialsException("Invalid username or password");
        }

        return DtoMapper.toAuthResponse(user);
    }
}
