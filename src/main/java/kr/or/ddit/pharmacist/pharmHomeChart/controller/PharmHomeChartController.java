package kr.or.ddit.pharmacist.pharmHomeChart.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.pharmacist.pharmHomeChart.service.IPharmHomeChartService;
import kr.or.ddit.pharmacist.pharmHomeChart.vo.PharmHomeChartVO;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PharmOrderChartVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/pharmacist/home")
public class PharmHomeChartController {
	
	@Autowired
	private IPharmHomeChartService iPharmHomeChartService;
	
	/**
	 * 사용자 번호를 이용하여 발주에 대한 데이터 가져오기
	 * @return List<PharmOrderChartVO>
	 */
	@ResponseBody
	@GetMapping("/orderChart")
	public List<PharmOrderChartVO> orderChart(){
		
		int userNo = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
		
		List<PharmOrderChartVO> orderChartVOList = iPharmHomeChartService.selectOrderChart(userNo); 
		
		log.debug("orderChartVOList = {}", orderChartVOList);
		
		return orderChartVOList;
	}
	
	/**
	 * 사용자 번호를 이용하여 결제 상태에 대한 데이터 가져오기
	 * @return List<PharmOrderChartVO>
	 */
	@ResponseBody
	@GetMapping("/setleData")
	public List<PharmOrderChartVO> setleData(){
		
		int userNo = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
		List<PharmOrderChartVO> orderChartVOList = iPharmHomeChartService.selectSetleData(userNo);
		log.debug("orderChartVOList = {}", orderChartVOList);
		
		return orderChartVOList;
	}
	
	/**
	 * 사용자 번호를 이용하여 발주관리 데이터 가져오기
	 * @return List<PharmHomeChartVO>
	 */
	@ResponseBody
	@GetMapping("/orderData")
	public List<PharmHomeChartVO> orderData(){
		
		int userNo = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
		List<PharmHomeChartVO> pharmHomeChartVOList = iPharmHomeChartService.selectOrderData(userNo);
		log.debug("pharmHomeChartVOList = {}", pharmHomeChartVOList);
				
		return pharmHomeChartVOList;
	}
	
	/**
	 * 거래처 공지 데이터 가져오기
	 * @return List<BoardVO>
	 */
	@ResponseBody
	@GetMapping("/noticeData")
	public List<BoardVO> noticeData(){
		
		List<BoardVO> boardVOList = iPharmHomeChartService.selectNoticeData();
		
		return boardVOList;
	}
	
	/**
	 * 사용자 번호로 미수금, 발주건, 배송현황, 오늘픽억 갯수 구하기
	 * @return Map<String, Object>
	 */
	@ResponseBody
	@GetMapping("/subData")
	public Map<String, Object> subData(){
		int userNo = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
		Map<String, Object> subData = iPharmHomeChartService.selectSubData(userNo);
		
		return subData;
	}
	
}
