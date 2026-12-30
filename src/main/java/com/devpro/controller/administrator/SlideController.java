package com.devpro.controller.administrator;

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

import com.devpro.model.Slide;
import com.devpro.service.SlideService;
import com.devpro.service.UploadService;
import com.devpro.validation.OnCreate;
import com.devpro.validation.OnUpdate;

@Controller
@RequestMapping("/admin/slides")
public class SlideController {

    private final SlideService slideService;
    private final UploadService uploadService;

    public SlideController(SlideService slideService, UploadService uploadService) {
        this.slideService = slideService;
        this.uploadService = uploadService;
    }

    @GetMapping
    public String listSlides(
            Model model,
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "10") int size,
            @RequestParam(value = "keyword", required = false) String keyword) {

        int safePage = Math.max(1, page);
        int safeSize = Math.min(Math.max(size, 5), 100);
        Pageable pageable = PageRequest.of(safePage - 1, safeSize);

        Page<Slide> slidePage = slideService.searchSlides(keyword, pageable);
        model.addAttribute("slides", slidePage.getContent());
        model.addAttribute("currentPage", safePage);
        model.addAttribute("pageSize", safeSize);
        model.addAttribute("totalPages", slidePage.getTotalPages());
        model.addAttribute("totalItems", slidePage.getTotalElements());
        model.addAttribute("keyword", keyword);
        model.addAttribute("activeMenu", "slides");
        return "administrator/slide/show";
    }

    @GetMapping("/create")
    public String createForm(Model model) {
        model.addAttribute("newSlide", new Slide());
        model.addAttribute("activeMenu", "slides");
        return "administrator/slide/create";
    }

    @PostMapping("/create")
    public String createSlide(
            @ModelAttribute("newSlide") @Validated(OnCreate.class) Slide slide,
            BindingResult result,
            @RequestParam("truongFile") MultipartFile file,
            RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) return "administrator/slide/create";
        if (!file.isEmpty()) {
            String fileName = uploadService.handleSaveUploadFile(file, "slide");
            slide.setImageUrl(fileName);
        }
        slideService.save(slide);
        redirectAttributes.addFlashAttribute("successMessage", "Thêm slide thành công!");
        return "redirect:/admin/slides";
    }

    @GetMapping("/view/{id}")
    public String viewSlide(@PathVariable("id") int id, Model model) {
        Optional<Slide> slideOpt = slideService.findById(id);
        if (slideOpt.isEmpty()) return "redirect:/admin/slides";
        model.addAttribute("slide", slideOpt.get());
        model.addAttribute("activeMenu", "slides");
        return "administrator/slide/view";
    }

    @GetMapping("/update/{id}")
    public String updateForm(@PathVariable("id") int id, Model model) {
        Optional<Slide> slideOpt = slideService.findById(id);
        if (slideOpt.isEmpty()) return "redirect:/admin/slides";
        model.addAttribute("updateSlide", slideOpt.get());
        model.addAttribute("activeMenu", "slides");
        return "administrator/slide/update";
    }

    @PostMapping("/update")
    public String updateSlide(
            @ModelAttribute("updateSlide") @Validated(OnUpdate.class) Slide slide,
            BindingResult result,
            @RequestParam("truongFile") MultipartFile file,
            RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) return "administrator/slide/update";
        Optional<Slide> currentOpt = slideService.findById(slide.getId());
        if (currentOpt.isPresent()) {
            Slide current = currentOpt.get();
            current.setTitle(slide.getTitle());
            current.setSubtitle(slide.getSubtitle());
            current.setDescription(slide.getDescription());
            current.setButtonText(slide.getButtonText());
            current.setButtonLink(slide.getButtonLink());
            current.setOrderIndex(slide.getOrderIndex());
            current.setIsActive(slide.getIsActive());
            if (!file.isEmpty()) {
                String fileName = uploadService.handleSaveUploadFile(file, "slide");
                current.setImageUrl(fileName);
            }
            slideService.save(current);
            redirectAttributes.addFlashAttribute("successMessage", "Cập nhật slide thành công!");
        }
        return "redirect:/admin/slides";
    }

    @GetMapping("/delete/{id}")
    public String deleteSlide(@PathVariable("id") int id, RedirectAttributes redirectAttributes) {
        slideService.deleteById(id);
        redirectAttributes.addFlashAttribute("successMessage", "Đã xóa slide #" + id);
        return "redirect:/admin/slides";
    }
}
