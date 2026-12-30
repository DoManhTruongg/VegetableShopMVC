package com.devpro.dto;

import com.devpro.model.Product;

public class ProductAdminDTO {
    private Product product;
    private Long soldQuantity;

    public ProductAdminDTO() {
    }

    public ProductAdminDTO(Product product, Long soldQuantity) {
        this.product = product;
        this.soldQuantity = soldQuantity == null ? 0L : soldQuantity;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public Long getSoldQuantity() {
        return soldQuantity;
    }

    public void setSoldQuantity(Long soldQuantity) {
        this.soldQuantity = soldQuantity == null ? 0L : soldQuantity;
    }
}
