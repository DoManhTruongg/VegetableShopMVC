package com.devpro.controller.customer;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.devpro.model.Cart;
import com.devpro.model.CartItem;
import com.devpro.model.Order;
import com.devpro.model.OrderItem;
import com.devpro.model.User;
import com.devpro.service.OrderService;
import com.devpro.service.ProductService;
import com.devpro.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/order")
public class CustomerOrderController {

	@Autowired
	private OrderService orderService;

	@Autowired
	private UserService userService;

	@Autowired
	private ProductService productService;

	private User getCurrentUser() {
		Authentication auth = SecurityContextHolder.getContext().getAuthentication();
		if (auth == null || !auth.isAuthenticated())
			return null;
		return userService.getUserByEmail(auth.getName());
	}

	// GET: hiển thị form
	@PostMapping("/checkout") // từ giỏ hàng → payments.jsp
	public String goToCheckout(HttpSession session) {
		User user = getCurrentUser();
		if (user == null)
			return "redirect:/auth/login";

		Order order = orderService.createOrderFromCart(user);
		session.setAttribute("currentOrder", order);
		return "redirect:/order/payments"; // payments.jsp
	}

	@GetMapping("/payments")
	public String paymentsPage(Model model, HttpSession session) {
		User user = getCurrentUser();
		if (user == null)
			return "redirect:/auth/login";

		// Lấy giỏ hàng
		Cart cart = productService.fetchByUser(user);
		if (cart == null || cart.getCartItems().isEmpty()) {
			return "redirect:/products/cart"; // Giỏ hàng trống
		}

		// Chuẩn bị order tạm để show trên trang thanh toán
		Order order = new Order();
		List<OrderItem> orderItems = new ArrayList<>();
		long total = 0;

		for (CartItem cartItem : cart.getCartItems()) {
			if (cartItem.getQuantity() > 0) {
				// Force load product
				cartItem.getProduct().getPrice();
				cartItem.getProduct().getAvatar();

				OrderItem item = new OrderItem();
				item.setProduct(cartItem.getProduct());
				item.setQuantity(cartItem.getQuantity());
				item.setPrice(cartItem.getProduct().getPrice());
				orderItems.add(item);

				total += cartItem.getProduct().getPrice() * cartItem.getQuantity();
			}
		}

		order.setItems(orderItems);
		order.setTotal(total);

		model.addAttribute("orderItems", orderItems);
		model.addAttribute("order", order);
		model.addAttribute("userLogin", user);

		return "customer/cart/payment"; // tên JSP
	}

	@PostMapping("/checkout/final")
	@ResponseBody
	public String submitCheckout(HttpSession session, @RequestParam String firstName, @RequestParam String lastName,
			@RequestParam String phone, @RequestParam String address, @RequestParam(required = false) String note,
			@RequestParam(defaultValue = "COD") String paymentMethod) {
		User user = getCurrentUser();
		if (user == null)
			return "NOT_LOGGED_IN";

		Order order = (Order) session.getAttribute("currentOrder");
		if (order == null)
			return "NO_ORDER";

		order.setFullname(firstName + " " + lastName);
		order.setPhone(phone);
		order.setShippingAddress(address);
		order.setNote(note);
		order.setPaymentMethod(paymentMethod);
		order.setUser(user);

		orderService.saveOrder(order);
		orderService.clearUserCart(user);
		orderService.clearUserCart(getCurrentUser());
		session.setAttribute("sum", 0);
		session.removeAttribute("currentOrder");

		return "SUCCESS";
	}

	@GetMapping("/history")
	public String orderHistory(Model model, HttpServletRequest request) {
		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("id") == null) {
			// Chưa login, redirect về login page
			return "redirect:/login";
		}

		int userId = (int) session.getAttribute("id");

		
		User currentUser = userService.getUserById(userId); 


		List<Order> orders = orderService.fetchOrderByUser(currentUser);

		if (orders == null) {
			orders = new ArrayList<>();
		}

		model.addAttribute("orders", orders);

		return "customer/order/order-history";
	}
	@PostMapping("/cancel/{orderId}")
    public String cancelOrder(@PathVariable("orderId") int orderId, RedirectAttributes redirectAttributes) {
        boolean result = orderService.cancelOrder(orderId);

        if(result) {
            redirectAttributes.addFlashAttribute("successMessage", "Đơn hàng đã được hủy thành công!");
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Không thể hủy đơn hàng này!");
        }

        return "redirect:/order/history"; 
    }
}
