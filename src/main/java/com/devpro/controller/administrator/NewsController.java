package com.devpro.controller.administrator;

import java.time.LocalDateTime;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.devpro.model.News;
import com.devpro.service.NewsService;
import com.devpro.service.UploadService;

import jakarta.validation.Valid;

@Controller
@RequestMapping("/admin/news")
public class NewsController {

    private final NewsService newsService;
    private final UploadService uploadService;

    public NewsController(NewsService newsService, UploadService uploadService) {
        this.newsService = newsService;
        this.uploadService = uploadService;
    }

    @GetMapping
    public String listNews(
            Model model,
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "10") int size,
            @RequestParam(value = "keyword", required = false) String keyword,
            @RequestParam(value = "status", required = false) Boolean status) {

        int safePage = Math.max(1, page);
        int safeSize = Math.min(Math.max(size, 5), 100);
        Pageable pageable = PageRequest.of(safePage - 1, safeSize);

        Page<News> newsPage = newsService.getAdminNews(keyword, status, pageable);
        model.addAttribute("newsList", newsPage.getContent());
        model.addAttribute("currentPage", safePage);
        model.addAttribute("pageSize", safeSize);
        model.addAttribute("totalPages", newsPage.getTotalPages());
        model.addAttribute("totalItems", newsPage.getTotalElements());
        model.addAttribute("keyword", keyword);
        model.addAttribute("status", status);
        model.addAttribute("activeMenu", "news");

        return "administrator/news/show";
    }

    @GetMapping("/create")
    public String createForm(Model model) {
        News news = new News();
        news.setPublishedAt(LocalDateTime.now().withSecond(0).withNano(0));
        news.setStatus(true);
        model.addAttribute("news", news);
        model.addAttribute("activeMenu", "news");
        return "administrator/news/form";
    }

    @GetMapping("/update/{id}")
    public String updateForm(@PathVariable("id") Integer id, Model model) {
        Optional<News> opt = newsService.findById(id);
        if (opt.isEmpty()) return "redirect:/admin/news";
        model.addAttribute("news", opt.get());
        model.addAttribute("activeMenu", "news");
        return "administrator/news/form";
    }

    @PostMapping("/save")
    public String saveNews(
            @ModelAttribute("news") @Valid News news,
            BindingResult result,
            @RequestParam(value = "thumbnailFile", required = false) MultipartFile file,
            Model model,
            RedirectAttributes redirectAttributes) {

        if (result.hasErrors()) {
            model.addAttribute("activeMenu", "news");
            return "administrator/news/form";
        }

        if (news.getId() != null) {
            Optional<News> existingOpt = newsService.findById(news.getId());
            if (existingOpt.isPresent()) {
                News existing = existingOpt.get();
                existing.setTitle(news.getTitle());
                existing.setSummary(news.getSummary());
                existing.setContent(news.getContent());
                existing.setAuthor(news.getAuthor());
                existing.setStatus(news.getStatus() != null ? news.getStatus() : true);
                existing.setPublishedAt(news.getPublishedAt() != null ? news.getPublishedAt() : existing.getPublishedAt());
                if (file != null && !file.isEmpty()) {
                    String fileName = uploadService.handleSaveUploadFile(file, "news");
                    existing.setThumbnail(fileName);
                }
                newsService.save(existing);
                redirectAttributes.addFlashAttribute("successMessage", "Cập nhật bài viết thành công!");
                return "redirect:/admin/news";
            }
        }

        if (file != null && !file.isEmpty()) {
            String fileName = uploadService.handleSaveUploadFile(file, "news");
            news.setThumbnail(fileName);
        }
        if (news.getPublishedAt() == null) {
            news.setPublishedAt(LocalDateTime.now());
        }
        if (news.getStatus() == null) {
            news.setStatus(true);
        }
        newsService.save(news);
        redirectAttributes.addFlashAttribute("successMessage", "Thêm bài viết mới thành công!");
        return "redirect:/admin/news";
    }

    @GetMapping("/toggle-status/{id}")
    public String toggleStatus(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        newsService.toggleStatus(id);
        redirectAttributes.addFlashAttribute("successMessage", "Đã cập nhật trạng thái bài viết!");
        return "redirect:/admin/news";
    }

    @GetMapping("/delete/{id}")
    public String deleteNews(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        newsService.deleteById(id);
        redirectAttributes.addFlashAttribute("successMessage", "Đã xóa bài viết #" + id);
        return "redirect:/admin/news";
    }
}
