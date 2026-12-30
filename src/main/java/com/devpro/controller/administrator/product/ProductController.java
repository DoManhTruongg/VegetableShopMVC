package com.devpro.controller.administrator.product;

import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.devpro.dto.ProductAdminDTO;
import com.devpro.model.Category;
import com.devpro.model.Product;
import com.devpro.service.CategoryService;
import com.devpro.service.ProductAdminService;
import com.devpro.service.ProductService;
import com.devpro.service.UploadService;
import com.devpro.validation.OnUpdate;

@Controller
@RequestMapping("/admin/products")
public class ProductController {

    private final ProductService ps;
    private final ProductAdminService productAdminService;
    private final CategoryService categoryService;
    private final UploadService uploadService;

    public ProductController(ProductService ps,
                             ProductAdminService productAdminService,
                             CategoryService categoryService,
                             UploadService uploadService) {
        this.ps = ps;
        this.productAdminService = productAdminService;
        this.categoryService = categoryService;
        this.uploadService = uploadService;
    }

    @GetMapping
    public String getAllProducts(
            Model model,
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "10") int size,
            @RequestParam(value = "keyword", required = false) String keyword,
            @RequestParam(value = "categoryId", required = false) Integer categoryId,
            @RequestParam(value = "status", required = false) Boolean status,
            @RequestParam(value = "stockFilter", required = false) String stockFilter,
            @RequestParam(value = "soldFilter", required = false) String soldFilter,
            @RequestParam(value = "sort", defaultValue = "id_desc") String sort) {

        int safePage = Math.max(1, page);
        int safeSize = Math.min(Math.max(size, 5), 100);
        Pageable pageable = PageRequest.of(safePage - 1, safeSize);

        Page<ProductAdminDTO> productPage = productAdminService.findAdminProducts(
                keyword, categoryId, status, stockFilter, soldFilter, sort, pageable);

        model.addAttribute("products", productPage.getContent());
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("currentPage", safePage);
        model.addAttribute("pageSize", safeSize);
        model.addAttribute("totalPages", productPage.getTotalPages());
        model.addAttribute("totalItems", productPage.getTotalElements());

        model.addAttribute("keyword", keyword);
        model.addAttribute("categoryId", categoryId);
        model.addAttribute("status", status);
        model.addAttribute("stockFilter", stockFilter);
        model.addAttribute("soldFilter", soldFilter);
        model.addAttribute("sort", sort);
        model.addAttribute("activeMenu", "products");

        return "administrator/product/all-product/show";
    }

    @GetMapping("/creates")
    public String createForm(Model model) {
        model.addAttribute("newProduct", new Product());
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("activeMenu", "products");
        return "administrator/product/all-product/create";
    }

    @PostMapping("/create")
    public String create(@ModelAttribute("newProduct") Product product,
                         BindingResult bindingResult,
                         @RequestParam(value = "categoryId", required = false) Integer categoryId,
                         @RequestParam("truongFile") MultipartFile file,
                         Model model,
                         RedirectAttributes redirectAttributes) {

        if (file.isEmpty()) {
            bindingResult.rejectValue("avatar", "avatar.empty", "Ảnh sản phẩm không được bỏ trống.");
        } else {
            String fileName = uploadService.handleSaveUploadFile(file, "product");
            product.setAvatar(fileName);
        }

        if (bindingResult.hasErrors()) {
            model.addAttribute("categories", categoryService.findAll());
            model.addAttribute("activeMenu", "products");
            return "administrator/product/all-product/create";
        }

        if (categoryId != null) {
            Category cat = categoryService.findById(categoryId);
            product.setCategory(cat);
        }

        ps.save(product);
        redirectAttributes.addFlashAttribute("successMessage", "Thêm sản phẩm \"" + product.getName() + "\" thành công!");
        return "redirect:/admin/products";
    }

    @GetMapping("/views/{id}")
    public String viewProduct(Model model, @PathVariable("id") int id) {
        Optional<Product> productOpt = ps.getById(id);
        if (productOpt.isEmpty()) {
            return "redirect:/admin/products";
        }
        model.addAttribute("product", productOpt.get());
        model.addAttribute("activeMenu", "products");
        return "administrator/product/all-product/view";
    }

    @GetMapping("/updates/{id}")
    public String updateForm(@PathVariable("id") int id, Model model) {
        Optional<Product> opt = ps.getById(id);
        if (opt.isEmpty()) return "redirect:/admin/products";
        model.addAttribute("updateProduct", opt.get());
        model.addAttribute("categories", categoryService.findAll());
        model.addAttribute("activeMenu", "products");
        return "administrator/product/all-product/update";
    }

    @PostMapping("/update")
    public String update(@ModelAttribute("updateProduct") @Validated(OnUpdate.class) Product product,
                         BindingResult result,
                         @RequestParam(value = "categoryId", required = false) Integer categoryId,
                         @RequestParam("truongFile") MultipartFile file,
                         Model model,
                         RedirectAttributes redirectAttributes) {

        if (result.hasErrors()) {
            model.addAttribute("categories", categoryService.findAll());
            model.addAttribute("activeMenu", "products");
            return "administrator/product/all-product/update";
        }

        Optional<Product> currentOpt = ps.getById(product.getId());
        if (currentOpt.isPresent()) {
            Product current = currentOpt.get();
            current.setName(product.getName());
            current.setPrice(product.getPrice());
            current.setCostPrice(product.getCostPrice());
            current.setStatus(product.getStatus());
            current.setQuantity(product.getQuantity());
            current.setShortDesc(product.getShortDesc());
            current.setDetailDesc(product.getDetailDesc());
            if (categoryId != null) {
                current.setCategory(categoryService.findById(categoryId));
            }
            if (!file.isEmpty()) {
                String fileName = uploadService.handleSaveUploadFile(file, "product");
                current.setAvatar(fileName);
            }
            ps.save(current);
            redirectAttributes.addFlashAttribute("successMessage", "Cập nhật sản phẩm thành công!");
        }
        return "redirect:/admin/products";
    }

    @GetMapping("/deletes/{id}")
    public String delete(@PathVariable("id") int id, RedirectAttributes redirectAttributes) {
        ps.deleteProduct(id);
        redirectAttributes.addFlashAttribute("successMessage", "Đã xóa sản phẩm #" + id);
        return "redirect:/admin/products";
    }
}
