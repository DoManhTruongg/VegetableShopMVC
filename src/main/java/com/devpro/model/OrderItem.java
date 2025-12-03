package com.devpro.model;

import java.io.Serializable;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.MapsId;
import jakarta.persistence.Table;

@Entity
@Table(name = "orders_item")

public class OrderItem implements Serializable {

	public OrderItem() {
		super();

	}

	public OrderItem(OrderItemKey id, Order order, Product product, String productName, double total, Integer quantity,
			double price) {
		this.id = id;
		this.order = order;
		this.product = product;
		this.productName = productName;
		this.total = total;
		this.price = price;
		this.quantity = quantity;
	}

	@EmbeddedId
	private OrderItemKey id = new OrderItemKey();

	@ManyToOne
	@MapsId("orderId")
	@JoinColumn(name = "order_id")
	private Order order;

	@ManyToOne
	@MapsId("productId")
	@JoinColumn(name = "product_id")
	private Product product;

	@Column(name = "product_name", nullable = false, length = 300)
	private String productName;

	@Column(nullable = false)
	private double total;

	@Column(nullable = false)
	private Integer quantity;

	@Column(name = "price")
	private double price;

	public OrderItemKey getId() {
		return id;
	}

	public void setId(OrderItemKey id) {
		this.id = id;
	}

	public Order getOrder() {
		return order;
	}

	public void setOrder(Order order) {
		this.order = order;
	}

	public Product getProduct() {
		return product;
	}

	public void setProduct(Product product) {
		this.product = product;
	}

	public String getProductName() {
		return productName;
	}

	public void setProductName(String productName) {
		this.productName = productName;
	}

	public Integer getQuantity() {
		return quantity;
	}

	public void setQuantity(Integer quantity) {
		this.quantity = quantity;
	}

	public double getTotal() {
		return total;
	}

	public void setTotal(double total) {
		this.total = total;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

}