package com.devpro.controller.administrator;

import java.time.LocalDate;
import java.util.Map;

import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.devpro.service.DashboardService;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;

@Controller
@RequestMapping("/admin")
public class DashboardController {

    private final DashboardService dashboardService;
    private final ObjectMapper objectMapper;

    public DashboardController(DashboardService dashboardService, ObjectMapper objectMapper) {
        this.dashboardService = dashboardService;
        this.objectMapper = objectMapper;
    }

    @GetMapping
    public String getDashboard(
            Model model,
            @RequestParam(value = "filterType", defaultValue = "month") String filterType,
            @RequestParam(value = "month", required = false) Integer month,
            @RequestParam(value = "year", required = false) Integer year,
            @RequestParam(value = "fromDate", required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate fromDate,
            @RequestParam(value = "toDate", required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate toDate) {

        Map<String, Object> data = dashboardService.getDashboardData(filterType, month, year, fromDate, toDate);
        model.addAllAttributes(data);

        int currentYear = LocalDate.now().getYear();
        model.addAttribute("currentYear", currentYear);
        model.addAttribute("activeMenu", "dashboard");

        try {
            model.addAttribute("revenueLabelsJson", objectMapper.writeValueAsString(data.get("revenueLabels")));
            model.addAttribute("revenueValuesJson", objectMapper.writeValueAsString(data.get("revenueValues")));
            model.addAttribute("orderCountValuesJson", objectMapper.writeValueAsString(data.get("orderCountValues")));
            model.addAttribute("newUserLabelsJson", objectMapper.writeValueAsString(data.get("newUserLabels")));
            model.addAttribute("newUserValuesJson", objectMapper.writeValueAsString(data.get("newUserValues")));
        } catch (JsonProcessingException e) {
            model.addAttribute("revenueLabelsJson", "[]");
            model.addAttribute("revenueValuesJson", "[]");
            model.addAttribute("orderCountValuesJson", "[]");
            model.addAttribute("newUserLabelsJson", "[]");
            model.addAttribute("newUserValuesJson", "[]");
        }

        return "administrator/dashboard/show";
    }
}
