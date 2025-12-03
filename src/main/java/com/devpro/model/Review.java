package com.devpro.model;

import java.io.Serializable;
import java.time.LocalDateTime;



import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.MapsId;
import jakarta.persistence.Table;


@Entity
@Table(name = "reviews")
public class Review implements Serializable {
    private static final long serialVersionUID = 1L;
    
    
    
    public Review() {
		super();
		// TODO Auto-generated constructor stub
	}

	public Review(ReviewId id, Product product, User user, Byte rating, String body, LocalDateTime createdAt) {
		this.id = id;
		this.product = product;
		this.user = user;
		this.rating = rating;
		this.body = body;
		this.createdAt = createdAt;
	}

	@EmbeddedId
    private ReviewId id;

    @ManyToOne
    @MapsId("productId") 
    @JoinColumn(name = "product_id", nullable = false)
    private Product product;

    @ManyToOne
    @MapsId("userId")
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Column(nullable = false)
    private Byte rating;

    @Column
    private String body;

    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;



	public ReviewId getId() {
		return id;
	}

	public void setId(ReviewId id) {
		this.id = id;
	}

	public Product getProduct() {
		return product;
	}

	public void setProduct(Product product) {
		this.product = product;
	}

	public User getUser() {
		return user;
	}

	public void setUser(User user) {
		this.user = user;
	}

	public Byte getRating() {
		return rating;
	}

	public void setRating(Byte rating) {
		this.rating = rating;
	}

	public String getBody() {
		return body;
	}

	public void setBody(String body) {
		this.body = body;
	}

	public LocalDateTime getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(LocalDateTime createdAt) {
		this.createdAt = createdAt;
	}

	public static long getSerialversionuid() {
		return serialVersionUID;
	}
    
    
}