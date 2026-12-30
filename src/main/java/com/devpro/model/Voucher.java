package com.devpro.model;

import java.io.Serializable;
import java.time.LocalDateTime;

import org.springframework.format.annotation.DateTimeFormat;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.PrePersist;
import jakarta.persistence.PreUpdate;
import jakarta.persistence.Table;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

@Entity
@Table(name = "vouchers")
public class Voucher implements Serializable {
    private static final long serialVersionUID = 1L;

    public enum DiscountType {
        PERCENT,
        FIXED
    }

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @NotBlank(message = "Mã voucher không được để trống.")
    @Size(min = 3, max = 50, message = "Mã voucher phải từ 3 đến 50 ký tự.")
    @Column(nullable = false, unique = true, length = 50)
    private String code;

    @NotBlank(message = "Tên chương trình không được để trống.")
    @Size(max = 200, message = "Tên chương trình không quá 200 ký tự.")
    @Column(nullable = false, length = 200)
    private String name;

    @Column(length = 500)
    private String description;

    @NotNull(message = "Loại giảm giá không được để trống.")
    @Enumerated(EnumType.STRING)
    @Column(name = "discount_type", nullable = false, length = 20)
    private DiscountType discountType = DiscountType.PERCENT;

    @NotNull(message = "Giá trị giảm không được để trống.")
    @DecimalMin(value = "0.01", message = "Giá trị giảm phải lớn hơn 0.")
    @Column(name = "discount_value", nullable = false)
    private Double discountValue = 0.0;

    @DecimalMin(value = "0.0", message = "Giá trị đơn tối thiểu không được âm.")
    @Column(name = "min_order_value", nullable = false)
    private Double minOrderValue = 0.0;

    @DecimalMin(value = "0.0", message = "Giảm tối đa không được âm.")
    @Column(name = "max_discount_amount")
    private Double maxDiscountAmount;

    @NotNull(message = "Tổng số lượt sử dụng không được để trống.")
    @Min(value = 1, message = "Tổng số lượt sử dụng phải lớn hơn hoặc bằng 1.")
    @Column(name = "usage_limit", nullable = false)
    private Integer usageLimit = 100;

    @Column(name = "used_count", nullable = false)
    private Integer usedCount = 0;

    @NotNull(message = "Thời gian bắt đầu không được để trống.")
    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    @Column(name = "start_date", nullable = false)
    private LocalDateTime startDate;

    @NotNull(message = "Thời gian kết thúc không được để trống.")
    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    @Column(name = "end_date", nullable = false)
    private LocalDateTime endDate;

    @Column(nullable = false)
    private Boolean status = true;

    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;

    public Voucher() {
    }

    @PrePersist
    public void onCreate() {
        LocalDateTime now = LocalDateTime.now();
        if (this.createdAt == null) {
            this.createdAt = now;
        }
        this.updatedAt = now;
        if (this.code != null) {
            this.code = this.code.trim().toUpperCase();
        }
        if (this.usedCount == null) {
            this.usedCount = 0;
        }
        if (this.minOrderValue == null) {
            this.minOrderValue = 0.0;
        }
        if (this.status == null) {
            this.status = true;
        }
    }

    @PreUpdate
    public void onUpdate() {
        this.updatedAt = LocalDateTime.now();
        if (this.code != null) {
            this.code = this.code.trim().toUpperCase();
        }
    }

    public boolean isCurrentlyActive() {
        LocalDateTime now = LocalDateTime.now();
        return Boolean.TRUE.equals(this.status)
                && this.startDate != null && !now.isBefore(this.startDate)
                && this.endDate != null && !now.isAfter(this.endDate)
                && this.usedCount != null && this.usageLimit != null
                && this.usedCount < this.usageLimit;
    }

    public boolean isExpired() {
        return this.endDate != null && LocalDateTime.now().isAfter(this.endDate);
    }

    public boolean isUpcoming() {
        return Boolean.TRUE.equals(this.status)
                && this.startDate != null && LocalDateTime.now().isBefore(this.startDate);
    }

    public int getRemainingUsage() {
        if (this.usageLimit == null) return 0;
        int used = this.usedCount == null ? 0 : this.usedCount;
        return Math.max(0, this.usageLimit - used);
    }

    public double calculateDiscount(double orderSubtotal) {
        if (orderSubtotal <= 0 || this.discountValue == null || this.discountValue <= 0) {
            return 0.0;
        }
        double discount;
        if (this.discountType == DiscountType.PERCENT) {
            discount = orderSubtotal * (this.discountValue / 100.0);
            if (this.maxDiscountAmount != null && this.maxDiscountAmount > 0 && discount > this.maxDiscountAmount) {
                discount = this.maxDiscountAmount;
            }
        } else {
            discount = this.discountValue;
        }
        if (discount > orderSubtotal) {
            discount = orderSubtotal;
        }
        return Math.round(discount * 100.0) / 100.0;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public DiscountType getDiscountType() {
        return discountType;
    }

    public void setDiscountType(DiscountType discountType) {
        this.discountType = discountType;
    }

    public Double getDiscountValue() {
        return discountValue;
    }

    public void setDiscountValue(Double discountValue) {
        this.discountValue = discountValue;
    }

    public Double getMinOrderValue() {
        return minOrderValue;
    }

    public void setMinOrderValue(Double minOrderValue) {
        this.minOrderValue = minOrderValue;
    }

    public Double getMaxDiscountAmount() {
        return maxDiscountAmount;
    }

    public void setMaxDiscountAmount(Double maxDiscountAmount) {
        this.maxDiscountAmount = maxDiscountAmount;
    }

    public Integer getUsageLimit() {
        return usageLimit;
    }

    public void setUsageLimit(Integer usageLimit) {
        this.usageLimit = usageLimit;
    }

    public Integer getUsedCount() {
        return usedCount;
    }

    public void setUsedCount(Integer usedCount) {
        this.usedCount = usedCount;
    }

    public LocalDateTime getStartDate() {
        return startDate;
    }

    public void setStartDate(LocalDateTime startDate) {
        this.startDate = startDate;
    }

    public LocalDateTime getEndDate() {
        return endDate;
    }

    public void setEndDate(LocalDateTime endDate) {
        this.endDate = endDate;
    }

    public Boolean getStatus() {
        return status;
    }

    public void setStatus(Boolean status) {
        this.status = status;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }
}
