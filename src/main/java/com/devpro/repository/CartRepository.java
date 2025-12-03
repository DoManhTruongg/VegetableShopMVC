package com.devpro.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.devpro.model.Cart;
import com.devpro.model.User;

@Repository
public interface CartRepository extends JpaRepository<Cart, Integer> {
	Cart findByUser(User user);
}
