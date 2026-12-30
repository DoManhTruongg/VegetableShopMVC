package com.devpro.repository;

import java.util.List;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.devpro.model.News;

@Repository
public interface NewsRepository extends JpaRepository<News, Integer> {

    @Query("SELECT n FROM News n WHERE n.status = true " +
           "AND (:keyword IS NULL OR :keyword = '' OR LOWER(n.title) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(COALESCE(n.summary, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))) " +
           "ORDER BY COALESCE(n.publishedAt, n.createdAt) DESC, n.id DESC")
    Page<News> findPublishedNews(@Param("keyword") String keyword, Pageable pageable);

    @Query("SELECT n FROM News n WHERE n.status = true AND n.id <> :excludeId " +
           "ORDER BY COALESCE(n.publishedAt, n.createdAt) DESC, n.id DESC")
    List<News> findRelatedNews(@Param("excludeId") Integer excludeId, Pageable pageable);

    @Query("SELECT n FROM News n WHERE " +
           "(:keyword IS NULL OR :keyword = '' OR LOWER(n.title) LIKE LOWER(CONCAT('%', :keyword, '%')) " +
           "OR LOWER(COALESCE(n.author, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))) " +
           "AND (:status IS NULL OR n.status = :status) " +
           "ORDER BY COALESCE(n.publishedAt, n.createdAt) DESC, n.id DESC")
    Page<News> findAdminNews(@Param("keyword") String keyword,
                             @Param("status") Boolean status,
                             Pageable pageable);

    @Modifying
    @Query("UPDATE News n SET n.viewCount = n.viewCount + 1 WHERE n.id = :id")
    void incrementViewCount(@Param("id") Integer id);
}
