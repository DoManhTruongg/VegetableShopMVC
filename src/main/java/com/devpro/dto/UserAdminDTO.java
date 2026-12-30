package com.devpro.dto;

import com.devpro.model.User;

public class UserAdminDTO {
    private User user;
    private Long orderCount;
    private Long totalItemsPurchased;
    private Double totalSpent;

    public UserAdminDTO() {
    }

    public UserAdminDTO(User user, Long orderCount, Long totalItemsPurchased, Double totalSpent) {
        this.user = user;
        this.orderCount = orderCount == null ? 0L : orderCount;
        this.totalItemsPurchased = totalItemsPurchased == null ? 0L : totalItemsPurchased;
        this.totalSpent = totalSpent == null ? 0.0 : totalSpent;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Long getOrderCount() {
        return orderCount;
    }

    public void setOrderCount(Long orderCount) {
        this.orderCount = orderCount == null ? 0L : orderCount;
    }

    public Long getTotalItemsPurchased() {
        return totalItemsPurchased;
    }

    public void setTotalItemsPurchased(Long totalItemsPurchased) {
        this.totalItemsPurchased = totalItemsPurchased == null ? 0L : totalItemsPurchased;
    }

    public Double getTotalSpent() {
        return totalSpent;
    }

    public void setTotalSpent(Double totalSpent) {
        this.totalSpent = totalSpent == null ? 0.0 : totalSpent;
    }
}
