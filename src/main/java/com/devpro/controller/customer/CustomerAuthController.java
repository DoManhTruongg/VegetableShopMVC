package com.devpro.controller.customer;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.devpro.dto.RegisterDTO;
import com.devpro.model.Role;
import com.devpro.model.User;
import com.devpro.repository.RoleRepository;
import com.devpro.service.UserService;

import jakarta.validation.Valid;

@Controller
@RequestMapping("/auth")
public class CustomerAuthController {

    private final UserService userService;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;

    public CustomerAuthController(UserService userService,
                                  RoleRepository roleRepository,
                                  PasswordEncoder passwordEncoder) {
        this.userService = userService;
        this.roleRepository = roleRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @GetMapping("/registers")
    public String register(Model model) {
        model.addAttribute("userRegister", new RegisterDTO());
        return "customer/auth/register";
    }

    @PostMapping("/register")
    public String postRegister(@ModelAttribute("userRegister") @Valid RegisterDTO registerDTO,
                               BindingResult bindingResult,
                               RedirectAttributes redirectAttributes) {

        if (bindingResult.hasErrors()) {
            // Never return plaintext password back to the view
            registerDTO.setPassword("");
            registerDTO.setConfirmPassword("");
            return "customer/auth/register";
        }

        String normalizedEmail = registerDTO.getEmail().trim().toLowerCase();
        String hashPassword = this.passwordEncoder.encode(registerDTO.getPassword());

        User user = new User();
        user.setFullName((registerDTO.getFirstName().trim() + " " + registerDTO.getLastName().trim()).trim());
        user.setEmail(normalizedEmail);
        user.setPassword(hashPassword);
        user.setPhone(registerDTO.getPhoneNum().trim());
        user.setAddress(""); // Default empty string to satisfy NOT NULL constraint
        user.setStatus(true);

        Role defaultRole = roleRepository.findById(2).orElseGet(() -> {
            Role r = new Role();
            r.setId(2);
            r.setName(Role.RoleName.USER);
            return r;
        });
        user.setRole(defaultRole);
        this.userService.save(user);

        redirectAttributes.addFlashAttribute("registerSuccess", "Đăng ký tài khoản thành công! Vui lòng đăng nhập.");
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
