package kr.or.ddit.admin.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/admin")
public class AdminController {
	
//	@GetMapping("/chat")
//	public String chat(Model model) {
//		model.addAttribute("activeMenu","chat");
//		return "admin/chat/chat";
//	}
	
//	@GetMapping("/foodDetail")
//	public String foodDetail(Model model) {
//		model.addAttribute("activeMenu","food");
//		return "admin/food/food_detail";
//	}
	
//	@GetMapping("/foodList")
//	public String foodList(Model model) {
//		model.addAttribute("activeMenu","food");
//		
//		
//		return "admin/food/food_list";
//	}

//	@GetMapping("/home")
//	public String home(Model model) {
//		model.addAttribute("activeMenu","home");
//		return "admin/home/home";
//	}
	
	@GetMapping("/payment")
	public String payment(Model model) {
		model.addAttribute("activeMenu","payment");
		return "admin/payment/payment";
	}
	
//	@GetMapping("/reviewList")
//	public String review(Model model) {
//		model.addAttribute("activeMenu","review");
//		return "admin/review/review_list";
//	}
	
//	@GetMapping("/singoList")
//	public String singo_list(Model model) {
//		model.addAttribute("activeMenu","singo");
//		return "admin/singo/singo_list";
//	}
	
	
	@GetMapping("/saleDayList")
	public String saleDayList(Model model) {
		model.addAttribute("activeMenu","sale");
		return "admin/sale/sale_day_list";
	}
	
	
	@GetMapping("/saleList")
	public String saleList(Model model) {
		model.addAttribute("activeMenu","sale");
		return "admin/sale/sale_list";
	}
	
	
	@GetMapping("/setting")
	public String setting(Model model) {
		model.addAttribute("activeMenu","setting");
		return "admin/setting/setting";
	}
	
	@GetMapping("/review")
	public String review(Model model) {
		model.addAttribute("activeMenu","review");
		return "admin/review/review_list";
	}
}
