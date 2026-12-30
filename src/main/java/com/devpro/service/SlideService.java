package com.devpro.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

import com.devpro.model.Slide;
import com.devpro.repository.SlideRepository;

@Service
public class SlideService {
	private final SlideRepository repo;

    public SlideService(SlideRepository repo) {
        this.repo = repo;
    }

    public List<Slide> findAll() {
        return repo.findAll();
    }

    public org.springframework.data.domain.Page<Slide> searchSlides(String keyword, org.springframework.data.domain.Pageable pageable) {
        String cleanKeyword = (keyword == null || keyword.trim().isEmpty()) ? null : keyword.trim();
        return repo.searchSlides(cleanKeyword, pageable);
    }

    public Optional<Slide> findById(int id) {
        return repo.findById(id);
    }

    public Slide save(Slide slide) {
        return repo.save(slide);
    }

    public void deleteById(int id) {
        repo.deleteById(id);
    }}
