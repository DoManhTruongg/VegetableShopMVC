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
@RequestMapping("/admin/products/highlights/hot-deals")
public class HotDealsController {

    private final ProductHighlightService productHighlightService;
    private final ProductService productService;

    public HotDealsController(ProductHighlightService productHighlightService, ProductService productService) {
        this.productHighlightService = productHighlightService;
        this.productService = productService;
    }

    // ======= SHOW ALL =======
    @GetMapping()
    public String showHotDeals(Model model) {
        model.addAttribute("hotDeals", productHighlightService.getHotDeals());
        return "administrator/product/high-lights/hot-deals/show";
    }

    // ======= CREATE =======
    @GetMapping("/create")
    public String showCreateForm(Model model) {
        model.addAttribute("newHotDealProduct", new ProductHighlight());
        model.addAttribute("products", productService.productList());
        return "administrator/product/high-lights/hot-deals/create";
    }

    @PostMapping("/create")
    public String createHotDealProduct(@ModelAttribute("newHotDealProduct") ProductHighlight newHotDealProduct) {
        newHotDealProduct.setHighlightType(ProductHighlight.HighlightType.HOT_DEAL);
        productHighlightService.saveHighlight(newHotDealProduct);
        return "redirect:/admin/products/highlights/hot-deals";
    }

    // ======= VIEW =======
    @GetMapping("/views/{id}")
    public String viewHotDeal(Model model, @PathVariable("id") int id) {
        Optional<ProductHighlight> highlightOpt = productHighlightService.getById(id);
        if (highlightOpt.isEmpty()) {
            return "redirect:/admin/products/highlights/hot-deals";
        }
        model.addAttribute("hotDeal", highlightOpt.get());
        return "administrator/product/high-lights/hot-deals/view";
    }

    // ======= UPDATE =======
    @GetMapping("/updates/{id}")
    public String updateForm(@PathVariable("id") int id, Model model) {
        Optional<ProductHighlight> opt = productHighlightService.getById(id);
        if (opt.isEmpty()) {
            return "redirect:/admin/products/highlights/hot-deals";
        }

        model.addAttribute("updateHotDealProduct", opt.get());
        model.addAttribute("products", productService.productList());
        return "administrator/product/high-lights/hot-deals/update";
    }

    @PostMapping("/update")
    public String update(@ModelAttribute("updateHotDealProduct") ProductHighlight highlight,
                         BindingResult result,
                         Model model) {

        if (result.hasErrors()) {
            model.addAttribute("products", productService.productList());
            return "administrator/product/high-lights/hot-deals/update";
        }

        Optional<ProductHighlight> existingOpt = productHighlightService.getById(highlight.getId());
        if (existingOpt.isPresent()) {
            ProductHighlight existing = existingOpt.get();
            existing.setHighlightType(ProductHighlight.HighlightType.HOT_DEAL);
            if (highlight.getProduct() != null && highlight.getProduct().getId() != null) {
                existing.setProduct(highlight.getProduct());
            }
            existing.setDisplayOrder(highlight.getDisplayOrder());
            existing.setNote(highlight.getNote());

            productHighlightService.saveHighlight(existing);
        }

        return "redirect:/admin/products/highlights/hot-deals";
    }

    // ======= DELETE =======
    @GetMapping("/deletes/{id}")
    public String delete(@PathVariable("id") int id) {
        productHighlightService.deleteHighlight(id);
        return "redirect:/admin/products/highlights/hot-deals";
    }
}
