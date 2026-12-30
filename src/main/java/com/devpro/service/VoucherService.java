package com.devpro.service;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.devpro.model.Order;
import com.devpro.model.User;
import com.devpro.model.UserVoucher;
import com.devpro.model.Voucher;
import com.devpro.repository.UserVoucherRepository;
import com.devpro.repository.VoucherRepository;

@Service
public class VoucherService {

    private final VoucherRepository voucherRepository;
    private final UserVoucherRepository userVoucherRepository;

    public VoucherService(VoucherRepository voucherRepository,
                          UserVoucherRepository userVoucherRepository) {
        this.voucherRepository = voucherRepository;
        this.userVoucherRepository = userVoucherRepository;
    }

    public Page<Voucher> getAdminVouchers(String keyword, Boolean status, String validity, Pageable pageable) {
        String cleanKeyword = (keyword == null || keyword.trim().isEmpty()) ? null : keyword.trim();
        String cleanValidity = (validity == null || validity.trim().isEmpty()) ? null : validity.trim();
        return voucherRepository.findAdminVouchers(cleanKeyword, status, cleanValidity, LocalDateTime.now(), pageable);
    }

    public Optional<Voucher> findById(Integer id) {
        return voucherRepository.findById(id);
    }

    public Optional<Voucher> findByCode(String code) {
        if (code == null || code.trim().isEmpty()) return Optional.empty();
        return voucherRepository.findByCodeIgnoreCase(code.trim());
    }

    public boolean existsByCode(String code) {
        return voucherRepository.existsByCodeIgnoreCase(code.trim());
    }

    public boolean existsByCodeAndIdNot(String code, Integer id) {
        return voucherRepository.existsByCodeIgnoreCaseAndIdNot(code.trim(), id);
    }

    @Transactional
    public Voucher save(Voucher voucher) {
        if (voucher.getCode() != null) {
            voucher.setCode(voucher.getCode().trim().toUpperCase());
        }
        return voucherRepository.save(voucher);
    }

    @Transactional
    public void deleteById(Integer id) {
        voucherRepository.deleteById(id);
    }

    @Transactional
    public void toggleStatus(Integer id) {
        voucherRepository.findById(id).ifPresent(v -> {
            v.setStatus(!Boolean.TRUE.equals(v.getStatus()));
            voucherRepository.save(v);
        });
    }

    public List<Voucher> getAvailableVouchers() {
        return voucherRepository.findAvailableVouchers(LocalDateTime.now());
    }

    public List<Voucher> getAvailableVouchersForUser(Integer userId) {
        if (userId == null) return getAvailableVouchers();
        return voucherRepository.findAvailableVouchersNotSavedByUser(userId, LocalDateTime.now());
    }

    public List<UserVoucher> getUserVouchers(Integer userId) {
        return userVoucherRepository.findAllByUserIdWithVoucher(userId);
    }

    @Transactional
    public Map<String, Object> saveVoucherForUser(User user, Integer voucherId) {
        Map<String, Object> result = new HashMap<>();
        Optional<Voucher> opt = voucherRepository.findById(voucherId);
        if (opt.isEmpty()) {
            result.put("success", false);
            result.put("message", "Voucher không tồn tại.");
            return result;
        }
        Voucher voucher = opt.get();
        if (!voucher.isCurrentlyActive()) {
            result.put("success", false);
            result.put("message", "Voucher đã hết hạn hoặc không khả dụng.");
            return result;
        }
        if (userVoucherRepository.existsByUserIdAndVoucherId(user.getId(), voucherId)) {
            result.put("success", false);
            result.put("message", "Bạn đã lưu voucher này rồi.");
            return result;
        }
        UserVoucher uv = new UserVoucher();
        uv.setUser(user);
        uv.setVoucher(voucher);
        uv.setStatus(UserVoucher.Status.SAVED);
        uv.setSavedAt(LocalDateTime.now());
        userVoucherRepository.save(uv);

        result.put("success", true);
        result.put("message", "Đã lưu mã " + voucher.getCode() + " vào kho voucher!");
        return result;
    }

