package kr.or.ddit.pharmacist.pharmChart.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.pharmacist.pharmChart.service.IPharmChartService;
import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.vo.BcncVO;
import kr.or.ddit.vo.PharmChartVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/pharmacist")
public class PharmChartController {

	@Autowired
	private IPharmHomeService iPharmHomeService;
	
	@Autowired
	private IPharmChartService iPharmChartService;
	
	
	@GetMapping("/chart")
	public String pharmChart(
			@AuthenticationPrincipal CustomUser user
			,@RequestParam(name = "year", required = false) Integer year
			,@RequestParam(name = "month", required = false) Integer month
			, Model model) {
		Member member = user.getMember();
		int userNo = member.getUserNo();
		BcncVO businessConnectionVO = iPharmHomeService.getBcncVO(userNo);
		if(businessConnectionVO != null) {
			model.addAttribute("bcncVO", businessConnectionVO);
		}
		if(year != null && month != null && year > 0 && month > 0) {			
			model.addAttribute("year", year);
			model.addAttribute("month", month);
		}
		model.addAttribute("activeMenu","chart");
		return "pharmacist/chart/chart";
	}
	
	@GetMapping("/chartLocation")
	public String pharmChartLocation(
			@AuthenticationPrincipal CustomUser user
			,@RequestParam("year") int year
			,@RequestParam("month") int month
			,Model model) {
		Member member = user.getMember();
		int userNo = member.getUserNo();
		BcncVO businessConnectionVO = iPharmHomeService.getBcncVO(userNo);
		if(businessConnectionVO != null) {
			model.addAttribute("bcncVO", businessConnectionVO);
		}
		model.addAttribute("year", year);
		model.addAttribute("month", month);
		model.addAttribute("activeMenu","chart");
		return "pharmacist/chart/chart";
	}
	
	/**
	 * 해당하는 사용자 번호로 거래처 번호를 구하여 발주에 대한 데이터로 발주수량 데이터 가져오기 
	 * @return
	 */
	@ResponseBody
	@GetMapping("/chartData")
	public Map<String, Object> chartData(
			@RequestParam(name = "year", required = false) Integer year,
			@RequestParam(name = "month", required = false) Integer month
			){
		int userNo = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
		Map<String, Object> resultList = new HashMap<>();
		
		if(year == null) {			
			year = LocalDate.now().getYear();
		}
		
		if(month == null) {			
			month = LocalDate.now().getMonthValue();
		}
		
		log.debug("userNo : {}" ,userNo);
		
		resultList	= iPharmChartService.selectPharmChart(userNo,year,month);
		
		return resultList;
	}
	
}
