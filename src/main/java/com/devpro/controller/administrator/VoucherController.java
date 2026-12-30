package com.devpro.controller.administrator;

import java.time.LocalDateTime;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.devpro.model.Voucher;
import com.devpro.service.VoucherService;

import jakarta.validation.Valid;

@Controller
@RequestMapping("/admin/vouchers")
public class VoucherController {

    private final VoucherService voucherService;

    public VoucherController(VoucherService voucherService) {
        this.voucherService = voucherService;
    }

    @GetMapping
    public String listVouchers(
            Model model,
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "10") int size,
            @RequestParam(value = "keyword", required = false) String keyword,
            @RequestParam(value = "status", required = false) Boolean status,
            @RequestParam(value = "validity", required = false) String validity) {

        int safePage = Math.max(1, page);
        int safeSize = Math.min(Math.max(size, 5), 100);
        Pageable pageable = PageRequest.of(safePage - 1, safeSize);

        Page<Voucher> voucherPage = voucherService.getAdminVouchers(keyword, status, validity, pageable);
        model.addAttribute("vouchers", voucherPage.getContent());
        model.addAttribute("currentPage", safePage);
        model.addAttribute("pageSize", safeSize);
        model.addAttribute("totalPages", voucherPage.getTotalPages());
        model.addAttribute("totalItems", voucherPage.getTotalElements());
        model.addAttribute("keyword", keyword);
        model.addAttribute("status", status);
        model.addAttribute("validity", validity);
        model.addAttribute("activeMenu", "vouchers");

        return "administrator/voucher/show";
    }

    @GetMapping("/create")
    public String createForm(Model model) {
        Voucher voucher = new Voucher();
        LocalDateTime now = LocalDateTime.now().withSecond(0).withNano(0);
        voucher.setStartDate(now);
        voucher.setEndDate(now.plusDays(30));
        voucher.setStatus(true);
        voucher.setDiscountType(Voucher.DiscountType.PERCENT);
        model.addAttribute("voucher", voucher);
        model.addAttribute("activeMenu", "vouchers");
        return "administrator/voucher/form";
    }

    @GetMapping("/update/{id}")
    public String updateForm(@PathVariable("id") Integer id, Model model) {
        Optional<Voucher> opt = voucherService.findById(id);
        if (opt.isEmpty()) return "redirect:/admin/vouchers";
        model.addAttribute("voucher", opt.get());
        model.addAttribute("activeMenu", "vouchers");
        return "administrator/voucher/form";
    }

    @PostMapping("/save")
    public String saveVoucher(
            @ModelAttribute("voucher") @Valid Voucher voucher,
            BindingResult result,
            Model model,
            RedirectAttributes redirectAttributes) {

        if (voucher.getCode() != null && !voucher.getCode().isBlank()) {
            String normalizedCode = voucher.getCode().trim().toUpperCase();
            voucher.setCode(normalizedCode);
            boolean duplicate = voucher.getId() == null
                    ? voucherService.existsByCode(normalizedCode)
                    : voucherService.existsByCodeAndIdNot(normalizedCode, voucher.getId());
            if (duplicate) {
                result.rejectValue("code", "code.duplicate", "Mã voucher đã tồn tại.");
            }
        }

        if (voucher.getDiscountType() == Voucher.DiscountType.PERCENT && voucher.getDiscountValue() != null
                && voucher.getDiscountValue() > 100) {
            result.rejectValue("discountValue", "discount.max", "Phần trăm giảm giá không được vượt quá 100%.");
        }

        if (voucher.getStartDate() != null && voucher.getEndDate() != null
                && !voucher.getEndDate().isAfter(voucher.getStartDate())) {
            result.rejectValue("endDate", "endDate.invalid", "Thời gian kết thúc phải sau thời gian bắt đầu.");
        }

        if (result.hasErrors()) {
            model.addAttribute("activeMenu", "vouchers");
            return "administrator/voucher/form";
        }

        if (voucher.getId() != null) {
            Optional<Voucher> existingOpt = voucherService.findById(voucher.getId());
            if (existingOpt.isPresent()) {
                Voucher existing = existingOpt.get();
                existing.setCode(voucher.getCode());
                existing.setName(voucher.getName());
                existing.setDescription(voucher.getDescription());
                existing.setDiscountType(voucher.getDiscountType());
                existing.setDiscountValue(voucher.getDiscountValue());
                existing.setMinOrderValue(voucher.getMinOrderValue() != null ? voucher.getMinOrderValue() : 0.0);
                existing.setMaxDiscountAmount(voucher.getMaxDiscountAmount());
                existing.setUsageLimit(Math.max(voucher.getUsageLimit(), existing.getUsedCount()));
                existing.setStartDate(voucher.getStartDate());
                existing.setEndDate(voucher.getEndDate());
                existing.setStatus(voucher.getStatus() != null ? voucher.getStatus() : true);
                voucherService.save(existing);
                redirectAttributes.addFlashAttribute("successMessage", "Cập nhật voucher " + existing.getCode() + " thành công!");
                return "redirect:/admin/vouchers";
            }
        }

        if (voucher.getMinOrderValue() == null) voucher.setMinOrderValue(0.0);
        if (voucher.getUsedCount() == null) voucher.setUsedCount(0);
        if (voucher.getStatus() == null) voucher.setStatus(true);
        voucherService.save(voucher);
        redirectAttributes.addFlashAttribute("successMessage", "Tạo voucher " + voucher.getCode() + " thành công!");
        return "redirect:/admin/vouchers";
    }

    @GetMapping("/toggle-status/{id}")
    public String toggleStatus(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        voucherService.toggleStatus(id);
        redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật trạng thái voucher!");
        return "redirect:/admin/vouchers";
    }

    @GetMapping("/delete/{id}")
    public String deleteVoucher(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        try {
            voucherService.deleteById(id);
            redirectAttributes.addFlashAttribute("successMessage", "Đã xóa voucher #" + id);
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Không thể xóa voucher đã được sử dụng trong đơn hàng. Hãy tắt trạng thái thay vì xóa.");
        }
        return "redirect:/admin/vouchers";
    }
}
