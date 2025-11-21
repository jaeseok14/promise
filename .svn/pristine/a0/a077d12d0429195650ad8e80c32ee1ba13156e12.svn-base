package kr.or.ddit.pharmacist.pharmHome.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.servlet.http.HttpSession;
import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.vo.BcncVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/pharmacist")
public class PharmHomeController {
	
	@Autowired
	private IPharmHomeService iPharmHomeService;
	
	@GetMapping("/home")
	public String home(
			@AuthenticationPrincipal CustomUser user
			, Model model,HttpSession session){
		Member member = user.getMember();
		int userNo = member.getUserNo();
		BcncVO bcncVO = iPharmHomeService.getBcncVO(userNo);
		if(bcncVO != null) {
			model.addAttribute("bcncVO", bcncVO);
			log.debug("bcncVO : "+bcncVO.toString());
		} else {
			log.debug("bcncVO : NULL");
		}
		model.addAttribute("activeMenu","home");
		session.setAttribute("pharmMemberVO",member);
		return "pharmacist/home/home";
	}
}
