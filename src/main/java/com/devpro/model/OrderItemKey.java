package com.devpro.model;

import java.io.Serializable;
import java.util.Objects;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

@Embeddable
public class OrderItemKey implements Serializable {

	@Column(name = "order_id")
	private Integer orderId;

	@Column(name = "product_id")
	private Integer productId;

	public OrderItemKey() {
	}

	public OrderItemKey(Integer orderId, Integer productId) {
		this.orderId = orderId;
		this.productId = productId;
	}

	// ✅ getter/setter
	public Integer getOrderId() {
		return orderId;
	}

	public void setOrderId(Integer orderId) {
		this.orderId = orderId;
	}

	public Integer getProductId() {
		return productId;
	}

	public void setProductId(Integer productId) {
		this.productId = productId;
	}

	// ✅ bắt buộc override equals() và hashCode()
	@Override
	public boolean equals(Object o) {
		if (this == o)
			return true;
		if (!(o instanceof OrderItemKey))
			return false;
		OrderItemKey that = (OrderItemKey) o;
		return Objects.equals(orderId, that.orderId) && Objects.equals(productId, that.productId);
	}

	@Override
	public int hashCode() {
		return Objects.hash(orderId, productId);
	}
}