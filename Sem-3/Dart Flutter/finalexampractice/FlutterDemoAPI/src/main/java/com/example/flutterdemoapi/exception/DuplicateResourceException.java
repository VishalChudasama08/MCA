package com.example.flutterdemoapi.exception;

/**
 * Thrown when attempting to register with an already used email or username.
 */
public class DuplicateResourceException extends RuntimeException {

    public DuplicateResourceException(String message) {
        super(message);
    }
}
