package com.devpro.controller.administrator;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.devpro.dto.UserAdminDTO;
import com.devpro.model.User;
import com.devpro.repository.RoleRepository;
import com.devpro.service.UploadService;
import com.devpro.service.UserAdminService;
import com.devpro.service.UserService;
import com.devpro.validation.OnCreate;
import com.devpro.validation.OnUpdate;

@Controller
@RequestMapping("/admin/users")
public class UserController {

    private final UserService us;
    private final UserAdminService userAdminService;
    private final RoleRepository roleRepository;
    private final UploadService uploadService;
    private final PasswordEncoder passwordEncoder;

    public UserController(UserService us,
                          UserAdminService userAdminService,
                          RoleRepository roleRepository,
                          UploadService uploadService,
                          PasswordEncoder passwordEncoder) {
        this.us = us;
        this.userAdminService = userAdminService;
        this.roleRepository = roleRepository;
        this.uploadService = uploadService;
        this.passwordEncoder = passwordEncoder;
    }

    @GetMapping
    public String getUser(
            Model model,
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "10") int size,
            @RequestParam(value = "keyword", required = false) String keyword,
            @RequestParam(value = "status", required = false) Boolean status,
            @RequestParam(value = "roleId", required = false) Integer roleId,
            @RequestParam(value = "orderFilter", required = false) String orderFilter,
            @RequestParam(value = "itemFilter", required = false) String itemFilter,
            @RequestParam(value = "sort", defaultValue = "id_desc") String sort) {

        int safePage = Math.max(1, page);
        int safeSize = Math.min(Math.max(size, 5), 100);
        Pageable pageable = PageRequest.of(safePage - 1, safeSize);

        Page<UserAdminDTO> userPage = userAdminService.findAdminUsers(
                keyword, status, roleId, orderFilter, itemFilter, sort, pageable);

        model.addAttribute("users", userPage.getContent());
        model.addAttribute("roles", roleRepository.findAll());
        model.addAttribute("currentPage", safePage);
        model.addAttribute("pageSize", safeSize);
        model.addAttribute("totalPages", userPage.getTotalPages());
        model.addAttribute("totalItems", userPage.getTotalElements());

        model.addAttribute("keyword", keyword);
        model.addAttribute("status", status);
        model.addAttribute("roleId", roleId);
        model.addAttribute("orderFilter", orderFilter);
        model.addAttribute("itemFilter", itemFilter);
        model.addAttribute("sort", sort);
        model.addAttribute("activeMenu", "users");

        return "administrator/user/show";
    }

    @GetMapping("/toggle-status/{id}")
    public String toggleStatus(@PathVariable("id") int id, RedirectAttributes redirectAttributes) {
        User user = us.getUserById(id);
        if (user != null) {
            user.setStatus(!Boolean.TRUE.equals(user.getStatus()));
            us.save(user);
            String stateText = Boolean.TRUE.equals(user.getStatus()) ? "mở khóa" : "khóa";
            redirectAttributes.addFlashAttribute("successMessage", "Đã " + stateText + " tài khoản " + user.getEmail());
        }
        return "redirect:/admin/users";
    }

    @GetMapping("/creates")
    public String getCreateUser(Model model) {
        model.addAttribute("newUser", new User());
        model.addAttribute("roles", roleRepository.findAll());
        model.addAttribute("activeMenu", "users");
        return "administrator/user/create";
    }

    @PostMapping("/create")
    public String createUser(@ModelAttribute("newUser") @Validated(OnCreate.class) User users,
                             BindingResult newUserBindingResult,
                             @RequestParam("truongFile") MultipartFile file,
                             Model model,
                             RedirectAttributes redirectAttributes) {
        if (newUserBindingResult.hasErrors()) {
            model.addAttribute("roles", roleRepository.findAll());
            model.addAttribute("activeMenu", "users");
            return "administrator/user/create";
        }

        if (!file.isEmpty()) {
            String fileName = this.uploadService.handleSaveUploadFile(file, "avatar");
            users.setAvatar(fileName);
        }
        users.setPassword(this.passwordEncoder.encode(users.getPassword()));
        if (users.getStatus() == null) {
            users.setStatus(true);
        }
        this.us.save(users);
        redirectAttributes.addFlashAttribute("successMessage", "Thêm người dùng thành công!");
        return "redirect:/admin/users";
    }

    @GetMapping("/views/{id}")
    public String viewUser(Model model, @PathVariable("id") int id) {
        User user = us.getUserById(id);
        if (user == null) return "redirect:/admin/users";
        model.addAttribute("user", user);
        model.addAttribute("activeMenu", "users");
        return "administrator/user/view";
    }

    @GetMapping("/update/{id}")
    public String updateUser(Model model, @PathVariable("id") int id) {
        User user = this.us.getUserById(id);
        if (user == null) return "redirect:/admin/users";
        model.addAttribute("updateUser", user);
        model.addAttribute("roles", roleRepository.findAll());
        model.addAttribute("activeMenu", "users");
        return "administrator/user/update";
    }

    @PostMapping("/update")
    public String postUpdateUser(Model model,
                                 @ModelAttribute("updateUser") @Validated(OnUpdate.class) User users,
                                 BindingResult newUserBindingResult,
                                 @RequestParam("truongFile") MultipartFile file,
                                 RedirectAttributes redirectAttributes) {
        if (newUserBindingResult.hasErrors()) {
            model.addAttribute("roles", roleRepository.findAll());
            model.addAttribute("activeMenu", "users");
            return "administrator/user/update";
        }

        User currentUser = this.us.getUserById(users.getId());
        if (currentUser != null) {
            currentUser.setFullName(users.getFullName());
            currentUser.setPhone(users.getPhone());
            currentUser.setAddress(users.getAddress());
            if (users.getStatus() != null) {
                currentUser.setStatus(users.getStatus());
            }
            if (users.getRole() != null && users.getRole().getId() != null) {
                currentUser.setRole(users.getRole());
            }
            if (users.getPassword() != null && !users.getPassword().isBlank()) {
                currentUser.setPassword(this.passwordEncoder.encode(users.getPassword()));
            }
            if (!file.isEmpty()) {
                String fileName = this.uploadService.handleSaveUploadFile(file, "avatar");
                currentUser.setAvatar(fileName);
            }
            this.us.save(currentUser);
            redirectAttributes.addFlashAttribute("successMessage", "Cập nhật người dùng thành công!");
        }
        return "redirect:/admin/users";
    }

    @GetMapping("/delete/{id}")
    public String deleteUser(@PathVariable("id") int id, RedirectAttributes redirectAttributes) {
        this.us.deleteUserById(id);
        redirectAttributes.addFlashAttribute("successMessage", "Đã xóa người dùng #" + id);
        return "redirect:/admin/users";
    }
}
