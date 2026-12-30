package com.devpro.service;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.devpro.model.Cart;
import com.devpro.model.CartItem;
import com.devpro.model.Order;
import com.devpro.model.OrderItem;
import com.devpro.model.OrderItemKey;
import com.devpro.model.User;
import com.devpro.repository.OrderRepository;

import jakarta.transaction.Transactional;

@Service
public class OrderService {

	@Autowired
	private OrderRepository orderRepository;

	@Autowired
	private ProductService productService;

	// Tạo Order tạm thời từ cart, chưa save
	public Order createOrderFromCart(User user) {
		Cart cart = productService.fetchByUser(user);
		if (cart == null || cart.getCartItems().isEmpty())
			return null;

		Order order = new Order();
		order.setUser(user);
		order.setStatus("PENDING");
		order.setCreatedAt(new Date());
		order.setUpdatedAt(new Date());

		double total = 0;
		for (CartItem item : cart.getCartItems()) {
			OrderItem orderItem = new OrderItem();
			orderItem.setOrder(order);
			orderItem.setProduct(item.getProduct());
			orderItem.setQuantity(item.getQuantity());
			orderItem.setPrice(item.getPrice());
			orderItem.setProductName(item.getProduct().getName());
			total += item.getQuantity() * item.getPrice();
			order.getItems().add(orderItem);
		}
		order.setSubtotal(total);
		order.setDiscountAmount(0);
		order.setTotal(total);
		return order; // chưa save
	}

	@Transactional
	public Order saveOrder(Order order) {
		// 1️⃣ Thiết lập thời gian
		order.setUpdatedAt(new Date());
		if (order.getCreatedAt() == null) {
			order.setCreatedAt(new Date());
		}
		var tempItems = new ArrayList<>(order.getItems());
		order.getItems().clear();
		Order savedOrder = orderRepository.save(order);
		for (OrderItem item : tempItems) {
			OrderItemKey key = new OrderItemKey();
			key.setOrderId(savedOrder.getId());
			key.setProductId(item.getProduct().getId());

			item.setId(key);
			item.setOrder(savedOrder);
		}
		savedOrder.setItems(tempItems);
		return orderRepository.save(savedOrder);
	}

	public List<Order> getAllOrders() {
		return orderRepository.findAll();
	}

	public org.springframework.data.domain.Page<Order> getAdminOrders(String keyword, String status, Date startDate, Date endDate, org.springframework.data.domain.Pageable pageable) {
		String cleanKeyword = (keyword == null || keyword.trim().isEmpty()) ? null : keyword.trim();
		String cleanStatus = (status == null || status.trim().isEmpty()) ? null : status.trim();
		return orderRepository.findAdminOrders(cleanKeyword, cleanStatus, startDate, endDate, pageable);
	}

	public Order getOrderById(Integer id) {
		return orderRepository.findById(id).orElse(null);
	}

	public Optional<Order> findById(Integer id) {
		return orderRepository.findById(id);
	}

	public void clearUserCart(User user) {
		productService.clearCart(user.getEmail());
	}

	@Transactional
	public void deleteOrder(int id) {
		this.orderRepository.deleteById(id);
	}

	public Order save(Order order) {
		return orderRepository.save(order);
	}
	@Transactional
	public List<Order> fetchOrderByUser(User user) {
	    return orderRepository.findByUserIdOrderByCreatedAtDesc(user.getId());
	}
	public boolean cancelOrder(int orderId) {
	    Optional<Order> optionalOrder = orderRepository.findById(orderId);
	    if(optionalOrder.isPresent()) {
	        Order order = optionalOrder.get();
	        // Chỉ hủy khi trạng thái là PENDING
	        if(order.getStatus().equals("PENDING")) {
	            order.setStatus("Đã Huỷ");
	            orderRepository.save(order);
	            return true;
	        }
	    }
	    return false;
	}

}
