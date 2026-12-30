package com.devpro.controller.customer;

import java.util.Comparator;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.devpro.model.Product;
import com.devpro.model.ProductHighlight;
import com.devpro.model.Slide;

import com.devpro.service.NewsService;
import com.devpro.service.ProductHighlightService;
import com.devpro.service.ProductService;
import com.devpro.service.SlideService;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/home")
public class CustomerHomeController {
	@Autowired
	private ProductService productService;
	@Autowired
	private SlideService slideService;
	@Autowired
	private ProductHighlightService productHighlightService;
	@Autowired
	private NewsService newsService;

	@GetMapping()
	public String home(Model model) {
		List<Slide> slides = slideService.findAll().stream().filter(Slide::getIsActive)
				.sorted(Comparator.comparing(Slide::getOrderIndex)).toList();
		model.addAttribute("slides", slides);

		// Featured Products
		List<ProductHighlight> featuredHighlights = productHighlightService
				.getHighlightsByType(ProductHighlight.HighlightType.FEATURED);
		List<Product> featuredProducts = featuredHighlights.stream().map(ProductHighlight::getProduct).toList();
		model.addAttribute("featuredProducts", featuredProducts);

		// Hot Deal
		List<Product> hotDeals = productHighlightService.getHighlightsByType(ProductHighlight.HighlightType.HOT_DEAL)
				.stream().map(ProductHighlight::getProduct).toList();
		model.addAttribute("hotDeals", hotDeals);

		// Top Rated
		List<Product> topRated = productHighlightService.getHighlightsByType(ProductHighlight.HighlightType.TOP_RATED)
				.stream().map(ProductHighlight::getProduct).toList();
		model.addAttribute("topRated", topRated);

		// Best Seller
		List<Product> bestSeller = productHighlightService
				.getHighlightsByType(ProductHighlight.HighlightType.BEST_SELLER).stream()
				.map(ProductHighlight::getProduct).toList();
		model.addAttribute("bestSeller", bestSeller);

		// Top Category
		List<Product> topCategoryProducts = productHighlightService
				.getHighlightsByType(ProductHighlight.HighlightType.TOP_CATEGORY).stream()
				.map(ProductHighlight::getProduct).toList();
		model.addAttribute("topCategoryProducts", topCategoryProducts);

		// Latest Published News (3 items)
		model.addAttribute("latestNews", newsService.getPublishedNews(null, PageRequest.of(0, 3)).getContent());

		return "customer/home";
	}

	@GetMapping("/contact")
	public String contact() {
		return "customer/contact/show-contact";
	}

	@GetMapping("/404")
	public String Error404() {
		return "customer/auth/404";
	}

}
