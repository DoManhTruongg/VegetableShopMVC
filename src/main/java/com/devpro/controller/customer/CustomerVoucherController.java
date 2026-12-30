package com.devpro.controller.customer;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.devpro.model.User;
import com.devpro.model.UserVoucher;
import com.devpro.model.Voucher;
import com.devpro.service.UserService;
import com.devpro.service.VoucherService;

@Controller
@RequestMapping("/vouchers")
public class CustomerVoucherController {

    private final VoucherService voucherService;
    private final UserService userService;

    public CustomerVoucherController(VoucherService voucherService, UserService userService) {
        this.voucherService = voucherService;
        this.userService = userService;
    }

    private User getCurrentUser() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !auth.isAuthenticated() || "anonymousUser".equals(auth.getPrincipal())) {
            return null;
        }
        return userService.getUserByEmail(auth.getName());
    }

    @GetMapping
    public String voucherWallet(Model model) {
        User user = getCurrentUser();
        if (user == null) {
            return "redirect:/auth/login";
        }

        List<Voucher> availableToClaim = voucherService.getAvailableVouchersForUser(user.getId());
        List<UserVoucher> allSaved = voucherService.getUserVouchers(user.getId());

        List<UserVoucher> savedActive = new ArrayList<>();
        List<UserVoucher> usedVouchers = new ArrayList<>();
        List<UserVoucher> expiredVouchers = new ArrayList<>();

        for (UserVoucher uv : allSaved) {
            if (uv.getStatus() == UserVoucher.Status.USED) {
                usedVouchers.add(uv);
            } else if (uv.getVoucher().isCurrentlyActive()) {
                savedActive.add(uv);
            } else {
                expiredVouchers.add(uv);
            }
        }

        model.addAttribute("availableVouchers", availableToClaim);
        model.addAttribute("savedVouchers", savedActive);
        model.addAttribute("usedVouchers", usedVouchers);
        model.addAttribute("expiredVouchers", expiredVouchers);

        return "customer/voucher/wallet";
    }

    @PostMapping("/save/{id}")
    public String saveVoucher(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        User user = getCurrentUser();
        if (user == null) {
            return "redirect:/auth/login";
        }
        Map<String, Object> result = voucherService.saveVoucherForUser(user, id);
        if (Boolean.TRUE.equals(result.get("success"))) {
            redirectAttributes.addFlashAttribute("successMessage", result.get("message"));
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", result.get("message"));
        }
        return "redirect:/vouchers";
    }
}
