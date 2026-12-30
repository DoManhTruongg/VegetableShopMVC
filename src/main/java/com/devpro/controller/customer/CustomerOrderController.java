package com.devpro.controller.customer;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.devpro.model.Cart;
import com.devpro.model.CartItem;
import com.devpro.model.Order;
import com.devpro.model.OrderItem;
import com.devpro.model.User;
import com.devpro.model.UserVoucher;
import com.devpro.model.Voucher;
import com.devpro.service.OrderService;
import com.devpro.service.ProductService;
import com.devpro.service.UserService;
import com.devpro.service.VoucherService;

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

    @Autowired
    private VoucherService voucherService;

    private User getCurrentUser() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !auth.isAuthenticated() || "anonymousUser".equals(auth.getPrincipal())) {
            return null;
        }
        return userService.getUserByEmail(auth.getName());
    }

    @PostMapping("/checkout")
    public String goToCheckout(HttpSession session) {
        User user = getCurrentUser();
        if (user == null) {
            return "redirect:/auth/login";
        }
        Order order = orderService.createOrderFromCart(user);
        session.setAttribute("currentOrder", order);
        session.removeAttribute("appliedVoucherCode");
        session.removeAttribute("appliedDiscount");
        return "redirect:/order/payments";
    }

    @GetMapping("/payments")
    public String paymentsPage(Model model, HttpSession session) {
        User user = getCurrentUser();
        if (user == null) {
            return "redirect:/auth/login";
        }

        Cart cart = productService.fetchByUser(user);
        if (cart == null || cart.getCartItems().isEmpty()) {
            return "redirect:/products/cart";
        }

        Order order = new Order();
        List<OrderItem> orderItems = new ArrayList<>();
        double subtotal = 0;

        for (CartItem cartItem : cart.getCartItems()) {
            if (cartItem.getQuantity() > 0) {
                cartItem.getProduct().getPrice();
                cartItem.getProduct().getAvatar();

                OrderItem item = new OrderItem();
                item.setProduct(cartItem.getProduct());
                item.setQuantity(cartItem.getQuantity());
                item.setPrice(cartItem.getProduct().getPrice());
                item.setProductName(cartItem.getProduct().getName());
                orderItems.add(item);

                subtotal += cartItem.getProduct().getPrice() * cartItem.getQuantity();
            }
        }

        order.setItems(orderItems);
        order.setSubtotal(subtotal);
        order.setDiscountAmount(0);
        order.setTotal(subtotal);

        // Save fresh order in session if missing
        session.setAttribute("currentOrder", orderService.createOrderFromCart(user));

        // Load user's usable vouchers for picker
        List<UserVoucher> savedList = voucherService.getUserVouchers(user.getId());
        List<Voucher> usableVouchers = new ArrayList<>();
        for (UserVoucher uv : savedList) {
            if (uv.getStatus() == UserVoucher.Status.SAVED && uv.getVoucher().isCurrentlyActive()) {
                usableVouchers.add(uv.getVoucher());
            }
        }
        List<Voucher> publicVouchers = voucherService.getAvailableVouchers();

        model.addAttribute("orderItems", orderItems);
        model.addAttribute("order", order);
        model.addAttribute("userLogin", user);
        model.addAttribute("savedUsableVouchers", usableVouchers);
        model.addAttribute("publicVouchers", publicVouchers);

        return "customer/cart/payment";
    }

    @PostMapping("/apply-voucher")
    @ResponseBody
    public Map<String, Object> applyVoucher(@RequestParam("code") String code, HttpSession session) {
        Map<String, Object> response = new HashMap<>();
        User user = getCurrentUser();
        if (user == null) {
            response.put("valid", false);
            response.put("message", "Vui lòng đăng nhập để sử dụng mã giảm giá.");
            return response;
        }

        Order order = (Order) session.getAttribute("currentOrder");
        if (order == null) {
            order = orderService.createOrderFromCart(user);
            session.setAttribute("currentOrder", order);
        }
        if (order == null || order.getItems().isEmpty()) {
            response.put("valid", false);
            response.put("message", "Giỏ hàng trống.");
            return response;
        }

        double subtotal = order.getSubtotal() > 0 ? order.getSubtotal() : order.getTotal();
        Map<String, Object> validation = voucherService.validateVoucher(code, subtotal, user);

        if (Boolean.TRUE.equals(validation.get("valid"))) {
            Voucher voucher = (Voucher) validation.get("voucher");
            double discount = (double) validation.get("discountAmount");
            double finalTotal = (double) validation.get("finalTotal");

            session.setAttribute("appliedVoucherCode", voucher.getCode());
            session.setAttribute("appliedDiscount", discount);

            response.put("valid", true);
            response.put("voucherCode", voucher.getCode());
            response.put("voucherName", voucher.getName());
            response.put("subtotal", subtotal);
            response.put("discountAmount", discount);
            response.put("finalTotal", finalTotal);
            response.put("message", validation.get("message"));
        } else {
            session.removeAttribute("appliedVoucherCode");
            session.removeAttribute("appliedDiscount");
            response.put("valid", false);
            response.put("subtotal", subtotal);
            response.put("discountAmount", 0.0);
            response.put("finalTotal", subtotal);
            response.put("message", validation.get("message"));
        }
        return response;
    }

    @PostMapping("/remove-voucher")
    @ResponseBody
    public Map<String, Object> removeVoucher(HttpSession session) {
        session.removeAttribute("appliedVoucherCode");
        session.removeAttribute("appliedDiscount");
        User user = getCurrentUser();
        double subtotal = 0;
        if (user != null) {
            Order order = orderService.createOrderFromCart(user);
            if (order != null) {
                subtotal = order.getSubtotal() > 0 ? order.getSubtotal() : order.getTotal();
            }
        }
        Map<String, Object> response = new HashMap<>();
        response.put("valid", true);
        response.put("subtotal", subtotal);
        response.put("discountAmount", 0.0);
        response.put("finalTotal", subtotal);
        response.put("message", "Đã gỡ mã giảm giá.");
        return response;
    }

    @PostMapping("/checkout/final")
    @ResponseBody
    @Transactional
    public String submitCheckout(HttpSession session,
                                 @RequestParam String firstName,
                                 @RequestParam String lastName,
                                 @RequestParam String phone,
                                 @RequestParam String address,
                                 @RequestParam(required = false) String note,
                                 @RequestParam(defaultValue = "COD") String paymentMethod,
                                 @RequestParam(required = false) String voucherCode) {
        User user = getCurrentUser();
        if (user == null) {
            return "NOT_LOGGED_IN";
        }

        if (firstName == null || firstName.trim().isEmpty() || lastName == null || lastName.trim().isEmpty()) {
            return "VOUCHER_ERROR:Vui lòng nhập đầy đủ họ và tên người nhận.";
        }
        if (address == null || address.trim().length() < 5) {
            return "VOUCHER_ERROR:Địa chỉ giao hàng phải có ít nhất 5 ký tự.";
        }
        if (phone == null || !phone.trim().matches("^(0|\\+84)(3|5|7|8|9)[0-9]{8}$")) {
            return "VOUCHER_ERROR:Số điện thoại Việt Nam không hợp lệ.";
        }

        Order order = orderService.createOrderFromCart(user);
        if (order == null || order.getItems().isEmpty()) {
            return "NO_ORDER";
        }

        double subtotal = order.getSubtotal() > 0 ? order.getSubtotal() : order.getTotal();
        double discountAmount = 0.0;
        Voucher appliedVoucher = null;

        String codeToUse = (voucherCode != null && !voucherCode.trim().isEmpty())
                ? voucherCode.trim()
                : (String) session.getAttribute("appliedVoucherCode");

        if (codeToUse != null && !codeToUse.isBlank()) {
            Map<String, Object> validation = voucherService.validateVoucher(codeToUse, subtotal, user);
            if (!Boolean.TRUE.equals(validation.get("valid"))) {
                return "VOUCHER_ERROR:" + validation.get("message");
            }
            appliedVoucher = (Voucher) validation.get("voucher");
            discountAmount = (double) validation.get("discountAmount");
        }

        order.setFullname((firstName + " " + lastName).trim());
        order.setEmail(user.getEmail());
        order.setPhone(phone);
        order.setShippingAddress(address);
        order.setNote(note);
        order.setPaymentMethod(paymentMethod);
        order.setUser(user);
        order.setSubtotal(subtotal);
        order.setDiscountAmount(discountAmount);
        order.setTotal(Math.max(0.0, subtotal - discountAmount));
        if (appliedVoucher != null) {
            order.setVoucher(appliedVoucher);
            order.setVoucherCode(appliedVoucher.getCode());
        }

        Order savedOrder = orderService.saveOrder(order);

        if (appliedVoucher != null) {
            try {
                voucherService.redeemVoucherAtomically(appliedVoucher, user, savedOrder);
            } catch (IllegalStateException ex) {
                org.springframework.transaction.interceptor.TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
                return "VOUCHER_ERROR:" + ex.getMessage();
            }
        }

        orderService.clearUserCart(user);
        session.setAttribute("sum", 0);
        session.removeAttribute("currentOrder");
        session.removeAttribute("appliedVoucherCode");
        session.removeAttribute("appliedDiscount");

        return "SUCCESS";
    }

    @GetMapping("/history")
    public String orderHistory(Model model, HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("id") == null) {
            return "redirect:/auth/login";
        }
        int userId = (int) session.getAttribute("id");
        User currentUser = userService.getUserById(userId);
        List<Order> orders = orderService.fetchOrderByUser(currentUser);
        if (orders == null) orders = new ArrayList<>();
        model.addAttribute("orders", orders);
        return "customer/order/order-history";
    }

    @PostMapping("/cancel/{orderId}")
    public String cancelOrder(@PathVariable("orderId") int orderId, RedirectAttributes redirectAttributes) {
        boolean result = orderService.cancelOrder(orderId);
        if (result) {
            redirectAttributes.addFlashAttribute("successMessage", "Đơn hàng đã được hủy thành công!");
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Không thể hủy đơn hàng này!");
        }
        return "redirect:/order/history";
    }
}
