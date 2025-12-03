package com.devpro.controller.customer;

import java.util.List;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.devpro.dto.RegisterDTO;
import com.devpro.model.Role;
import com.devpro.model.User;
import com.devpro.service.UserService;

import jakarta.validation.Valid;

@Controller
@RequestMapping("/auth")
public class CustomerAuthController {

	private final UserService userService;
	private final PasswordEncoder passwordEncoder;

	public CustomerAuthController(UserService userService, PasswordEncoder passwordEncoder) {

		this.userService = userService;
		this.passwordEncoder = passwordEncoder;
	}

	@GetMapping("/registers")
	public String register(Model model) {
		model.addAttribute("userRegister", new RegisterDTO());

		return "customer/auth/register";
	}

	@PostMapping("/register")
	public String postRegister(@ModelAttribute("userRegister") @Valid RegisterDTO registerDTO,
			BindingResult bindingResult) {
		List<FieldError> errors = bindingResult.getFieldErrors();
		for (FieldError error : errors) {
			System.out.println(error.getField() + " - " + error.getDefaultMessage());
		}

		if (bindingResult.hasErrors()) {
			return "customer/auth/register";
		}
		String hashPassword = this.passwordEncoder.encode(registerDTO.getPassword());
		registerDTO.setPassword(hashPassword);

		User user = this.userService.registerDTOtoUser(registerDTO);
		Role defaultRole = new Role();
		defaultRole.setId(2);
		defaultRole.setName(Role.RoleName.USER);
		user.setRole(defaultRole);
		this.userService.save(user);
		return "redirect:/auth/login";
	}

	@GetMapping("/login")
	public String getLogin(Model model) {
		return "customer/auth/login";
	}

	@GetMapping("/logout-success")
	public String logoutSuccess() {
		return "customer/auth/logout-success";
	}
}
