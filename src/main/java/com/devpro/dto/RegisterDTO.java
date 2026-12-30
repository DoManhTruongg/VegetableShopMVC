package com.devpro.dto;

import com.devpro.service.validator.RegisterChecked;
import com.devpro.service.validator.StrongPassword;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

@RegisterChecked
public class RegisterDTO {

    @NotBlank(message = "Họ không được để trống.")
    @Size(min = 1, max = 50, message = "Họ phải từ 1 đến 50 ký tự.")
    @Pattern(regexp = "^[\\p{L}\\s'.\\-]+$", message = "Họ chỉ được chứa chữ cái và khoảng trắng.")
    private String firstName;

    @NotBlank(message = "Tên không được để trống.")
    @Size(min = 1, max = 50, message = "Tên phải từ 1 đến 50 ký tự.")
    @Pattern(regexp = "^[\\p{L}\\s'.\\-]+$", message = "Tên chỉ được chứa chữ cái và khoảng trắng.")
    private String lastName;

    @NotBlank(message = "Email không được để trống.")
    @Email(message = "Địa chỉ email không đúng định dạng.")
    @Size(max = 150, message = "Email không được vượt quá 150 ký tự.")
    private String email;

    @NotBlank(message = "Mật khẩu không được để trống.")
    @StrongPassword(message = "Mật khẩu tối thiểu 8 ký tự, gồm chữ hoa, chữ thường, số và ký tự đặc biệt.")
    private String password;

    @NotBlank(message = "Vui lòng xác nhận lại mật khẩu.")
    private String confirmPassword;

    @NotBlank(message = "Số điện thoại không được để trống.")
    @Pattern(regexp = "^(0|\\+84)(3|5|7|8|9)[0-9]{8}$", message = "Số điện thoại Việt Nam không hợp lệ (VD: 0912345678).")
    private String phoneNum;

    public RegisterDTO(String firstName, String lastName, String email, String password, String confirmPassword, String phoneNum) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.password = password;
        this.confirmPassword = confirmPassword;
        this.phoneNum = phoneNum;
    }

    public RegisterDTO() {
        super();
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName != null ? firstName.trim() : null;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName != null ? lastName.trim() : null;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email != null ? email.trim().toLowerCase() : null;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getConfirmPassword() {
        return confirmPassword;
    }

    public void setConfirmPassword(String confirmPassword) {
        this.confirmPassword = confirmPassword;
    }

    public String getPhoneNum() {
        return phoneNum;
    }

    public void setPhoneNum(String phoneNum) {
        this.phoneNum = phoneNum != null ? phoneNum.trim() : null;
    }
}
