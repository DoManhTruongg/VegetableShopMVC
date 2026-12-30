package com.devpro.controller.customer;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.devpro.model.News;
import com.devpro.service.NewsService;

@Controller
@RequestMapping("/news")
public class CustomerNewsController {

    private final NewsService newsService;

    public CustomerNewsController(NewsService newsService) {
        this.newsService = newsService;
    }

    @GetMapping
    public String listNews(
            Model model,
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "9") int size,
            @RequestParam(value = "keyword", required = false) String keyword) {

        int safePage = Math.max(1, page);
        int safeSize = Math.min(Math.max(size, 3), 24);
        Pageable pageable = PageRequest.of(safePage - 1, safeSize);

        Page<News> newsPage = newsService.getPublishedNews(keyword, pageable);
        model.addAttribute("newsList", newsPage.getContent());
        model.addAttribute("currentPage", safePage);
        model.addAttribute("pageSize", safeSize);
        model.addAttribute("totalPages", newsPage.getTotalPages());
        model.addAttribute("totalItems", newsPage.getTotalElements());
        model.addAttribute("keyword", keyword != null ? keyword.trim() : "");

        return "customer/news/list";
    }

    @GetMapping("/{id}")
    public String detailNews(@PathVariable("id") Integer id, Model model) {
        Optional<News> opt = newsService.findById(id);
        if (opt.isEmpty() || !Boolean.TRUE.equals(opt.get().getStatus())) {
            return "redirect:/news";
        }
        News news = opt.get();
        newsService.incrementViewCount(id);
        news.setViewCount((news.getViewCount() == null ? 0 : news.getViewCount()) + 1);

        List<News> relatedNews = newsService.getRelatedNews(id, 4);
        model.addAttribute("news", news);
        model.addAttribute("relatedNews", relatedNews);

        return "customer/news/detail";
    }
}
