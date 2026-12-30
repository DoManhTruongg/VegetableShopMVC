package com.devpro.repository;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.devpro.model.User;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {
    boolean existsByEmail(String email);
    boolean existsByEmailIgnoreCase(String email);
    User findByEmail(String email);

    @Query("SELECT COUNT(u) FROM User u WHERE u.createdAt >= :startDate AND u.createdAt <= :endDate")
    long countNewUsersBetween(@Param("startDate") LocalDateTime startDate,
                              @Param("endDate") LocalDateTime endDate);

    @Query("SELECT FUNCTION('DATE_FORMAT', u.createdAt, '%Y-%m-%d'), COUNT(u) " +
           "FROM User u WHERE u.createdAt >= :startDate AND u.createdAt <= :endDate " +
           "GROUP BY FUNCTION('DATE_FORMAT', u.createdAt, '%Y-%m-%d') " +
           "ORDER BY FUNCTION('DATE_FORMAT', u.createdAt, '%Y-%m-%d') ASC")
    List<Object[]> countNewUsersByDay(@Param("startDate") LocalDateTime startDate,
                                      @Param("endDate") LocalDateTime endDate);

    @Query("SELECT FUNCTION('DATE_FORMAT', u.createdAt, '%Y-%m'), COUNT(u) " +
           "FROM User u WHERE u.createdAt >= :startDate AND u.createdAt <= :endDate " +
           "GROUP BY FUNCTION('DATE_FORMAT', u.createdAt, '%Y-%m') " +
           "ORDER BY FUNCTION('DATE_FORMAT', u.createdAt, '%Y-%m') ASC")
    List<Object[]> countNewUsersByMonth(@Param("startDate") LocalDateTime startDate,
                                        @Param("endDate") LocalDateTime endDate);

    Page<User> findAll(Pageable pageable);
}
