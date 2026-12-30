package com.devpro.service.validator;

import org.springframework.stereotype.Service;

import com.devpro.dto.RegisterDTO;
import com.devpro.service.UserService;

import jakarta.validation.ConstraintValidator;
import jakarta.validation.ConstraintValidatorContext;

@Service
public class RegisterValidator implements ConstraintValidator<RegisterChecked, RegisterDTO> {

    private final UserService userService;

    public RegisterValidator(UserService userService) {
        this.userService = userService;
    }

    @Override
    public boolean isValid(RegisterDTO user, ConstraintValidatorContext context) {
        if (user == null) {
            return true;
        }
        boolean valid = true;

        String password = user.getPassword();
        String confirm = user.getConfirmPassword();
        if (password != null && confirm != null && !password.isEmpty() && !confirm.isEmpty() && !password.equals(confirm)) {
            context.buildConstraintViolationWithTemplate("Mật khẩu xác nhận không trùng khớp.")
                    .addPropertyNode("confirmPassword")
                    .addConstraintViolation()
                    .disableDefaultConstraintViolation();
            valid = false;
        }

        String email = user.getEmail();
        if (email != null && !email.isBlank()) {
            String normalizedEmail = email.trim().toLowerCase();
            if (this.userService.checkEmailExits(normalizedEmail)) {
                context.buildConstraintViolationWithTemplate("Email này đã được sử dụng.")
                        .addPropertyNode("email")
                        .addConstraintViolation()
                        .disableDefaultConstraintViolation();
                valid = false;
            }
        }

        return valid;
    }
}
