package com.devpro.service;

import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import com.devpro.model.Cart;
import com.devpro.model.CartItem;
import com.devpro.model.CartItemKey;
import com.devpro.model.Product;
import com.devpro.model.User;
import com.devpro.repository.CartItemRepository;
import com.devpro.repository.CartRepository;
import com.devpro.repository.ProductRepository;
import com.devpro.repository.UserRepository;
import com.devpro.specification.ProductSpecification;
import jakarta.servlet.http.HttpSession;
import jakarta.transaction.Transactional;

@Service
public class ProductService {

	private final ProductRepository productRepository;
	private final CartRepository cartRepository;
	private final UserRepository userRepository;
	private final CartItemRepository cartItemRepository;
	private final UserService userService;

	public ProductService(ProductRepository productRepository, CartRepository cartRepository,
			UserRepository userRepository, CartItemRepository cartItemRepository, UserService userService) {
		this.productRepository = productRepository;
		this.cartRepository = cartRepository;
		this.userRepository = userRepository;
		this.userService = userService;
		this.cartItemRepository = cartItemRepository;
	}

	public List<Product> productList() {
		return this.productRepository.findAll();
	}

	public Product save(Product product) {
		return this.productRepository.save(product);
	}

	public Optional<Product> getById(int id) {
		return productRepository.findById(id);
	}

	@Transactional
	public void deleteProduct(int id) {
		this.productRepository.deleteById(id);
	}
	public Page<Product> findAll(Pageable pageable) {
	    return productRepository.findAll(pageable);
	}

	@Transactional
	public void addProductToCart(String email, int productId, HttpSession session) {
		User user = this.userService.getUserByEmail(email);
		if (user == null)
			return;

		Cart cart = getOrCreateCart(user);

		Optional<Product> optionalProduct = this.productRepository.findById(productId);
		if (optionalProduct.isEmpty())
			return;

		Product product = optionalProduct.get();
		CartItem oldItem = this.cartItemRepository.findByCartAndProduct(cart, product);

		if (oldItem == null) {
			CartItem ct = new CartItem();
			ct.setId(new CartItemKey(cart.getId(), product.getId()));
			ct.setCart(cart);
			ct.setProduct(product);
			ct.setPrice(product.getPrice());
			ct.setQuantity(1);
			ct.setCreatedAt(new Date());
			this.cartItemRepository.save(ct);
			cart.getCartItems().add(ct);
		} else {
			oldItem.setQuantity(oldItem.getQuantity() + 1);
			this.cartItemRepository.save(oldItem);
		}

		// Cập nhật sum và session
		cart.setSum(calculateCartSum(cart));
		this.cartRepository.save(cart);
		session.setAttribute("sum", cart.getSum());
	}

	public Cart fetchByUser(User user) {
		return this.cartRepository.findByUser(user);
	}

	@Transactional
	public Cart getOrCreateCart(User user) {
		Cart cart = cartRepository.findByUser(user);
		if (cart == null) {
			cart = new Cart();
			cart.setUser(user);
			cart.setSum(0);
			cart.setCartItems(new java.util.ArrayList<>());
			cartRepository.save(cart);
		}
		else if (cart.getCartItems() == null) {
	       
	        cart.setCartItems(new java.util.ArrayList<>());
	        cartRepository.save(cart);
	    }
		return cart;
	}

	@Transactional
	public void updateCartQuantity(String email, int productId, int quantity, HttpSession session) {
		User user = userRepository.findByEmail(email);
		if (user == null)
			return;

		Cart cart = getOrCreateCart(user);

		Iterator<CartItem> iter = cart.getCartItems().iterator();
		while (iter.hasNext()) {
			CartItem item = iter.next();
			if (item.getProduct().getId() == productId) {
				if (quantity <= 0) {
					iter.remove();
					cartItemRepository.delete(item);
				} else {
					item.setQuantity(quantity);
					cartItemRepository.save(item);
				}
				break;
			}
		}

		
		cart.setSum(calculateCartSum(cart));
		cartRepository.save(cart);

		
		session.setAttribute("cart", cart);
		session.setAttribute("sum", cart.getSum());
	}

	private int calculateCartSum(Cart cart) {
		if (cart.getCartItems() == null)
			return 0;
		return cart.getCartItems().size();
	}

	@Transactional
	public void clearCart(String email) {
		User user = userRepository.findByEmail(email);
		if (user == null)
			return;

		Cart cart = getOrCreateCart(user);
		if (cart.getCartItems() == null)
			return;

		// Xóa toàn bộ CartItem trong giỏ
		for (CartItem item : cart.getCartItems()) {
			cartItemRepository.delete(item);
		}
		cart.getCartItems().clear();

		cart.setSum(0);
		cartRepository.save(cart);
	}
	public Page<Product> findByFilter(String keyword, Long categoryId, String priceRange, Integer rating, String sort, Pageable pageable) {
        return productRepository.findAll(
                new ProductSpecification(keyword, categoryId, priceRange, rating, sort, true),
                pageable
        );
    }
	public Page<Product> findByFilter(Long categoryId, String priceRange, Integer rating, String sort, Pageable pageable) {
        return findByFilter(null, categoryId, priceRange, rating, sort, pageable);
    }
	public List<Product> searchSuggestions(String keyword, int limit) {
        if (keyword == null || keyword.trim().isEmpty()) return java.util.Collections.emptyList();
        return productRepository.searchSuggestions(keyword.trim(), org.springframework.data.domain.PageRequest.of(0, limit));
    }
}

