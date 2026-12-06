package com.example.flutterdemoapi.repository;

import com.example.flutterdemoapi.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;

/**
 * Repository for accessing Product records in MySQL.
 */
public interface ProductRepository extends JpaRepository<Product, Long> {
}
