package com.devpro.controller.administrator;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.devpro.service.UserService;

@Controller
@RequestMapping("/admin")
public class DashboardController {
	
	private final UserService us;
	
	public DashboardController(UserService us) {
		this.us = us;
	}

	@GetMapping()
	public String getDashboard(Model model) {
		model.addAttribute("countUsers", this.us.countUser());
		model.addAttribute("countProducts",this.us.countProduct());
		model.addAttribute("countOrders",this.us.countOrder());
		model.addAttribute("countSlides",this.us.countSlide());
		
		
		return "administrator/dashboard/show";
	}
}
