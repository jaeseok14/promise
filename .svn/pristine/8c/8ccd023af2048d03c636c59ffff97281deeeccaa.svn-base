package kr.or.ddit.security.controller;

import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletRequest;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/admin")
public class AdminLoginController {

	@GetMapping("/login")
	public String login(HttpServletRequest request,@Param(value = "status") String status,RedirectAttributes ra) {
		if(status!=null) {
			ra.addFlashAttribute("error","로그인 실패! 아이디/비밀번호를 확인하세요.");
			 return "redirect:/admin/login";
		}
		return "admin/login/loginForm";
	}
	
	@GetMapping("/logoutForm")
	public String logout() {
		return "redirect:/admin/login";
	}
}
