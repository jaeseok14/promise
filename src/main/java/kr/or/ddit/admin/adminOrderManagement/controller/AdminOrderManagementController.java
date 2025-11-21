package kr.or.ddit.admin.adminOrderManagement.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminOrderManagement.service.IAdminOrderManagementService;
import kr.or.ddit.vo.AdminOrderVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.RtngudVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/admin")
public class AdminOrderManagementController {
	
	@Autowired
	private IAdminOrderManagementService service;
	
	// 주문관리 페이지 이동
	@GetMapping("/orderList")
	public String orderList(Model model, @RequestParam(name = "userOrderSttus", required = false) String userOrderSttus) {
		model.addAttribute("userOrderSttus", userOrderSttus);
		model.addAttribute("activeMenu","order");
		return "admin/order/order_list";
	}
	
	// 주문관리 데이터 리스트 가져오기
	@ResponseBody
	@GetMapping("/orderListData")
	public PaginationInfoVO<AdminOrderVO> orderListData(
			@RequestParam(name = "currentPage", defaultValue = "1") int currentPage,
		    @RequestParam(defaultValue = "주문번호") String searchType,
		    @RequestParam(required = false) String searchWord,
		    @RequestParam(name = "userOrderSttus", defaultValue = "전체") String userOrderSttus
			){
		
		log.info("currentPage : "+currentPage);
		
		log.info("searchType : "+searchType);
		log.info("searchWord : "+searchWord);
		log.info("userOrderSttus : "+userOrderSttus);
		
		PaginationInfoVO<AdminOrderVO> paInfoVO = new PaginationInfoVO<>();
		paInfoVO.setUserOrderSttus(userOrderSttus);
		
		// 검색 기능 추가(키워드가 null이 아닐때)
		if(StringUtils.isNoneBlank(searchWord)) {
			paInfoVO.setSearchType(searchType);
			paInfoVO.setSearchWord(searchWord);
		}
		
		// 현재 페이지 전달 후, start/endRow, start/endPage 설정
		// 데이터에 맞는 페이징을 구하기 위해서
		paInfoVO.setCurrentPage(currentPage);
		
		// 검색 조건에 맞는 의약품 갯수
		int totalCount = service.selectTotalCount(paInfoVO);
		int orderCheck = service.selectOrderCheck(paInfoVO);
		int orderCancle = service.selectOrderCancle(paInfoVO);
		int orderBack = service.selectOrderBack(paInfoVO);
		int orderGoing = service.selectOrderGoing(paInfoVO);
		int orderComplete = service.selectOrderComplete(paInfoVO);
		
		
		// 주문 갯수 저장
		paInfoVO.setOrderCheck(orderCheck);
		paInfoVO.setOrderCancle(orderCancle);
		paInfoVO.setOrderBack(orderBack);
		paInfoVO.setOrderGoing(orderGoing);
		paInfoVO.setOrderComplete(orderComplete);
		
		log.info( "totalRecord : "+ totalCount);
		log.info( "orderCheck : "+ orderCheck);
		log.info( "orderCancle : "+ orderCancle);
		log.info( "orderBack : "+ orderBack);
		
		// 총 게시글 수 설정, 총 페이지 수 결정
		paInfoVO.setTotalRecord(totalCount);
		
		// 1페이지에 해당하는 screenSize 만큼의 게시글 목록을 가져온다.
		List<AdminOrderVO> orderList = service.selectOrderList(paInfoVO);
		paInfoVO.setDataList(orderList);
				
		log.info( "orderList : "+ orderList);
		log.info( "orderCheck : "+ orderCheck);
		log.info( "orderCancle : "+ orderCancle);
		
		// 데이터 넘기기
		return paInfoVO;
	}
	
	// 주문 상세정보 페이지 
	@GetMapping("/orderDetail")
	public String orderDetail(Model model, String userOrderNo) {
		model.addAttribute("activeMenu","order");
		
		log.info("userOrderNo : "+userOrderNo);
		if(userOrderNo != null && userOrderNo != "") {			
			model.addAttribute("userOrderNo", userOrderNo);
			log.info(userOrderNo);
		}
		return "admin/order/order_detail";
	}
	
	// 주문 상세정보 데이터 가져오기
	@ResponseBody
	@GetMapping("/orderDetail/{userOrderNo}")
	public AdminOrderVO orderDetailData(@PathVariable("userOrderNo") String userOrderNo) {
		
		log.info("userOrderNo : " + userOrderNo);
		
		AdminOrderVO adminOrderVO = service.selectOrderDataList(userOrderNo);
		
		return adminOrderVO;
	}
	
	// 주문 상세정보 수정하기
	@ResponseBody
	@PostMapping("/orderUpdate")
	public ResponseEntity<Map<String, Object>> orderUpdate(@RequestBody AdminOrderVO adminOrderVO){
		ServiceResult result = null;
		
		log.info("adminOrderVO : " + adminOrderVO);
		
		result = service.updateOrderData(adminOrderVO);
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
	
	// 해당 주문의 반품정보 수정하기
	@ResponseBody
	@PostMapping("/rtngudUpdate")
	public ResponseEntity<Map<String, Object>> rtngudUpdate(@RequestBody RtngudVO rtngudVO){
		ServiceResult result = null;
		
		log.info("rtngudVO : " + rtngudVO);
		
		result = service.updateRtngud(rtngudVO);
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
	
	
	
}
