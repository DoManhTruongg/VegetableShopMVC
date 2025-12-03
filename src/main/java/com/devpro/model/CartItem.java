package com.devpro.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.MapsId;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import lombok.NonNull;


@Entity
@Table(name = "cart_items")

public class CartItem implements Serializable{

	
	public CartItem() {
		super();
	}
	
	public CartItem(CartItemKey id, @NonNull Integer quantity, Date createdAt, Product product, Cart cart, double price, double totalPrice) {
		this.id = id;
		this.quantity = quantity;
		this.createdAt = createdAt;
		this.product = product;
		this.cart = cart;
		this.price = price;
		this.totalPrice = totalPrice;
	}

	@EmbeddedId
	private CartItemKey id;
	
	@Column
	@NonNull
	private Integer quantity = 1;
	
	@Column(name = "price")
	private double price;
	
	@Column(name = "total_price")
	private double totalPrice;
	
	@Column(name = "created_at", updatable = false)
	@Temporal(TemporalType.TIMESTAMP)
	private Date createdAt;
	
	@ManyToOne 
	@MapsId("productId")
	@JoinColumn(name = "product_id") 
	private  Product product;
	
	@ManyToOne
	@MapsId("cartId")
	@JoinColumn(name = "cart_id")
	private Cart cart;

	public CartItemKey getId() {
		return id;
	}

	public void setId(CartItemKey id) {
		this.id = id;
	}

	public Integer getQuantity() {
		return quantity;
	}

	public void setQuantity(Integer quantity) {
		this.quantity = quantity;
	}

	public Date getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Date createdAt) {
		this.createdAt = createdAt;
	}

	public Product getProduct() {
		return product;
	}

	public void setProduct(Product product) {
		this.product = product;
	}

	public Cart getCart() {
		return cart;
	}

	public void setCart(Cart cart) {
		this.cart = cart;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public double getTotalPrice() {
		return totalPrice;
	}

	public void setTotalPrice(double totalPrice) {
		this.totalPrice = totalPrice;
	}
}
