package com.devpro.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.devpro.model.UserVoucher;

@Repository
public interface UserVoucherRepository extends JpaRepository<UserVoucher, Integer> {

    Optional<UserVoucher> findByUserIdAndVoucherId(Integer userId, Integer voucherId);

    boolean existsByUserIdAndVoucherId(Integer userId, Integer voucherId);

    @Query("SELECT uv FROM UserVoucher uv JOIN FETCH uv.voucher v WHERE uv.user.id = :userId ORDER BY uv.savedAt DESC")
    List<UserVoucher> findAllByUserIdWithVoucher(@Param("userId") Integer userId);
}
