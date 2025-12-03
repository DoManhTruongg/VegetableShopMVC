package com.devpro.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.devpro.model.Cart;
import com.devpro.model.CartItem;
import com.devpro.model.CartItemKey;
import com.devpro.model.Product;

@Repository
public interface CartItemRepository extends JpaRepository<CartItem, CartItemKey> {
	boolean existsByCartAndProduct(Cart cart, Product product);

	CartItem findByCartAndProduct(Cart cart, Product product);
}
