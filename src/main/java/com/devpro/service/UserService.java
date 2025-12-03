package com.devpro.service;

import java.util.List;


import org.springframework.stereotype.Service;

import com.devpro.dto.RegisterDTO;
import com.devpro.model.User;
import com.devpro.repository.UserRepository;

@Service
public class UserService {
	
	private final UserRepository userRepository;
	public UserService(UserRepository userRepository) {
		this.userRepository = userRepository;
	}
	public List<User> userList(){
		return this.userRepository.findAll();
	}
	public User save(User user) {
		return this.userRepository.save(user);
	}
	public User getUserById(int id) {
		return this.userRepository.findById(id).get();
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
		return user;
	}
	
	public boolean checkEmailExits(String email) {
		return this.userRepository.existsByEmail(email);
	}
	
	public User getUserByEmail(String email) {
		return this.userRepository.findByEmail(email);
	}
	public Object countUser() {
		
		return this.userRepository.count();
	}
	public Object countProduct() {
		
		return this.userRepository.count();
	}
	public Object countOrder() {
		
		return  this.userRepository.count();
	}
	public Object countSlide() {
	
		return  this.userRepository.count();
	}
	
}
