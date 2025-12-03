package com.devpro.controller.administrator.product.highlight;

import java.util.Optional;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.devpro.model.ProductHighlight;
import com.devpro.service.ProductHighlightService;
import com.devpro.service.ProductService;

@Controller
@RequestMapping("/admin/products/highlights/featured")
public class FeaturedProductController {

    private final ProductHighlightService productHighlightService;
    private final ProductService productService;

    public FeaturedProductController(ProductHighlightService productHighlightService, ProductService productService) {
        this.productHighlightService = productHighlightService;
        this.productService = productService;
    }

    // --- Hiển thị danh sách sản phẩm nổi bật ---
    @GetMapping()
    public String showFeaturedProducts(Model model) {
        model.addAttribute("featuredProducts", productHighlightService.getFeaturedProducts());
        return "administrator/product/high-lights/featured-products/show";
    }

    // --- Hiển thị form tạo mới ---
    @GetMapping("/create")
    public String showCreateForm(Model model) {
        model.addAttribute("newFeaturedProduct", new ProductHighlight());
        model.addAttribute("products", productService.productList());
        return "administrator/product/high-lights/featured-products/create";
    }

    // --- Xử lý tạo mới ---
    @PostMapping("/create")
    public String createFeaturedProduct(@ModelAttribute("newFeaturedProduct") ProductHighlight newFeaturedProduct) {
        newFeaturedProduct.setHighlightType(ProductHighlight.HighlightType.FEATURED);
        productHighlightService.saveHighlight(newFeaturedProduct);
        return "redirect:/admin/products/highlights/featured";
    }

    // --- Xem chi tiết sản phẩm nổi bật ---
    @GetMapping("/views/{id}")
    public String viewFeaturedProduct(Model model, @PathVariable("id") int id) {
        Optional<ProductHighlight> highlightOpt = productHighlightService.getById(id);
        if (highlightOpt.isEmpty()) {
            return "redirect:/admin/products/highlights/featured";
        }
        model.addAttribute("featuredProduct", highlightOpt.get());
        return "administrator/product/high-lights/featured-products/view";
    }

    // --- Hiển thị form cập nhật ---
    @GetMapping("/updates/{id}")
    public String updateForm(@PathVariable("id") int id, Model model) {
        Optional<ProductHighlight> opt = productHighlightService.getById(id);
        if (opt.isEmpty()) {
            return "redirect:/admin/products/highlights/featured";
        }

        model.addAttribute("updateFeaturedProduct", opt.get());
        model.addAttribute("products", productService.productList());
        return "administrator/product/high-lights/featured-products/update";
    }

    // --- Xử lý cập nhật ---
    @PostMapping("/update")
    public String update(@ModelAttribute("updateFeaturedProduct") ProductHighlight highlight,
                         BindingResult result,
                         Model model) {

        if (result.hasErrors()) {
            model.addAttribute("products", productService.productList());
            return "administrator/product/high-lights/featured-products/update";
        }

        Optional<ProductHighlight> existingOpt = productHighlightService.getById(highlight.getId());
        if (existingOpt.isPresent()) {
            ProductHighlight existing = existingOpt.get();
            existing.setHighlightType(ProductHighlight.HighlightType.FEATURED);
            if (highlight.getProduct() != null && highlight.getProduct().getId() != null) {
                existing.setProduct(highlight.getProduct());
            }
            existing.setDisplayOrder(highlight.getDisplayOrder());
            existing.setNote(highlight.getNote());

            productHighlightService.saveHighlight(existing);
        }

        return "redirect:/admin/products/highlights/featured";
    }

    // --- Xóa sản phẩm nổi bật ---
    @GetMapping("/deletes/{id}")
    public String delete(@PathVariable("id") int id) {
        productHighlightService.deleteHighlight(id);
        return "redirect:/admin/products/highlights/featured";
    }
}