    /**
     * Validates a voucher code against the current order subtotal and returns detailed result map.
     */
    public Map<String, Object> validateVoucher(String code, double orderSubtotal, User user) {
        Map<String, Object> result = new HashMap<>();
        if (code == null || code.trim().isEmpty()) {
            result.put("valid", false);
            result.put("message", "Vui lòng nhập mã giảm giá.");
            return result;
        }

        Optional<Voucher> opt = voucherRepository.findByCodeIgnoreCase(code.trim());
        if (opt.isEmpty()) {
            result.put("valid", false);
            result.put("message", "Mã voucher không tồn tại.");
            return result;
        }

        Voucher voucher = opt.get();
        LocalDateTime now = LocalDateTime.now();

        if (!Boolean.TRUE.equals(voucher.getStatus())) {
            result.put("valid", false);
            result.put("message", "Mã voucher hiện đang tạm ngưng hoạt động.");
            return result;
        }
        if (voucher.getStartDate() != null && now.isBefore(voucher.getStartDate())) {
            result.put("valid", false);
            result.put("message", "Mã voucher chưa đến thời gian áp dụng.");
            return result;
        }
        if (voucher.getEndDate() != null && now.isAfter(voucher.getEndDate())) {
            result.put("valid", false);
            result.put("message", "Mã voucher đã hết hạn sử dụng.");
            return result;
        }
        if (voucher.getUsedCount() >= voucher.getUsageLimit()) {
            result.put("valid", false);
            result.put("message", "Mã voucher đã hết lượt sử dụng.");
            return result;
        }
        double minOrder = voucher.getMinOrderValue() == null ? 0.0 : voucher.getMinOrderValue();
        if (orderSubtotal < minOrder) {
            result.put("valid", false);
            result.put("message", String.format("Đơn hàng tối thiểu %,.0f ₫ để áp dụng mã này.", minOrder));
            return result;
        }

        // Prevent reusing a voucher already marked USED by this user
        if (user != null) {
            Optional<UserVoucher> uvOpt = userVoucherRepository.findByUserIdAndVoucherId(user.getId(), voucher.getId());
            if (uvOpt.isPresent() && uvOpt.get().getStatus() == UserVoucher.Status.USED) {
                result.put("valid", false);
                result.put("message", "Bạn đã sử dụng mã voucher này trước đó.");
                return result;
            }
        }

        double discountAmount = voucher.calculateDiscount(orderSubtotal);
        double finalTotal = Math.max(0.0, orderSubtotal - discountAmount);

        result.put("valid", true);
        result.put("voucher", voucher);
        result.put("voucherId", voucher.getId());
        result.put("voucherCode", voucher.getCode());
        result.put("voucherName", voucher.getName());
        result.put("subtotal", orderSubtotal);
        result.put("discountAmount", discountAmount);
        result.put("finalTotal", finalTotal);
        result.put("message", "Áp dụng mã " + voucher.getCode() + " thành công!");
        return result;
    }

    /**
     * Concurrency-safe atomic voucher redemption inside an active transaction.
     * Throws IllegalStateException if voucher usage limit has been exhausted concurrently.
     */
    @Transactional
    public void redeemVoucherAtomically(Voucher voucher, User user, Order order) {
        LocalDateTime now = LocalDateTime.now();
        int updated = voucherRepository.incrementUsedCountIfValid(voucher.getId(), now);
        if (updated == 0) {
            throw new IllegalStateException("Mã voucher " + voucher.getCode() + " đã hết lượt sử dụng hoặc không còn hiệu lực.");
        }

        // Mark or create UserVoucher record as USED
        Optional<UserVoucher> uvOpt = userVoucherRepository.findByUserIdAndVoucherId(user.getId(), voucher.getId());
        UserVoucher uv = uvOpt.orElseGet(() -> {
            UserVoucher newUv = new UserVoucher();
            newUv.setUser(user);
            newUv.setVoucher(voucher);
            newUv.setSavedAt(now);
            return newUv;
        });
        uv.setStatus(UserVoucher.Status.USED);
        uv.setUsedAt(now);
        uv.setOrder(order);
        userVoucherRepository.save(uv);
    }
}
