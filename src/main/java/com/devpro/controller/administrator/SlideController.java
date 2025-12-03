package com.devpro.controller.administrator;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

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

    /** Danh sách slide **/
    @GetMapping
    public String listSlides(Model model) {
        model.addAttribute("slides", slideService.findAll());
        return "administrator/slide/show";
    }

    /** Form thêm mới **/
    @GetMapping("/create")
    public String createForm(Model model) {
        model.addAttribute("newSlide", new Slide());
        return "administrator/slide/create";
    }

    /** Lưu slide mới **/
    @PostMapping("/create")
    public String createSlide(
            @ModelAttribute("newSlide") @Validated(OnCreate.class) Slide slide,
            BindingResult result,
            @RequestParam("truongFile") MultipartFile file) {

        if (result.hasErrors()) return "administrator/slide/create";

        if (!file.isEmpty()) {
            String fileName = uploadService.handleSaveUploadFile(file, "slide");
            slide.setImageUrl(fileName);
        }

        slideService.save(slide);
        return "redirect:/admin/slides";
    }

    /** Xem chi tiết **/
    @GetMapping("/view/{id}")
    public String viewSlide(@PathVariable("id") int id, Model model) {
        Optional<Slide> slideOpt = slideService.findById(id);
        if (slideOpt.isEmpty()) return "redirect:/admin/slides";
        model.addAttribute("slide", slideOpt.get());
        return "administrator/slide/view";
    }

    /** Form cập nhật **/
    @GetMapping("/update/{id}")
    public String updateForm(@PathVariable("id") int id, Model model) {
        Optional<Slide> slideOpt = slideService.findById(id);
        if (slideOpt.isEmpty()) return "redirect:/admin/slides";
        model.addAttribute("updateSlide", slideOpt.get());
        return "administrator/slide/update";
    }

    /** Xử lý cập nhật **/
    @PostMapping("/update")
    public String updateSlide(
            @ModelAttribute("updateSlide") @Validated(OnUpdate.class) Slide slide,
            BindingResult result,
            @RequestParam("truongFile") MultipartFile file) {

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
        }

        return "redirect:/admin/slides";
    }

    /** Xóa **/
    @GetMapping("/delete/{id}")
    public String deleteSlide(@PathVariable("id") int id) {
        slideService.deleteById(id);
        return "redirect:/admin/slides";
    }
}
