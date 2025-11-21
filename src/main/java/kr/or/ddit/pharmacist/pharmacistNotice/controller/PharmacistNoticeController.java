package kr.or.ddit.pharmacist.pharmacistNotice.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.pharmacist.pharmacistNotice.service.IPharmacistNoticeService;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.vo.BcncVO;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PaginationInfoVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/pharmacist")
public class PharmacistNoticeController {
	
	@Autowired
	private IPharmHomeService iPharmHomeService;
	
	@Autowired 
	private IPharmacistNoticeService iPharmacistNoticeService;
	
	@GetMapping("/notice")
	public String pharmNotice(@AuthenticationPrincipal CustomUser user, Model model) {
		Member member = user.getMember();
		int userNo = member.getUserNo();
		BcncVO businessConnectionVO = iPharmHomeService.getBcncVO(userNo);
		model.addAttribute("bcncVO", businessConnectionVO);
		model.addAttribute("activeMenu", "notice");
		return "pharmacist/notice/notice";
	}
	
	@ResponseBody
	@GetMapping("/notice/noticeData")
	public PaginationInfoVO<BoardVO> noticeData(@RequestParam(name = "currentPage", required = false, defaultValue = "1") int currentPage){
		
		PaginationInfoVO<BoardVO> paInfoVO = iPharmacistNoticeService.selectNoticeData(currentPage);
		
		return paInfoVO;
	}
	
	@GetMapping("/notice/noticeDetail")
	public String noticeDetail(@AuthenticationPrincipal CustomUser user, Model model, @RequestParam(name = "bbsNo") int bbsNo) {
		Member member = user.getMember();
		int userNo = member.getUserNo();
		BcncVO businessConnectionVO = iPharmHomeService.getBcncVO(userNo);
		model.addAttribute("bbsNo", bbsNo);
		model.addAttribute("bcncVO", businessConnectionVO);
		model.addAttribute("activeMenu", "notice");
		return "pharmacist/notice/notice_view";
	}
	
	@ResponseBody
	@GetMapping("/notice/noticeDetailData")
	public BoardVO noticeDetailData(@RequestParam(name = "bbsNo") int bbsNo){
		return iPharmacistNoticeService.selectNoticeDetailData(bbsNo);
	}
	
}
