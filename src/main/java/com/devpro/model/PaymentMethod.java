package com.devpro.model;

import java.util.List;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;


@Entity
@Table(name = "payment_methods")

public class PaymentMethod {
	
	
	
	public PaymentMethod() {
		super();
		// TODO Auto-generated constructor stub
	}
	

	public PaymentMethod(Integer id, String code, String name, String desciption, Boolean isActive,
			List<Payment> payments) {
		
		this.id = id;
		this.code = code;
		this.name = name;
		this.desciption = desciption;
		this.isActive = isActive;
		this.payments = payments;
	}


	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Integer id;
	
	@Column(nullable = false, unique = true, length = 100)
	private String code;
	
	@Column(nullable = false, length = 200)
	private String name;
	
	@Column(length = 200)
	private String desciption;
	
	@Column(name = "is_active")
	private Boolean isActive = true;
	
	@OneToMany(mappedBy = "paymentMethod")
	private List<Payment> payments;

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


	public String getDesciption() {
		return desciption;
	}


	public void setDesciption(String desciption) {
		this.desciption = desciption;
	}


	public Boolean getIsActive() {
		return isActive;
	}


	public void setIsActive(Boolean isActive) {
		this.isActive = isActive;
	}


	public List<Payment> getPayments() {
		return payments;
	}


	public void setPayments(List<Payment> payments) {
		this.payments = payments;
	}
	
}
