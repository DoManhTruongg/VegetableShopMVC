package com.devpro.controller.administrator;

import java.util.List;

import org.springframework.security.crypto.password.PasswordEncoder;
//import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import com.devpro.model.User;
import com.devpro.service.UploadService;
import com.devpro.service.UserService;
import com.devpro.validation.OnCreate;
import com.devpro.validation.OnUpdate;



@Controller
@RequestMapping("/admin/users")
public class UserController {
	private UserService us;
	private final UploadService uploadService;

	private final PasswordEncoder passwordEncoder;
	private UserController(UserService us, UploadService uploadService, PasswordEncoder passwordEncoder) {
		this.us = us;
		this.uploadService = uploadService;
		this.passwordEncoder = passwordEncoder;
	}

	@GetMapping
	public String getUser(Model model) {
		List<User> userList = this.us.userList();
		model.addAttribute("users", userList);
		return "administrator/user/show";
	}

	@GetMapping("/creates")
	public String getCreateUser(Model model) {
		model.addAttribute("newUser", new User());
		return "administrator/user/create";
	}

	@PostMapping("/create")
	public String createUser(@ModelAttribute("newUser") @Validated(OnCreate.class) User users, BindingResult newUserBindingResult,
			@RequestParam("truongFile") MultipartFile file) {
		List<FieldError> errors = newUserBindingResult.getFieldErrors();
		for (FieldError error : errors) {
			System.out.println(error.getField() + " - " + error.getDefaultMessage());
		}

		// Validate
		if (newUserBindingResult.hasErrors()) {
			return "administrator/user/create";
		}

		if (!file.isEmpty()) {
			String fileName = this.uploadService.handleSaveUploadFile(file, "avatar");
	    	 String hashPassword = this.passwordEncoder.encode(users.getPassword());
			users.setAvatar(fileName);
	         users.setPassword(hashPassword);
		}
		this.us.save(users);

		return "redirect:/admin/users";
	}

	@GetMapping("/views/{id}")
	public String viewUser(Model model, @PathVariable("id") int id) {
		User user = us.getUserById(id);
		model.addAttribute("user", user);
		return "administrator/user/view";
	}

	@GetMapping("/update/{id}")
	public String updateUser(Model model, @PathVariable("id") int id) {
		User user = this.us.getUserById(id);
		model.addAttribute("updateUser", user);
		return "administrator/user/update";
	}

	@PostMapping("/update")
	public String postUpdateUser(Model model, @ModelAttribute("updateUser") @Validated(OnUpdate.class) User users,
			BindingResult newUserBindingResult, @RequestParam("truongFile") MultipartFile file) {
		List<FieldError> errors = newUserBindingResult.getFieldErrors();
		for (FieldError error : errors) {
			System.out.println(error.getField() + " - " + error.getDefaultMessage());
		}
		if (newUserBindingResult.hasErrors()) {
			return "administrator/user/update";
		}

		User currentUser = this.us.getUserById(users.getId());

		if (currentUser != null) {
			currentUser.setFullName(users.getFullName());
			currentUser.setPhone(users.getPhone());
			currentUser.setAddress(users.getAddress());
			
			 if (users.getPassword() == null || users.getPassword().isBlank()) {
		            users.setPassword(currentUser.getPassword());
		        } else {
		            currentUser.setPassword(users.getPassword());
		        }

			if (!file.isEmpty()) {
				String fileName = this.uploadService.handleSaveUploadFile(file, "avatar");
				currentUser.setAvatar(fileName);
			}
			this.us.save(currentUser);
		}

		return "redirect:/admin/users";
	}

	@GetMapping("/delete/{id}")
	public String deleteUser(@PathVariable("id") int id) {
		this.us.deleteUserById(id);
		return "redirect:/admin/users";
	}
}
