package kr.or.ddit.admin.adminHomeChart.controller;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.admin.adminHomeChart.service.IAdminHomeChartService;
import kr.or.ddit.admin.adminHomeChart.vo.AdminHomeChartVO;
import kr.or.ddit.vo.AdminOrderVO;
import kr.or.ddit.vo.PrductVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@RequestMapping("/admin")
public class AdminHomeChartController {
	
	@Autowired
	private IAdminHomeChartService iAdminHomeChartService;
	
	// 거래처 수
	@GetMapping("/bcncCountChart")
	public List<AdminHomeChartVO> bcncCountChart(){
		
		List<AdminHomeChartVO> list = iAdminHomeChartService.selectBcncCountChart();
		return list;
	}
	
	// 매출액 년도별
	@GetMapping("/priceChartYear")
	public List<AdminHomeChartVO> priceChart(@RequestParam(name = "year", required = false, defaultValue = "1") int year){
		
		if(year == 1) {
			year = LocalDate.now().getYear();
		}
		
		List<AdminHomeChartVO> list  = iAdminHomeChartService.selectPriceChart(year);
		return list;
	}
	
	// 매출액 월별
	@GetMapping("/priceChartDay")
	public List<AdminHomeChartVO> priceChartDay(
			@RequestParam(name = "year", required = false, defaultValue = "1") int year,
			@RequestParam(name = "day", required = false, defaultValue = "100") int month
			){
		Map<String, Object> param = new HashMap<>();
		param.put("year", year);
		param.put("month", month);
		List<AdminHomeChartVO> list = iAdminHomeChartService.selectPriceChartDay(param);
		
		return list;
	}
	
	@GetMapping("/drugCountChart")
	public AdminHomeChartVO drugCountChart(){
		
		AdminHomeChartVO list = iAdminHomeChartService.selectDrugCountChart();
		
		return list;	
	}
	
	@GetMapping("/homeBoard")
	public Map<String, Object> homeBoardList(){
		Map<String, Object> result = iAdminHomeChartService.selectTotalBoardList();
		
		return result;
	}
	
	
}
