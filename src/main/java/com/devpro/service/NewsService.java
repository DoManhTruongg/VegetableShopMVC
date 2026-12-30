package com.devpro.service;

import java.text.Normalizer;
import java.util.List;
import java.util.Locale;
import java.util.Optional;
import java.util.regex.Pattern;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.devpro.model.News;
import com.devpro.repository.NewsRepository;

@Service
public class NewsService {

    private final NewsRepository newsRepository;

    public NewsService(NewsRepository newsRepository) {
        this.newsRepository = newsRepository;
    }

    public Page<News> getPublishedNews(String keyword, Pageable pageable) {
        String cleanKeyword = (keyword == null || keyword.trim().isEmpty()) ? null : keyword.trim();
        return newsRepository.findPublishedNews(cleanKeyword, pageable);
    }

    public Page<News> getAdminNews(String keyword, Boolean status, Pageable pageable) {
        String cleanKeyword = (keyword == null || keyword.trim().isEmpty()) ? null : keyword.trim();
        return newsRepository.findAdminNews(cleanKeyword, status, pageable);
    }

    public Optional<News> findById(Integer id) {
        return newsRepository.findById(id);
    }

    public List<News> getRelatedNews(Integer excludeId, int limit) {
        return newsRepository.findRelatedNews(excludeId, PageRequest.of(0, limit));
    }

    @Transactional
    public News save(News news) {
        if (news.getSlug() == null || news.getSlug().isBlank()) {
            news.setSlug(toSlug(news.getTitle()));
        }
        return newsRepository.save(news);
    }

    @Transactional
    public void deleteById(Integer id) {
        newsRepository.deleteById(id);
    }

    @Transactional
    public void toggleStatus(Integer id) {
        newsRepository.findById(id).ifPresent(n -> {
            n.setStatus(!Boolean.TRUE.equals(n.getStatus()));
            newsRepository.save(n);
        });
    }

    @Transactional
    public void incrementViewCount(Integer id) {
        newsRepository.incrementViewCount(id);
    }

    public long count() {
        return newsRepository.count();
    }

    private String toSlug(String input) {
        if (input == null) return "";
        String nowhitespace = Pattern.compile("\\s").matcher(input.trim()).replaceAll("-");
        String normalized = Normalizer.normalize(nowhitespace, Normalizer.Form.NFD);
        String slug = Pattern.compile("[^\\w-]").matcher(normalized).replaceAll("");
        return slug.toLowerCase(Locale.ROOT);
    }
}
