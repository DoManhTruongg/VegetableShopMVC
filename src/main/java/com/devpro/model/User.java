package com.devpro.model;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.List;

import com.devpro.validation.OnCreate;
import com.devpro.validation.OnUpdate;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OneToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

@Entity
@Table(name = "users")

public class User implements Serializable {

	public User() {
		super();
		// TODO Auto-generated constructor stub
	}

	public User(Integer id, String fullName, String avatar, String email, String password, String address, String phone,
			LocalDateTime createdAt, Role role, List<Order> orders, List<Review> reviews) {
		this.id = id;
		this.fullName = fullName;
		this.avatar = avatar;
		this.email = email;
		this.password = password;
		this.address = address;
		this.phone = phone;
		this.createdAt = createdAt;
		this.role = role;
		this.orders = orders;

		this.reviews = reviews;
	}

	public Integer getId() {
		return id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getFullName() {
		return fullName;
	}

	public void setFullName(String fullName) {
		this.fullName = fullName;
	}

	public String getAvatar() {
		return avatar;
	}

	public void setAvatar(String avatar) {
		this.avatar = avatar;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public LocalDateTime getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(LocalDateTime createdAt) {
		this.createdAt = createdAt;
	}

	public Role getRole() {
		return role;
	}

	public void setRole(Role role) {
		this.role = role;
	}

	public List<Order> getOrders() {
		return orders;
	}

	public void setOrders(List<Order> orders) {
		this.orders = orders;
	}

	public Cart getCart() {
		return cart;
	}

	public void setCart(Cart cart) {
		this.cart = cart;
	}

	public List<Review> getReviews() {
		return reviews;
	}

	public void setReviews(List<Review> reviews) {
		this.reviews = reviews;
	}

	public static long getSerialversionuid() {
		return serialVersionUID;
	}

	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Integer id;

	@Column(name = "full_name", length = 200)
	@NotNull(groups = OnCreate.class)
	@Size(min = 6, message = "FullName phải có tối thiểu 6 kí tự", groups = { OnCreate.class, OnUpdate.class })
	private String fullName;

	@Column(name = "avatar", length = 255)
	private String avatar;

	@Column(nullable = false, length = 200, unique = true) // email thường nên unique
	@NotNull
	@Email(message = "Email không hợp lệ", regexp = "^[a-zA-Z0-9_!#$%&'*+/=?`{|}~^.-]+@[a-zA-Z0-9.-]+$")
	private String email;

	@NotNull(groups = { OnCreate.class })
	@Size(min = 6, message = "Password phải có tối thiểu 6 kí tự", groups = OnCreate.class)
	@Column(name = "password", nullable = false, length = 100)
	private String password;

	@Column(name = "address", nullable = false, length = 200)
	private String address;

	@Column(nullable = false, length = 30)
	private String phone;

	@Column(name = "created_at", updatable = false)
	private LocalDateTime createdAt;

	@Column(name = "status", nullable = false)
	private Boolean status = true;

	@ManyToOne(fetch = FetchType.EAGER)
	@JoinColumn(name = "role_id", nullable = false)
	private Role role;

	@OneToOne(mappedBy = "user")
	private Cart cart;

	@OneToMany(mappedBy = "user")
	private List<Order> orders;

	@OneToMany(mappedBy = "user")
	private List<Review> reviews;

	@PrePersist
	public void defaultValues() {
		if (this.createdAt == null) {
			this.createdAt = LocalDateTime.now();
		}
		if (this.status == null) {
			this.status = true;
		}
	}

	public Boolean getStatus() {
		return status;
	}

	public void setStatus(Boolean status) {
		this.status = status;
	}
}