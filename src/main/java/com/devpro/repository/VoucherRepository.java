package com.devpro.repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.devpro.model.Voucher;

@Repository
public interface VoucherRepository extends JpaRepository<Voucher, Integer> {

    Optional<Voucher> findByCodeIgnoreCase(String code);

    boolean existsByCodeIgnoreCase(String code);

    boolean existsByCodeIgnoreCaseAndIdNot(String code, Integer id);

    @Query("SELECT v FROM Voucher v WHERE " +
           "(:keyword IS NULL OR :keyword = '' OR LOWER(v.code) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(v.name) LIKE LOWER(CONCAT('%', :keyword, '%'))) " +
           "AND (:status IS NULL OR v.status = :status) " +
           "AND (:validity IS NULL OR :validity = '' OR " +
           "(:validity = 'active' AND v.status = true AND v.startDate <= :now AND v.endDate >= :now AND v.usedCount < v.usageLimit) OR " +
           "(:validity = 'upcoming' AND v.status = true AND v.startDate > :now) OR " +
           "(:validity = 'expired' AND v.endDate < :now) OR " +
           "(:validity = 'exhausted' AND v.usedCount >= v.usageLimit)) " +
           "ORDER BY v.id DESC")
    Page<Voucher> findAdminVouchers(@Param("keyword") String keyword,
                                    @Param("status") Boolean status,
                                    @Param("validity") String validity,
                                    @Param("now") LocalDateTime now,
                                    Pageable pageable);

    @Query("SELECT v FROM Voucher v WHERE v.status = true AND v.startDate <= :now AND v.endDate >= :now AND v.usedCount < v.usageLimit ORDER BY v.endDate ASC")
    List<Voucher> findAvailableVouchers(@Param("now") LocalDateTime now);

    @Query("SELECT v FROM Voucher v WHERE v.status = true AND v.startDate <= :now AND v.endDate >= :now AND v.usedCount < v.usageLimit " +
           "AND v.id NOT IN (SELECT uv.voucher.id FROM UserVoucher uv WHERE uv.user.id = :userId) " +
           "ORDER BY v.endDate ASC")
    List<Voucher> findAvailableVouchersNotSavedByUser(@Param("userId") Integer userId, @Param("now") LocalDateTime now);

    @Modifying
    @Query("UPDATE Voucher v SET v.usedCount = v.usedCount + 1, v.updatedAt = :now " +
           "WHERE v.id = :id AND v.status = true AND v.usedCount < v.usageLimit " +
           "AND v.startDate <= :now AND v.endDate >= :now")
    int incrementUsedCountIfValid(@Param("id") Integer id, @Param("now") LocalDateTime now);

    @Query("SELECT COUNT(v) FROM Voucher v WHERE v.status = true AND v.startDate <= :now AND v.endDate >= :now AND v.usedCount < v.usageLimit")
    long countActiveVouchers(@Param("now") LocalDateTime now);
}
