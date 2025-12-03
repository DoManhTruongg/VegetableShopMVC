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
@RequestMapping("/admin/products/highlights/top-rated")
public class TopRatedController {

    private final ProductHighlightService productHighlightService;
    private final ProductService productService;

    public TopRatedController(ProductHighlightService productHighlightService, ProductService productService) {
        this.productHighlightService = productHighlightService;
        this.productService = productService;
    }

    // ===== SHOW ALL =====
    @GetMapping()
    public String showTopRated(Model model) {
        model.addAttribute("topRated", productHighlightService.getTopRated());
        return "administrator/product/high-lights/top-rated/show";
    }

    // ===== CREATE =====
    @GetMapping("/create")
    public String showCreateForm(Model model) {
        model.addAttribute("newTopRatedProduct", new ProductHighlight());
        model.addAttribute("products", productService.productList());
        return "administrator/product/high-lights/top-rated/create";
    }

    @PostMapping("/create")
    public String createTopRatedProduct(@ModelAttribute("newTopRatedProduct") ProductHighlight newTopRatedProduct) {
        newTopRatedProduct.setHighlightType(ProductHighlight.HighlightType.TOP_RATED);
        productHighlightService.saveHighlight(newTopRatedProduct);
        return "redirect:/admin/products/highlights/top-rated";
    }

    // ===== VIEW =====
    @GetMapping("/views/{id}")
    public String viewTopRated(Model model, @PathVariable("id") int id) {
        Optional<ProductHighlight> highlightOpt = productHighlightService.getById(id);
        if (highlightOpt.isEmpty()) {
            return "redirect:/admin/products/highlights/top-rated";
        }
        model.addAttribute("topRated", highlightOpt.get());
        return "administrator/product/high-lights/top-rated/view";
    }

    // ===== UPDATE =====
    @GetMapping("/updates/{id}")
    public String updateForm(@PathVariable("id") int id, Model model) {
        Optional<ProductHighlight> opt = productHighlightService.getById(id);
        if (opt.isEmpty()) {
            return "redirect:/admin/products/highlights/top-rated";
        }

        model.addAttribute("updateTopRatedProduct", opt.get());
        model.addAttribute("products", productService.productList());
        return "administrator/product/high-lights/top-rated/update";
    }

    @PostMapping("/update")
    public String update(@ModelAttribute("updateTopRatedProduct") ProductHighlight highlight,
                         BindingResult result,
                         Model model) {

        if (result.hasErrors()) {
            model.addAttribute("products", productService.productList());
            return "administrator/product/high-lights/top-rated/update";
        }

        Optional<ProductHighlight> existingOpt = productHighlightService.getById(highlight.getId());
        if (existingOpt.isPresent()) {
            ProductHighlight existing = existingOpt.get();
            existing.setHighlightType(ProductHighlight.HighlightType.TOP_RATED);
            if (highlight.getProduct() != null && highlight.getProduct().getId() != null) {
                existing.setProduct(highlight.getProduct());
            }
            existing.setDisplayOrder(highlight.getDisplayOrder());
            existing.setNote(highlight.getNote());

            productHighlightService.saveHighlight(existing);
        }

        return "redirect:/admin/products/highlights/top-rated";
    }

    // ===== DELETE =====
    @GetMapping("/deletes/{id}")
    public String delete(@PathVariable("id") int id) {
        productHighlightService.deleteHighlight(id);
        return "redirect:/admin/products/highlights/top-rated";
    }
}
