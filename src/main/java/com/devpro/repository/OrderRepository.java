package com.devpro.repository;

import java.util.Date;
import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.devpro.model.Order;

@Repository
public interface OrderRepository extends JpaRepository<Order, Integer> {

    @Query("SELECT o FROM Order o LEFT JOIN FETCH o.items i LEFT JOIN FETCH i.product WHERE o.user.id = :userId ORDER BY o.createdAt DESC")
    List<Order> findByUserIdOrderByCreatedAtDesc(@Param("userId") Integer userId);

    @Query("SELECT o FROM Order o WHERE " +
           "(:keyword IS NULL OR :keyword = '' OR LOWER(o.fullname) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(COALESCE(o.phone, '')) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(COALESCE(o.email, '')) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR CAST(o.id AS string) LIKE CONCAT('%', :keyword, '%')) " +
           "AND (:status IS NULL OR :status = '' OR o.status = :status) " +
           "AND (:startDate IS NULL OR o.createdAt >= :startDate) " +
           "AND (:endDate IS NULL OR o.createdAt <= :endDate) " +
           "ORDER BY o.createdAt DESC, o.id DESC")
    Page<Order> findAdminOrders(@Param("keyword") String keyword,
                                @Param("status") String status,
                                @Param("startDate") Date startDate,
                                @Param("endDate") Date endDate,
                                Pageable pageable);

    @Query("SELECT COALESCE(SUM(o.total), 0) FROM Order o " +
           "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate " +
           "AND o.status NOT IN ('Đã Huỷ', 'Đã hủy', 'CANCELLED', 'CANCELED', 'CANCEL', 'FAILED', 'Thất bại')")
    Double sumRevenueBetween(@Param("startDate") Date startDate, @Param("endDate") Date endDate);

    @Query("SELECT COUNT(o) FROM Order o WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate")
    long countOrdersBetween(@Param("startDate") Date startDate, @Param("endDate") Date endDate);

    @Query("SELECT COUNT(o) FROM Order o " +
           "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate " +
           "AND o.status IN ('COMPLETED', 'COMPLETE', 'Hoàn thành', 'Đã giao', 'DELIVERED', 'SUCCESS')")
    long countCompletedOrdersBetween(@Param("startDate") Date startDate, @Param("endDate") Date endDate);

    @Query("SELECT COUNT(o) FROM Order o " +
           "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate " +
           "AND o.status IN ('Đã Huỷ', 'Đã hủy', 'CANCELLED', 'CANCELED', 'CANCEL', 'FAILED', 'Thất bại')")
    long countCancelledOrdersBetween(@Param("startDate") Date startDate, @Param("endDate") Date endDate);

    @Query("SELECT COUNT(o) FROM Order o " +
           "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate " +
           "AND o.status NOT IN ('COMPLETED', 'COMPLETE', 'Hoàn thành', 'Đã giao', 'DELIVERED', 'SUCCESS', 'Đã Huỷ', 'Đã hủy', 'CANCELLED', 'CANCELED', 'CANCEL', 'FAILED', 'Thất bại')")
    long countProcessingOrdersBetween(@Param("startDate") Date startDate, @Param("endDate") Date endDate);

    @Query("SELECT FUNCTION('DATE_FORMAT', o.createdAt, '%Y-%m-%d'), COALESCE(SUM(o.total), 0), COUNT(o) " +
           "FROM Order o " +
           "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate " +
           "AND o.status NOT IN ('Đã Huỷ', 'Đã hủy', 'CANCELLED', 'CANCELED', 'FAILED', 'Thất bại') " +
           "GROUP BY FUNCTION('DATE_FORMAT', o.createdAt, '%Y-%m-%d') " +
           "ORDER BY FUNCTION('DATE_FORMAT', o.createdAt, '%Y-%m-%d') ASC")
    List<Object[]> getRevenueByDay(@Param("startDate") Date startDate, @Param("endDate") Date endDate);

    @Query("SELECT FUNCTION('DATE_FORMAT', o.createdAt, '%Y-%m'), COALESCE(SUM(o.total), 0), COUNT(o) " +
           "FROM Order o " +
           "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate " +
           "AND o.status NOT IN ('Đã Huỷ', 'Đã hủy', 'CANCELLED', 'CANCELED', 'FAILED', 'Thất bại') " +
           "GROUP BY FUNCTION('DATE_FORMAT', o.createdAt, '%Y-%m') " +
           "ORDER BY FUNCTION('DATE_FORMAT', o.createdAt, '%Y-%m') ASC")
    List<Object[]> getRevenueByMonth(@Param("startDate") Date startDate, @Param("endDate") Date endDate);

    @Query("SELECT FUNCTION('DATE_FORMAT', o.createdAt, '%Y'), COALESCE(SUM(o.total), 0), COUNT(o) " +
           "FROM Order o " +
           "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate " +
           "AND o.status NOT IN ('Đã Huỷ', 'Đã hủy', 'CANCELLED', 'CANCELED', 'FAILED', 'Thất bại') " +
           "GROUP BY FUNCTION('DATE_FORMAT', o.createdAt, '%Y') " +
           "ORDER BY FUNCTION('DATE_FORMAT', o.createdAt, '%Y') ASC")
    List<Object[]> getRevenueByYear(@Param("startDate") Date startDate, @Param("endDate") Date endDate);

    @Query("SELECT p.id, p.name, p.avatar, p.price, p.quantity, COALESCE(SUM(oi.quantity), 0), COALESCE(SUM(oi.quantity * oi.price), 0) " +
           "FROM OrderItem oi JOIN oi.order o JOIN oi.product p " +
           "WHERE o.createdAt >= :startDate AND o.createdAt <= :endDate " +
           "AND o.status NOT IN ('Đã Huỷ', 'Đã hủy', 'CANCELLED', 'CANCELED', 'FAILED', 'Thất bại') " +
           "GROUP BY p.id, p.name, p.avatar, p.price, p.quantity " +
           "ORDER BY COALESCE(SUM(oi.quantity), 0) DESC")
    List<Object[]> findTopSellingProducts(@Param("startDate") Date startDate,
                                          @Param("endDate") Date endDate,
                                          Pageable pageable);

    @Query("SELECT o FROM Order o ORDER BY o.createdAt DESC, o.id DESC")
    List<Order> findRecentOrders(Pageable pageable);
}
