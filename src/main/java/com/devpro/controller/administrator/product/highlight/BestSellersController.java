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
import com.devpro.service.UploadService;

@Controller
@RequestMapping("/admin/products/highlights/best-sellers")
public class BestSellersController {

    private final ProductHighlightService productHighlightService;
   
    private final ProductService productService; 
    

    
    public BestSellersController(ProductHighlightService productHighlightService, ProductService productService) {
		this.productHighlightService = productHighlightService;
		this.productService = productService;
	}

	@GetMapping()
    public String showBestSellers(Model model) {
        model.addAttribute("bestSellers", productHighlightService.getBestSellers());
        return "administrator/product/high-lights/best-sellers/show";
    }
    
    @GetMapping("/create")
    public String showCreateForm(Model model) {
        model.addAttribute("newBestSellerProduct", new ProductHighlight());
        model.addAttribute("products", productService.productList());

        return "administrator/product/high-lights/best-sellers/create";
    }

    @PostMapping("/create")
    public String createFeaturedProduct(@ModelAttribute("newBestSellerProduct") ProductHighlight newBestSellerProduct) {
        newBestSellerProduct.setHighlightType(ProductHighlight.HighlightType.BEST_SELLER);
        productHighlightService.saveHighlight(newBestSellerProduct);
        return "redirect:/admin/products/highlights/best-sellers";
    }
    
    @GetMapping("/views/{id}")
    public String viewBestSeller(Model model, @PathVariable("id") int id) {
        Optional<ProductHighlight> highlightOpt = productHighlightService.getById(id);
        if (highlightOpt.isEmpty()) {
            return "redirect:/admin/products/highlights/best-sellers";
        }
        model.addAttribute("bestSeller", highlightOpt.get());
        return "administrator/product/high-lights/best-sellers/view";
    }
    
    
    @GetMapping("/updates/{id}")
    public String updateForm(@PathVariable("id") int id, Model model) {
        Optional<ProductHighlight> opt = productHighlightService.getById(id);
        if (opt.isEmpty()) {
            return "redirect:/admin/products/highlights/best-sellers";
        }

        model.addAttribute("updateBestSellerProduct", opt.get());
        model.addAttribute("products", productService.productList()); // để show trong <form:select>
        return "administrator/product/high-lights/best-sellers/update";
    }

    @PostMapping("/update")
    public String update(@ModelAttribute("updateBestSellerProduct") ProductHighlight highlight,
                         BindingResult result,
                         Model model) {

        if (result.hasErrors()) {
            model.addAttribute("products", productService.productList());
            return "administrator/product/high-lights/best-sellers/update";
        }

        Optional<ProductHighlight> existingOpt = productHighlightService.getById(highlight.getId());
        if (existingOpt.isPresent()) {
            ProductHighlight existing = existingOpt.get();
            existing.setHighlightType(ProductHighlight.HighlightType.BEST_SELLER);
            if (highlight.getProduct() != null && highlight.getProduct().getId() != null) {
                existing.setProduct(highlight.getProduct());
            }
            existing.setDisplayOrder(highlight.getDisplayOrder());
            existing.setNote(highlight.getNote());

            productHighlightService.saveHighlight(existing);
        }

        return "redirect:/admin/products/highlights/best-sellers";
    }

    @GetMapping("/deletes/{id}")
	public String delete(@PathVariable("id") int id) {
		productHighlightService.deleteHighlight(id);
		return "redirect:/admin/products/highlights/best-sellers";
	}
}
