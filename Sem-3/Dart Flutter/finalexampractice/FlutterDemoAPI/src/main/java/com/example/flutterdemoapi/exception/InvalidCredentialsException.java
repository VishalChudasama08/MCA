package com.example.flutterdemoapi.exception;

/**
 * Thrown when login credentials do not match any user record.
 */
public class InvalidCredentialsException extends RuntimeException {

    public InvalidCredentialsException(String message) {
        super(message);
    }
}
