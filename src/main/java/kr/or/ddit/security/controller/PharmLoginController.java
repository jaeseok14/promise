package kr.or.ddit.security.controller;

import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@CrossOrigin("*")
@Controller
@RequestMapping("/pharmacist")
public class PharmLoginController {
	
	@GetMapping("/login")
	public String login(@Param(value = "status") String status,RedirectAttributes ra) {
		if(status!=null) {
			ra.addFlashAttribute("error","로그인 실패! 아이디/비밀번호를 확인하세요.");
			 return "redirect:/pharmacist/login";
		}
		return "pharmacist/login/login";
	}
	
	@GetMapping("/logoutForm")
	public String logout() {
		return "pharmacist/login/login";
	}
}
