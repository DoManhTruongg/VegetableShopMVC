package com.devpro.service;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.devpro.model.Category;
import com.devpro.repository.CategoryRepository;

@Service
public class CategoryService {

    @Autowired
    private CategoryRepository categoryRepository;

    public List<Category> findAll() {
        return categoryRepository.findAll();
    }

    public Page<Category> searchCategories(String keyword, Pageable pageable) {
        String cleanKeyword = (keyword == null || keyword.trim().isEmpty()) ? null : keyword.trim();
        return categoryRepository.searchCategories(cleanKeyword, pageable);
    }

    public Category findById(Integer id) {
        return categoryRepository.findById(id).orElse(null);
    }

    @Transactional
    public Category save(Category category) {
        if (category.getCreatedAt() == null) {
            category.setCreatedAt(new java.util.Date());
        }
        return categoryRepository.save(category);
    }

    @Transactional
    public void deleteById(Integer id) {
        categoryRepository.deleteById(id);
    }
}
