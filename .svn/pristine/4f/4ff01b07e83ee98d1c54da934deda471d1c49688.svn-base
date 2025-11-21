package kr.or.ddit.pharmacist.pharmOrdering.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.vo.BcncVO;

@Controller
@RequestMapping("/pharmacist/ordering")
public class PharmOrderingViewController {

	@Autowired
	private IPharmHomeService iPharmHomeService;

	@GetMapping("/management")
	public String pharmOrderingManagement(@AuthenticationPrincipal CustomUser user, Model model) {
		Member member = user.getMember();
		int userNo = member.getUserNo();
		BcncVO bcncVO = iPharmHomeService.getBcncVO(userNo);
		model.addAttribute("bcncVO", bcncVO);
		model.addAttribute("activeMenu", "ordering");
		return "pharmacist/ordering/ordering_management";
	}

	@GetMapping({"/write", "/write/success","/write/fail"})
	public String pharmOrderingWrite(@AuthenticationPrincipal CustomUser user, Model model) {
		Member member = user.getMember();
		int userNo = member.getUserNo();
		BcncVO bcncVO = iPharmHomeService.getBcncVO(userNo);
		model.addAttribute("bcncVO", bcncVO);
		model.addAttribute("activeMenu", "ordering");
		return "pharmacist/ordering/ordering_write";
	}
}
