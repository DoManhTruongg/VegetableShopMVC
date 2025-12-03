package com.devpro.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import org.springframework.stereotype.Repository;

import com.devpro.model.ProductImage;



@Repository
public interface ProductImageRepository extends JpaRepository<ProductImage, Integer> {
	List<ProductImage> findByProductIdOrderBySortOrderAsc(Integer productId);
}
