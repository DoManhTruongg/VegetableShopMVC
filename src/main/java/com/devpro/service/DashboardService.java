package com.devpro.service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;

import com.devpro.model.Order;
import com.devpro.repository.NewsRepository;
import com.devpro.repository.OrderRepository;
import com.devpro.repository.ProductRepository;
import com.devpro.repository.SlideRepository;
import com.devpro.repository.UserRepository;
import com.devpro.repository.VoucherRepository;

@Service
public class DashboardService {

    private final UserRepository userRepository;
    private final ProductRepository productRepository;
    private final OrderRepository orderRepository;
    private final SlideRepository slideRepository;
    private final NewsRepository newsRepository;
    private final VoucherRepository voucherRepository;

    public DashboardService(UserRepository userRepository,
                            ProductRepository productRepository,
                            OrderRepository orderRepository,
                            SlideRepository slideRepository,
                            NewsRepository newsRepository,
                            VoucherRepository voucherRepository) {
        this.userRepository = userRepository;
        this.productRepository = productRepository;
        this.orderRepository = orderRepository;
        this.slideRepository = slideRepository;
        this.newsRepository = newsRepository;
        this.voucherRepository = voucherRepository;
    }

    public Map<String, Object> getDashboardData(String filterType, Integer month, Integer year,
                                                LocalDate fromDate, LocalDate toDate) {
        LocalDate now = LocalDate.now();
        String effectiveFilter = (filterType == null || filterType.isBlank()) ? "month" : filterType;
        int effectiveYear = (year == null || year < 2000 || year > 2100) ? now.getYear() : year;
        int effectiveMonth = (month == null || month < 1 || month > 12) ? now.getMonthValue() : month;

        LocalDate startLocal;
        LocalDate endLocal;
        String groupMode; // day, month, year

        switch (effectiveFilter) {
            case "today":
                startLocal = now;
                endLocal = now;
                groupMode = "day";
                break;
            case "day":
                startLocal = (fromDate != null) ? fromDate : now;
                endLocal = startLocal;
                groupMode = "day";
                break;
            case "year":
                startLocal = LocalDate.of(effectiveYear, 1, 1);
                endLocal = LocalDate.of(effectiveYear, 12, 31);
                groupMode = "month";
                break;
            case "all":
                startLocal = LocalDate.of(2020, 1, 1);
                endLocal = now.plusDays(1);
                groupMode = "year";
                break;
            case "custom":
                startLocal = (fromDate != null) ? fromDate : now.minusDays(29);
                endLocal = (toDate != null) ? toDate : now;
                if (endLocal.isBefore(startLocal)) {
                    LocalDate tmp = startLocal;
                    startLocal = endLocal;
                    endLocal = tmp;
                }
                long daysBetween = java.time.temporal.ChronoUnit.DAYS.between(startLocal, endLocal);
                groupMode = daysBetween > 90 ? "month" : "day";
                break;
            case "month":
            default:
                effectiveFilter = "month";
                startLocal = LocalDate.of(effectiveYear, effectiveMonth, 1);
                endLocal = startLocal.withDayOfMonth(startLocal.lengthOfMonth());
                groupMode = "day";
                break;
        }

        LocalDateTime startDateTime = startLocal.atStartOfDay();
        LocalDateTime endDateTime = endLocal.atTime(LocalTime.MAX);
        Date startDate = Date.from(startDateTime.atZone(ZoneId.systemDefault()).toInstant());
        Date endDate = Date.from(endDateTime.atZone(ZoneId.systemDefault()).toInstant());

        Map<String, Object> data = new HashMap<>();

        // Filter metadata
        data.put("filterType", effectiveFilter);
        data.put("selectedMonth", effectiveMonth);
        data.put("selectedYear", effectiveYear);
        data.put("fromDate", startLocal.toString());
        data.put("toDate", endLocal.toString());
        data.put("groupMode", groupMode);

        // Global totals
        data.put("countUsers", userRepository.count());
        data.put("countProducts", productRepository.count());
        data.put("countOrders", orderRepository.count());
        data.put("countSlides", slideRepository.count());
        data.put("countNews", newsRepository.count());
        data.put("countActiveVouchers", voucherRepository.countActiveVouchers(LocalDateTime.now()));
        data.put("countInStockProducts", productRepository.countInStockProducts());
        data.put("countOutOfStockProducts", productRepository.countOutOfStockProducts());
        data.put("countLowStockProducts", productRepository.countLowStockProducts());
        data.put("totalStockQuantity", productRepository.sumTotalStockQuantity());

        // Filtered metrics
        Double filteredRevenue = orderRepository.sumRevenueBetween(startDate, endDate);
        long filteredOrders = orderRepository.countOrdersBetween(startDate, endDate);
        long completedOrders = orderRepository.countCompletedOrdersBetween(startDate, endDate);
        long processingOrders = orderRepository.countProcessingOrdersBetween(startDate, endDate);
        long cancelledOrders = orderRepository.countCancelledOrdersBetween(startDate, endDate);
        long newUsers = userRepository.countNewUsersBetween(startDateTime, endDateTime);

        data.put("totalRevenue", filteredRevenue == null ? 0.0 : filteredRevenue);
        data.put("filteredOrders", filteredOrders);
        data.put("completedOrders", completedOrders);
        data.put("processingOrders", processingOrders);
        data.put("cancelledOrders", cancelledOrders);
        data.put("newUsersCount", newUsers);

        // Revenue chart series
        List<Object[]> revenueRows;
        if ("year".equals(groupMode)) {
            revenueRows = orderRepository.getRevenueByYear(startDate, endDate);
        } else if ("month".equals(groupMode)) {
            revenueRows = orderRepository.getRevenueByMonth(startDate, endDate);
        } else {
            revenueRows = orderRepository.getRevenueByDay(startDate, endDate);
        }

        List<String> revenueLabels = new ArrayList<>();
        List<Double> revenueValues = new ArrayList<>();
        List<Long> orderCountValues = new ArrayList<>();
        for (Object[] row : revenueRows) {
            revenueLabels.add(String.valueOf(row[0]));
            revenueValues.add(row[1] == null ? 0.0 : ((Number) row[1]).doubleValue());
            orderCountValues.add(row[2] == null ? 0L : ((Number) row[2]).longValue());
        }
        data.put("revenueLabels", revenueLabels);
        data.put("revenueValues", revenueValues);
        data.put("orderCountValues", orderCountValues);

        // New users chart series
        List<Object[]> userRows = "day".equals(groupMode)
                ? userRepository.countNewUsersByDay(startDateTime, endDateTime)
                : userRepository.countNewUsersByMonth(startDateTime, endDateTime);
        List<String> userLabels = new ArrayList<>();
        List<Long> userValues = new ArrayList<>();
        for (Object[] row : userRows) {
            userLabels.add(String.valueOf(row[0]));
            userValues.add(row[1] == null ? 0L : ((Number) row[1]).longValue());
        }
        data.put("newUserLabels", userLabels);
        data.put("newUserValues", userValues);

        // Top selling products
        List<Object[]> topProductRows = orderRepository.findTopSellingProducts(startDate, endDate, PageRequest.of(0, 8));
        List<Map<String, Object>> topProducts = new ArrayList<>();
        for (Object[] row : topProductRows) {
            Map<String, Object> item = new HashMap<>();
            item.put("id", row[0]);
            item.put("name", row[1]);
            item.put("avatar", row[2]);
            item.put("price", row[3]);
            item.put("stock", row[4]);
            item.put("soldQty", row[5]);
            item.put("revenue", row[6]);
            topProducts.add(item);
        }
        data.put("topProducts", topProducts);

        // Recent orders
        List<Order> recentOrders = orderRepository.findRecentOrders(PageRequest.of(0, 6));
        data.put("recentOrders", recentOrders);

        return data;
    }
}
