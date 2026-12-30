package com.devpro.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.devpro.dto.RegisterDTO;
import com.devpro.model.User;
import com.devpro.repository.OrderRepository;
import com.devpro.repository.ProductRepository;
import com.devpro.repository.SlideRepository;
import com.devpro.repository.UserRepository;

@Service
public class UserService {

	private final UserRepository userRepository;
	private final ProductRepository productRepository;
	private final OrderRepository orderRepository;
	private final SlideRepository slideRepository;

	public UserService(UserRepository userRepository,
					   ProductRepository productRepository,
					   OrderRepository orderRepository,
					   SlideRepository slideRepository) {
		this.userRepository = userRepository;
		this.productRepository = productRepository;
		this.orderRepository = orderRepository;
		this.slideRepository = slideRepository;
	}

	public List<User> userList() {
		return this.userRepository.findAll();
	}

	public User save(User user) {
		return this.userRepository.save(user);
	}

	public User getUserById(int id) {
		return this.userRepository.findById(id).orElse(null);
	}

	public void deleteUserById(int id) {
		userRepository.deleteById(id);
	}

	public User registerDTOtoUser(RegisterDTO registerDTO) {
		User user = new User();
		user.setFullName(registerDTO.getFirstName() + " " + registerDTO.getLastName());
		user.setEmail(registerDTO.getEmail());
		user.setPassword(registerDTO.getPassword());
		user.setPhone(registerDTO.getPhoneNum());
		user.setStatus(true);
		return user;
	}

	public boolean checkEmailExits(String email) {
		if (email == null || email.isBlank()) return false;
		return this.userRepository.existsByEmailIgnoreCase(email.trim());
	}

	public User getUserByEmail(String email) {
		return this.userRepository.findByEmail(email);
	}

	public long countUser() {
		return this.userRepository.count();
	}

	public long countProduct() {
		return this.productRepository.count();
	}

	public long countOrder() {
		return this.orderRepository.count();
	}

	public long countSlide() {
		return this.slideRepository.count();
	}
}
