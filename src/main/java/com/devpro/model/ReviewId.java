package com.devpro.model;

import java.io.Serializable;

import jakarta.persistence.Embeddable;
import lombok.EqualsAndHashCode;


@Embeddable
@EqualsAndHashCode
public class ReviewId implements Serializable {
	
	public ReviewId() {
		super();
		// TODO Auto-generated constructor stub
	}
	public ReviewId(Integer productId, Integer userId) {
		this.productId = productId;
		this.userId = userId;
	}
	
	public Integer getProductId() {
		return productId;
	}
	public void setProductId(Integer productId) {
		this.productId = productId;
	}
	public Integer getUserId() {
		return userId;
	}
	public void setUserId(Integer userId) {
		this.userId = userId;
	}
	public static long getSerialversionuid() {
		return serialVersionUID;
	}

	private static final long serialVersionUID = 1L;
	private Integer productId;
    private Integer userId;
}
