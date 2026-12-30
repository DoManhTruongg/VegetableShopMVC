package com.devpro.controller.administrator;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.devpro.model.Category;
import com.devpro.service.CategoryService;

@Controller
@RequestMapping("/admin/categories")
public class CategoryController {

    private final CategoryService categoryService;

    public CategoryController(CategoryService categoryService) {
        this.categoryService = categoryService;
    }

    @GetMapping
    public String listCategories(
            Model model,
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "10") int size,
            @RequestParam(value = "keyword", required = false) String keyword) {

        int safePage = Math.max(1, page);
        int safeSize = Math.min(Math.max(size, 5), 100);
        Pageable pageable = PageRequest.of(safePage - 1, safeSize);

        Page<Category> categoryPage = categoryService.searchCategories(keyword, pageable);
        model.addAttribute("categories", categoryPage.getContent());
        model.addAttribute("currentPage", safePage);
        model.addAttribute("pageSize", safeSize);
        model.addAttribute("totalPages", categoryPage.getTotalPages());
        model.addAttribute("totalItems", categoryPage.getTotalElements());
        model.addAttribute("keyword", keyword);
        model.addAttribute("activeMenu", "categories");

        return "administrator/category/show";
    }

    @GetMapping("/create")
    public String createForm(Model model) {
        model.addAttribute("category", new Category());
        model.addAttribute("allCategories", categoryService.findAll());
        model.addAttribute("activeMenu", "categories");
        return "administrator/category/form";
    }

    @PostMapping("/save")
    public String saveCategory(@ModelAttribute("category") Category category,
                               @RequestParam(value = "parentId", required = false) Integer parentId,
                               RedirectAttributes redirectAttributes) {
        if (category.getName() == null || category.getName().trim().isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMessage", "Tên danh mục không được để trống.");
            return category.getId() == null ? "redirect:/admin/categories/create" : "redirect:/admin/categories/update/" + category.getId();
        }
        category.setName(category.getName().trim());
        if (parentId != null && (category.getId() == null || !parentId.equals(category.getId()))) {
            category.setParent(categoryService.findById(parentId));
        } else {
            category.setParent(null);
        }
        categoryService.save(category);
        redirectAttributes.addFlashAttribute("successMessage", "Lưu danh mục thành công!");
        return "redirect:/admin/categories";
    }

    @GetMapping("/update/{id}")
    public String updateForm(@PathVariable("id") Integer id, Model model) {
        Category cat = categoryService.findById(id);
        if (cat == null) return "redirect:/admin/categories";
        model.addAttribute("category", cat);
        model.addAttribute("allCategories", categoryService.findAll());
        model.addAttribute("activeMenu", "categories");
        return "administrator/category/form";
    }

    @GetMapping("/delete/{id}")
    public String deleteCategory(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        try {
            categoryService.deleteById(id);
            redirectAttributes.addFlashAttribute("successMessage", "Đã xóa danh mục thành công!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", "Không thể xóa danh mục đang có sản phẩm hoặc danh mục con.");
        }
        return "redirect:/admin/categories";
    }
}
