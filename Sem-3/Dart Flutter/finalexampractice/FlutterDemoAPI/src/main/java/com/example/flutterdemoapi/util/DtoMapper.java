package com.example.flutterdemoapi.util;

import com.example.flutterdemoapi.dto.AuthResponse;
import com.example.flutterdemoapi.dto.ProductRequest;
import com.example.flutterdemoapi.dto.ProductResponse;
import com.example.flutterdemoapi.entity.Product;
import com.example.flutterdemoapi.entity.User;

/**
 * Helper methods for converting between JPA entities and API DTOs.
 */
public final class DtoMapper {

    private DtoMapper() {
    }

    public static AuthResponse toAuthResponse(User user) {
        return new AuthResponse(
                user.getId(),
                user.getName(),
                user.getEmail(),
                user.getUsername()
        );
    }

    public static ProductResponse toProductResponse(Product product) {
        return new ProductResponse(
                product.getId(),
                product.getName(),
                product.getDescription(),
                product.getPrice(),
                product.getCategory(),
                product.getImageUrl(),
                product.getStock()
        );
    }

    public static void copyRequestToProduct(ProductRequest request, Product target) {
        target.setName(request.getName().trim());
        target.setDescription(request.getDescription().trim());
        target.setPrice(request.getPrice());
        target.setCategory(request.getCategory().trim());
        target.setImageUrl(request.getImageUrl().trim());
        target.setStock(request.getStock());
    }
}
