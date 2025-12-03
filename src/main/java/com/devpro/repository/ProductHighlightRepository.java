package com.devpro.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.devpro.model.ProductHighlight;
import com.devpro.model.ProductHighlight.HighlightType;

@Repository
public interface ProductHighlightRepository extends JpaRepository<ProductHighlight, Integer> {
    List<ProductHighlight> findByHighlightTypeOrderByDisplayOrderAsc(HighlightType type);
}
