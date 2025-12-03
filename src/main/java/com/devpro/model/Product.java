package com.devpro.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.List;

import com.devpro.validation.OnCreate;
import com.devpro.validation.OnUpdate;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;


@Entity
@Table(name = "products")
public class Product implements Serializable {
    private static final long serialVersionUID = 1L;
    
    
    public Product() {
		super();
		// TODO Auto-generated constructor stub
	}

	public Product(Integer id, String name, String avatar, double price, double costPrice, Integer quantity, Boolean status, String shortDesc,
			String detailDesc, Category category, List<ProductImage> productImage) {
		this.id = id;
		this.name = name;
		this.avatar = avatar;
		this.price = price;
		this.costPrice = costPrice;
		this.quantity = quantity;
		this.status = status;
		this.shortDesc = shortDesc;
		this.detailDesc = detailDesc;
		this.category = category;
		this.productImage = productImage;
	}

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
	
	
	@Column(nullable = false, length = 150)
	@NotNull(message = "Tên sản phẩm không được bỏ trống.", groups = OnCreate.class)
	@Size(min = 2, max = 150, message = "Tên sản phẩm phải có từ 2 đến 150 ký tự.", groups = {OnCreate.class, OnUpdate.class})
	private String name;

	@Column(nullable = false, length = 250)
	@NotBlank(message = "Ảnh sản phẩm không được bỏ trống.", groups = OnCreate.class)
	private String avatar;

	@Column(name = "price")
	@NotNull(message = "Giá không được bỏ trống.", groups = {OnCreate.class, OnUpdate.class})
	@DecimalMin(value = "0.01", message = "Giá phải lớn hơn 0.", groups = {OnCreate.class, OnUpdate.class})
	private double price;

	@Column(name = "cost_price")
	@DecimalMin(value = "0.00", message = "Giá vốn không được âm.", groups = {OnCreate.class, OnUpdate.class})
	private double costPrice;

	@Column(nullable = false)
	@NotNull(message = "Số lượng không được bỏ trống.", groups = {OnCreate.class, OnUpdate.class})
	@Min(value = 0, message = "Số lượng không được âm.", groups = {OnCreate.class, OnUpdate.class})
	private Integer quantity = 0;

	@Column(nullable = false)
	private Boolean status = true;

	@Column(name = "short_desc", nullable = false, length = 1000)
	@NotBlank(message = "Mô tả ngắn không được bỏ trống.", groups = {OnCreate.class, OnUpdate.class})
	@Size(min = 10, max = 1000, message = "Mô tả ngắn phải có từ 10 đến 1000 ký tự.", groups = {OnCreate.class, OnUpdate.class})
	private String shortDesc;

	@Column(name = "detail_desc", columnDefinition = "TEXT", nullable = false)
	@NotBlank(message = "Mô tả chi tiết không được bỏ trống.", groups = {OnCreate.class, OnUpdate.class})
	@Size(min = 20, message = "Mô tả chi tiết phải có ít nhất 20 ký tự.", groups = {OnCreate.class, OnUpdate.class})
	private String detailDesc;

    
    @ManyToOne
    @JoinColumn(name = "category_id", nullable = true)
    private Category category;
    
    @OneToMany(mappedBy = "product", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<ProductImage> productImage;


	public Integer getId() {
		return id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}
	
	public String getAvatar() {
		return avatar;
	}

	public void setAvatar(String avatar) {
		this.avatar = avatar;
	}
	
	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public double getCostPrice() {
		return costPrice;
	}

	public void setCostPrice(double costPrice) {
		this.costPrice = costPrice;
	}

	public Integer getQuantity() {
		return quantity;
	}

	public void setQuantity(Integer quantity) {
		this.quantity = quantity;
	}

	public Boolean getStatus() {
		return status;
	}

	public void setStatus(Boolean status) {
		this.status = status;
	}

	public String getShortDesc() {
		return shortDesc;
	}

	public void setShortDesc(String shortDesc) {
		this.shortDesc = shortDesc;
	}

	public String getDetailDesc() {
		return detailDesc;
	}

	public void setDetailDesc(String detailDesc) {
		this.detailDesc = detailDesc;
	}

	public Category getCategory() {
		return category;
	}

	public void setCategory(Category category) {
		this.category = category;
	}

	public List<ProductImage> getProductImage() {
		return productImage;
	}

	public void setProductImage(List<ProductImage> productImage) {
		this.productImage = productImage;
	}

	public static long getSerialversionuid() {
		return serialVersionUID;
	}
	@Override
	public String toString() {
	    return "Product{" +
	            "id=" + id +
	            ", name='" + name + '\'' +
	            ", price=" + price +
	            ", quantity=" + quantity +
	            ", status=" + status +
	            '}';
	}
    
}