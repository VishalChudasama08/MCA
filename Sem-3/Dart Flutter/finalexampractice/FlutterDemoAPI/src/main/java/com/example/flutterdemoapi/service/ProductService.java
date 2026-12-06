package com.example.flutterdemoapi.service;

import com.example.flutterdemoapi.dto.ProductRequest;
import com.example.flutterdemoapi.dto.ProductResponse;
import com.example.flutterdemoapi.entity.Product;
import com.example.flutterdemoapi.exception.ResourceNotFoundException;
import com.example.flutterdemoapi.repository.ProductRepository;
import com.example.flutterdemoapi.util.DtoMapper;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * Business logic for product CRUD operations.
 */
@Service
public class ProductService {

    private final ProductRepository productRepository;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public List<ProductResponse> getAllProducts() {
        return productRepository.findAll().stream()
                .map(DtoMapper::toProductResponse)
                .toList();
    }

    public ProductResponse getProductById(Long id) {
        Product product = findProductOrThrow(id);
        return DtoMapper.toProductResponse(product);
    }

    public ProductResponse createProduct(ProductRequest request) {
        Product product = new Product();
        DtoMapper.copyRequestToProduct(request, product);
        Product saved = productRepository.save(product);
        return DtoMapper.toProductResponse(saved);
    }

    public ProductResponse updateProduct(Long id, ProductRequest request) {
        Product existing = findProductOrThrow(id);
        DtoMapper.copyRequestToProduct(request, existing);
        Product updated = productRepository.save(existing);
        return DtoMapper.toProductResponse(updated);
    }

    public void deleteProduct(Long id) {
        Product existing = findProductOrThrow(id);
        productRepository.delete(existing);
    }

    private Product findProductOrThrow(Long id) {
        return productRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Product not found with id: " + id));
    }
}
