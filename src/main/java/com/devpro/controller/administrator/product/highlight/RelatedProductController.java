package com.devpro.controller.administrator.product.highlight;

import java.util.Optional;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import com.devpro.model.ProductHighlight;
import com.devpro.service.ProductHighlightService;
import com.devpro.service.ProductService;

@Controller
@RequestMapping("/admin/products/highlights/related")
public class RelatedProductController {

    private final ProductHighlightService productHighlightService;
    private final ProductService productService;

    public RelatedProductController(ProductHighlightService productHighlightService, ProductService productService) {
        this.productHighlightService = productHighlightService;
        this.productService = productService;
    }

    // --- Hiển thị danh sách sản phẩm liên quan ---
    @GetMapping()
    public String showRelatedProducts(Model model) {
        model.addAttribute("relatedProducts", productHighlightService.getHighlightsByType(ProductHighlight.HighlightType.RELATED));
        return "administrator/product/high-lights/related-products/show";
    }

    // --- Hiển thị form tạo mới ---
    @GetMapping("/create")
    public String showCreateForm(Model model) {
        model.addAttribute("newRelatedProduct", new ProductHighlight());
        model.addAttribute("products", productService.productList());
        return "administrator/product/high-lights/related-products/create";
    }

    // --- Xử lý tạo mới ---
    @PostMapping("/create")
    public String createRelatedProduct(@ModelAttribute("newRelatedProduct") ProductHighlight newRelatedProduct) {
        newRelatedProduct.setHighlightType(ProductHighlight.HighlightType.RELATED);
        productHighlightService.saveHighlight(newRelatedProduct);
        return "redirect:/admin/products/highlights/related";
    }

    // --- Xem chi tiết sản phẩm liên quan ---
    @GetMapping("/views/{id}")
    public String viewRelatedProduct(Model model, @PathVariable("id") int id) {
        Optional<ProductHighlight> highlightOpt = productHighlightService.getById(id);
        if (highlightOpt.isEmpty()) {
            return "redirect:/admin/products/highlights/related";
        }
        model.addAttribute("relatedProduct", highlightOpt.get());
        return "administrator/product/high-lights/related-products/view";
    }

    // --- Hiển thị form cập nhật ---
    @GetMapping("/updates/{id}")
    public String updateForm(@PathVariable("id") int id, Model model) {
        Optional<ProductHighlight> opt = productHighlightService.getById(id);
        if (opt.isEmpty()) {
            return "redirect:/admin/products/highlights/related";
        }

        model.addAttribute("updateRelatedProduct", opt.get());
        model.addAttribute("products", productService.productList());
        return "administrator/product/high-lights/related-products/update";
    }

    // --- Xử lý cập nhật ---
    @PostMapping("/update")
    public String update(@ModelAttribute("updateRelatedProduct") ProductHighlight highlight,
                         BindingResult result,
                         Model model) {

        if (result.hasErrors()) {
            model.addAttribute("products", productService.productList());
            return "administrator/product/high-lights/related-products/update";
        }

        Optional<ProductHighlight> existingOpt = productHighlightService.getById(highlight.getId());
        if (existingOpt.isPresent()) {
            ProductHighlight existing = existingOpt.get();
            existing.setHighlightType(ProductHighlight.HighlightType.RELATED);
            if (highlight.getProduct() != null && highlight.getProduct().getId() != null) {
                existing.setProduct(highlight.getProduct());
            }
            existing.setDisplayOrder(highlight.getDisplayOrder());
            existing.setNote(highlight.getNote());

            productHighlightService.saveHighlight(existing);
        }

        return "redirect:/admin/products/highlights/related";
    }

    // --- Xóa sản phẩm liên quan ---
    @GetMapping("/deletes/{id}")
    public String delete(@PathVariable("id") int id) {
        productHighlightService.deleteHighlight(id);
        return "redirect:/admin/products/highlights/related";
    }
}
