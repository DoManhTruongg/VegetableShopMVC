package com.devpro.repository;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.devpro.model.Slide;

@Repository
public interface SlideRepository extends JpaRepository<Slide, Integer> {
    List<Slide> findByIsActiveTrueOrderByOrderIndexAsc();

    @Query("SELECT s FROM Slide s WHERE (:keyword IS NULL OR :keyword = '' OR LOWER(COALESCE(s.title, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))) ORDER BY s.orderIndex ASC, s.id DESC")
    Page<Slide> searchSlides(@Param("keyword") String keyword, Pageable pageable);
}
