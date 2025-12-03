package com.devpro.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.devpro.model.Slide;

@Repository
public interface SlideRepository extends JpaRepository<Slide, Integer>{
	List<Slide> findByIsActiveTrueOrderByOrderIndexAsc();
}
