package com.devpro.controller.customer;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.data.domain.Pageable;
import com.devpro.model.Cart;
import com.devpro.model.CartItem;
import com.devpro.model.Product;
import com.devpro.model.ProductHighlight;
import com.devpro.model.ProductImage;
import com.devpro.model.User;
import com.devpro.repository.ProductImageRepository;
import com.devpro.service.CategoryService;
import com.devpro.service.ProductHighlightService;
import com.devpro.service.ProductService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/products")
public class CustomerProductController {

	private final ProductService productService;
	private final CategoryService categoryService;

	@Autowired
	private ProductHighlightService productHighlightService;

	@Autowired
	private ProductImageRepository productImageRepository;
	

	public CustomerProductController(ProductService productService, CategoryService categoryService) {
		this.productService = productService;
		this.categoryService = categoryService;
	}

	@GetMapping
    public String listProducts(
            Model model,
            @RequestParam(value="page", defaultValue="1") int page,
            @RequestParam(value="limit", defaultValue="12") int limit,
            @RequestParam(value="category", required=false) Long categoryId,
            @RequestParam(value="priceRange", required=false) String priceRange,
            @RequestParam(value="rating", required=false) Integer rating,
            @RequestParam(value="sort", defaultValue="newest") String sort) {

        Pageable pageable = PageRequest.of(page - 1, limit);
        Page<Product> productPage = productService.findByFilter(categoryId, priceRange, rating, sort, pageable);

        model.addAttribute("products", productPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", productPage.getTotalPages());

        Map<String, Object> filters = new HashMap<>();
        filters.put("category", categoryId);
        filters.put("priceRange", priceRange);
        filters.put("rating", rating);
        filters.put("sort", sort);
        filters.put("limit", limit);
        model.addAttribute("appliedFilters", filters);

        model.addAttribute("categories", categoryService.findAll());

        return "customer/product/show-product";
    }

	@GetMapping("/detail/{id}")
	public String productDetail(@PathVariable("id") int id, Model model) {
		Optional<Product> productOpt = productService.getById(id);

		if (productOpt.isEmpty()) {
			return "redirect:/home";
		}

		Product product = productOpt.get();

		model.addAttribute("product", product);
		model.addAttribute("pageTitle", product.getName());
		model.addAttribute("brand", "Vegetable Shop");

		List<ProductImage> images = productImageRepository.findByProductIdOrderBySortOrderAsc(id);
		model.addAttribute("images", images);

		List<ProductHighlight> relatedHighlights = productHighlightService
				.getHighlightsByType(ProductHighlight.HighlightType.RELATED);

		List<Product> relatedProducts = relatedHighlights.stream().map(ProductHighlight::getProduct).toList();
		model.addAttribute("relatedProducts", relatedProducts);

		return "customer/product/detail-product";
	}

	@PostMapping("/add-product-to-cart/{id}")
	@ResponseBody
	public ResponseEntity<?> addProductToCart(@PathVariable("id") int id, HttpServletRequest request) {
		HttpSession session = request.getSession(false);
		if (session == null) {
			return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("message", "Chưa đăng nhập"));
		}

		String email = (String) session.getAttribute("email");
		productService.addProductToCart(email, id, session);

		// ✅ Lấy tổng số lượng trong giỏ hàng (sum)
		Integer totalQuantity = (Integer) session.getAttribute("sum");
		if (totalQuantity == null)
			totalQuantity = 0;

		return ResponseEntity
				.ok(Map.of("message", "Đã thêm sản phẩm vào giỏ hàng", "id", id, "totalQuantity", totalQuantity));
	}

	@GetMapping("/cart")
	public String getCartPage(Model model, HttpServletRequest request) {
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("id") == null) {
			return "redirect:/login";
		}
		int id = (int) session.getAttribute("id");
		User currentUser = new User();
		currentUser.setId(id);
		Cart cart = productService.getOrCreateCart(currentUser);
		List<CartItem> cartItems = cart.getCartItems();
		if (cartItems == null) {
			cartItems = new ArrayList<>();
			cart.setCartItems(cartItems);
		}
		double totalPrice = 0;
		for (CartItem ct : cartItems) {
			totalPrice += ct.getPrice() * ct.getQuantity();
		}
		model.addAttribute("cartItems", cartItems);
		model.addAttribute("totalPrice", totalPrice);
		model.addAttribute("sum", cart.getSum());

		return "customer/cart/showCart";
	}

	@PostMapping("/cart/update/{productId}")
	@ResponseBody
	public ResponseEntity<?> updateQuantity(@PathVariable("productId") int productId,
			@RequestParam("quantity") int quantity, HttpSession session) {

		String email = (String) session.getAttribute("email");
		if (email == null) {
			return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body("Chưa đăng nhập");
		}

		productService.updateCartQuantity(email, productId, quantity, session);

		return ResponseEntity
				.ok(Map.of("message", "Cập nhật thành công", "productId", productId, "quantity", quantity));
	}

	@PostMapping("/delete-cart-product/{productId}")
	@ResponseBody
	public ResponseEntity<?> deleteCartProduct(@PathVariable("productId") int productId, HttpSession session) {
		String email = (String) session.getAttribute("email");
		if (email == null) {
			return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(Map.of("message", "Chưa đăng nhập"));
		}
		productService.updateCartQuantity(email, productId, 0, session);
		Cart cart = (Cart) session.getAttribute("cart");
		int sum = 0;
		if (cart != null && cart.getCartItems() != null) {
			sum = cart.getCartItems().stream().mapToInt(CartItem::getQuantity).sum();
		}
		return ResponseEntity.ok(Map.of("message", "Đã xóa sản phẩm", "productId", productId, "sum", sum));
	}

}
