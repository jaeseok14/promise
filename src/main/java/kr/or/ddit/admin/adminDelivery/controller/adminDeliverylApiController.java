package kr.or.ddit.admin.adminDelivery.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.admin.adminDelivery.service.IAdminDeliveryService;
import kr.or.ddit.exception.NoDataFoundException;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.DlivyVO;
import kr.or.ddit.vo.InvntryVO;
import kr.or.ddit.vo.WrhousVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@RequestMapping("/admin/delivery/api")
public class adminDeliverylApiController {
	@Autowired
	private IAdminDeliveryService iAdminDeliveryService;
	
	@GetMapping("/dlivys")
	public Map<String,Object> adminGetDlivyList(
			@RequestParam(defaultValue = "전체",required = false) String tabName
			,@RequestParam(defaultValue = "거래처명",required = false) String stype
			,@RequestParam(defaultValue = "",required = false) String sword
			,@RequestParam(defaultValue = "1",required = false) int page
			,@RequestParam(defaultValue = "",required = false) String startDe
			,@RequestParam(defaultValue = "",required = false) String endDe
			
			){
		ParamMap param = ParamMap.init();
		param.put("tabName",tabName );
		param.put("searchType", stype);
		param.put("searchWord", sword);
		param.put("page", page);
		param.put("startDe", startDe);
		param.put("endDe", endDe);
		try {
			List<DlivyVO> dataList = iAdminDeliveryService.getDlivyList(param);
			param.put("status", "success");
			param.put("dataList", dataList);
			
		} catch(NoDataFoundException ex)  {
			log.error(ex.getMessage());
			param.put("status", "failed");
		}
//		log.debug("dataList : "+dataList.toString());
		
		
		return param;
	}
	
	@GetMapping("/tabcounts")
	public Map<String, Object> getDlivyTabCount(
		@RequestParam Map<String,Object> param	
			){
		Map<String, Object> result = new HashMap<>();
		Map<String, Object> countMap = iAdminDeliveryService.getDlivyTabCount(param);
		if(countMap != null && !countMap.isEmpty()) {
			result.put("countMap", countMap);
			result.put("status", "success");
		} else {
			result.put("status", "failed");
			result.put("error", "NoFoundException");
			result.put("message", "출고 목록 조회 실패");
		}
		return result;
	}
	@GetMapping("/wrhouses")
	public Map<String, Object> getWrhousListByPrductNo(
		@RequestParam Map<String,Object> param	
			){
		Map<String, Object> result = new HashMap<>();
		List<WrhousVO> dataList = iAdminDeliveryService.getWrhousListByPrductNo(param);
		if(dataList != null && !dataList.isEmpty()) {
			result.put("dataList", dataList);
			result.put("status", "success");
		} else {
			result.put("status", "failed");
			result.put("error", "NoFoundException");
			result.put("message", "창고 목록 조회 실패");
		}
		return result;
	}
	@GetMapping("/invntries")
	public Map<String, Object> getInvntryListByWrhousNo(
		@RequestParam Map<String,Object> param	
			){
		Map<String, Object> result = new HashMap<>();
		List<InvntryVO> dataList = iAdminDeliveryService.getInvntryListByWrhousNo(param);
		if(dataList != null && !dataList.isEmpty()) {
			result.put("dataList", dataList);
			result.put("status", "success");
		} else {
			result.put("status", "failed");
			result.put("error", "NoFoundException");
			result.put("message", "재고 목록 조회 실패");
		}
		return result;
	}
	@GetMapping("/getInvntryListByDlivyQyForEarliestExpiry")
	public Map<String, Object> getInvntryListByDlivyQyForEarliestExpiry(
			@RequestParam Map<String,Object> param	
			){
		Map<String, Object> result = new HashMap<>();
		List<InvntryVO> dataList = iAdminDeliveryService.getInvntryListByDlivyQyForEarliestExpiry(param);
		if(dataList != null && !dataList.isEmpty()) {
			result.put("dataList", dataList);
			result.put("status", "success");
		} else {
			result.put("status", "failed");
			result.put("error", "NoFoundException");
			result.put("message", "출고 자동 배정 목록 조회 실패");
		}
		return result;
	}
	@PutMapping("/updateDlivy")
	public Map<String, Object> updateDlivy(
		@RequestBody Map<String,Object> param	
			){
		Map<String, Object> result = new HashMap<>();
		result = iAdminDeliveryService.updateDlivy(param);
		
		return result;
	}
	@PutMapping("/updateDlvySttus")
	public Map<String, Object> updateDlvySttus(
			@RequestBody Map<String,Object> param	
			){
		Map<String, Object> result = new HashMap<>();
		result = iAdminDeliveryService.updateDlvySttus(param);
		
		return result;
	}
	
//	@PutMapping("/bcncorder")
//	public Map<String, Object> updateBcncOrder(@RequestBody ParamMap param){
//		Map<String, Object> result = new HashMap<>();
//		String bcncOrderNoStr = param.getString("bcncOrderNo");
//		if(StringUtils.hasText(bcncOrderNoStr)) {
//			int bcncOrderNo = Integer.parseInt(bcncOrderNoStr);
//			param.put("bcncOrderNo", bcncOrderNo);
//			int status = iAdminOrderingService.updateBcncOrder(param);
//			if( status > 0 ) {
//				result.put("status", "success");
//				
//			} else {
//				result.put("status", "failed");
//				
//			}
//		} else {
//			result.put("status", "failed");
//		}
//		return result;
//	}
}
