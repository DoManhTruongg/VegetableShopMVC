package com.devpro.controller.administrator;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.devpro.model.Order;
import com.devpro.model.OrderItem;
import com.devpro.service.OrderService;
import com.devpro.validation.OnUpdate;

@Controller
@RequestMapping("/admin/orders")
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    // Hiển thị danh sách order
    @GetMapping()
    public String getOrders(Model model) {
        List<Order> orders = orderService.getAllOrders();
        model.addAttribute("orders", orders);
        return "administrator/order/show";
    }

    // Xem chi tiết order
    @GetMapping("views/{id}")
    public String viewOrder(Model model, @PathVariable("id") Integer id) {
        Order order = orderService.getOrderById(id);
        if (order == null) {
            return "redirect:/admin/order";
        }

        List<OrderItem> orderDetails = order.getItems();
        model.addAttribute("id", id);
        model.addAttribute("order", order);
        model.addAttribute("orderDetails", orderDetails);
        return "administrator/order/view";
    }

    // Cập nhật trạng thái order
    @GetMapping("/updates/{id}")
    public String updateOrderForm(Model model, @PathVariable("id") Integer id) {
        Order order = orderService.getOrderById(id);
        if (order == null) {
            return "redirect:/admin/order";
        }
        model.addAttribute("newOrder", order);
        return "administrator/order/update";
    }

    @PostMapping("/update")
    public String updateOrder(@ModelAttribute("newOrder") @Validated(OnUpdate.class) Order order,
                              BindingResult bindingResult) {

        List<FieldError> errors = bindingResult.getFieldErrors();
        for (FieldError error : errors) {
            System.out.println(error.getField() + " - " + error.getDefaultMessage());
        }

        if (bindingResult.hasErrors()) {
            return "administrator/order/updates";
        }

        Order currentOrder = orderService.getOrderById(order.getId());
        if (currentOrder != null) {
            currentOrder.setStatus(order.getStatus());
            orderService.save(currentOrder);
        }

        return "redirect:/admin/orders";
    }

    // Xóa order
    @GetMapping("/delete/{id}")
    public String deleteOrder(@PathVariable("id") Integer id) {
        orderService.deleteOrder(id);
        return "redirect:/admin/orders";
    }
}
