package com.devpro.controller.administrator.product;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import com.devpro.model.Product;
import com.devpro.service.ProductService;
import com.devpro.service.UploadService;
import com.devpro.validation.OnCreate;
import com.devpro.validation.OnUpdate;

@Controller
@RequestMapping("/admin/products")
public class ProductController {

	private final ProductService ps;
	private final UploadService uploadService;

	public ProductController(ProductService ps, UploadService uploadService) {
		this.ps = ps;
		this.uploadService = uploadService;
	}

	// Hiển thị tất cả sản phẩm
	@GetMapping
	public String getAllProducts(Model model) {
		List<Product> productList = ps.productList();
		model.addAttribute("products", productList);
		return "administrator/product/all-product/show";
	}

	// Tạo sản phẩm mới
	@GetMapping("/creates")
	public String createForm(Model model) {
		model.addAttribute("newProduct", new Product());
		return "administrator/product/all-product/create";
	}

	@PostMapping("/create")
	public String create(@ModelAttribute("newProduct") Product product, BindingResult bindingResult,
			@RequestParam("truongFile") MultipartFile file) {

		if (file.isEmpty()) {
			bindingResult.rejectValue("avatar", "avatar.empty", "Ảnh sản phẩm không được bỏ trống.");
		} else {
			String fileName = uploadService.handleSaveUploadFile(file, "product");
			product.setAvatar(fileName);
		}

		if (bindingResult.hasErrors()) {
			return "administrator/product/all-product/create";
		}

		ps.save(product);
		return "redirect:/admin/products";
	}

	@GetMapping("/views/{id}")
	public String viewProduct(Model model, @PathVariable("id") int id) {
		Optional<Product> productOpt = ps.getById(id);
		if (productOpt.isEmpty()) {
			return "redirect:/admin/products";
		}
		model.addAttribute("product", productOpt.get());
		return "administrator/product/all-product/view";
	}

	// Cập nhật sản phẩm
	@GetMapping("/updates/{id}")
	public String updateForm(@PathVariable("id") int id, Model model) {
		Optional<Product> opt = ps.getById(id);
		if (opt.isEmpty())
			return "redirect:/admin/products";
		model.addAttribute("updateProduct", opt.get());
		return "administrator/product/all-product/update";
	}

	@PostMapping("/update")
	public String update(@ModelAttribute("updateProduct") @Validated(OnUpdate.class) Product product,
			BindingResult result, @RequestParam("truongFile") MultipartFile file) {

		if (result.hasErrors())
			return "administrator/product/all-product/update";

		Optional<Product> currentOpt = ps.getById(product.getId());
		if (currentOpt.isPresent()) {
			Product current = currentOpt.get();
			current.setName(product.getName());
			current.setPrice(product.getPrice());
			current.setStatus(product.getStatus());
			current.setQuantity(product.getQuantity());
			current.setShortDesc(product.getShortDesc());
			current.setDetailDesc(product.getDetailDesc());

			if (!file.isEmpty()) {
				String fileName = uploadService.handleSaveUploadFile(file, "product");
				current.setAvatar(fileName);
			}
			ps.save(current);
		}
		return "redirect:/admin/products";
	}

	// Xóa sản phẩm
	@GetMapping("/deletes/{id}")
	public String delete(@PathVariable("id") int id) {
		ps.deleteProduct(id);
		return "redirect:/admin/products";
	}
}
