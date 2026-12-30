package com.devpro.controller.administrator;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.util.Date;
import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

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

    @GetMapping
    public String getOrders(
            Model model,
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "10") int size,
            @RequestParam(value = "keyword", required = false) String keyword,
            @RequestParam(value = "status", required = false) String status,
            @RequestParam(value = "fromDate", required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fromDate,
            @RequestParam(value = "toDate", required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate toDate) {

        int safePage = Math.max(1, page);
        int safeSize = Math.min(Math.max(size, 5), 100);
        Pageable pageable = PageRequest.of(safePage - 1, safeSize);

        Date start = fromDate != null ? Date.from(fromDate.atStartOfDay(ZoneId.systemDefault()).toInstant()) : null;
        Date end = toDate != null ? Date.from(toDate.atTime(LocalTime.MAX).atZone(ZoneId.systemDefault()).toInstant()) : null;

        Page<Order> orderPage = orderService.getAdminOrders(keyword, status, start, end, pageable);

        model.addAttribute("orders", orderPage.getContent());
        model.addAttribute("pageData", orderPage);
        model.addAttribute("currentPage", safePage);
        model.addAttribute("pageSize", safeSize);
        model.addAttribute("totalPages", orderPage.getTotalPages());
        model.addAttribute("totalItems", orderPage.getTotalElements());
        model.addAttribute("keyword", keyword);
        model.addAttribute("status", status);
        model.addAttribute("fromDate", fromDate != null ? fromDate.toString() : "");
        model.addAttribute("toDate", toDate != null ? toDate.toString() : "");
        model.addAttribute("activeMenu", "orders");

        return "administrator/order/show";
    }

    @GetMapping("/views/{id}")
    public String viewOrder(Model model, @PathVariable("id") Integer id) {
        Order order = orderService.getOrderById(id);
        if (order == null) {
            return "redirect:/admin/orders";
        }
        List<OrderItem> orderDetails = order.getItems();
        model.addAttribute("id", id);
        model.addAttribute("order", order);
        model.addAttribute("orderDetails", orderDetails);
        model.addAttribute("activeMenu", "orders");
        return "administrator/order/view";
    }

    @GetMapping("/updates/{id}")
    public String updateOrderForm(Model model, @PathVariable("id") Integer id) {
        Order order = orderService.getOrderById(id);
        if (order == null) {
            return "redirect:/admin/orders";
        }
        model.addAttribute("newOrder", order);
        model.addAttribute("activeMenu", "orders");
        return "administrator/order/update";
    }

    @PostMapping("/update")
    public String updateOrder(@ModelAttribute("newOrder") @Validated(OnUpdate.class) Order order,
                              BindingResult bindingResult,
                              RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            return "administrator/order/update";
        }
        Order currentOrder = orderService.getOrderById(order.getId());
        if (currentOrder != null) {
            currentOrder.setStatus(order.getStatus());
            currentOrder.setUpdatedAt(new Date());
            orderService.save(currentOrder);
            redirectAttributes.addFlashAttribute("successMessage", "Cập nhật trạng thái đơn hàng #" + currentOrder.getId() + " thành công!");
        }
        return "redirect:/admin/orders";
    }

    @GetMapping("/delete/{id}")
    public String deleteOrder(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        orderService.deleteOrder(id);
        redirectAttributes.addFlashAttribute("successMessage", "Đã xóa đơn hàng #" + id);
        return "redirect:/admin/orders";
    }
}
