package kr.or.ddit.pharmacist.pharmOrderingManager.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import jakarta.servlet.http.HttpServletRequest;
import kr.or.ddit.ServiceResult;
import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.pharmacist.pharmOrderingManager.service.IPharmOrderingManagerService;
import kr.or.ddit.pharmacist.pharmOrderingManager.vo.PharmOrderingManagerVO;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.vo.BcncVO;
import kr.or.ddit.vo.PaginationInfoVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/pharmacist/ordering")
public class pharmOrderingManagerController {
	
	@Autowired
	private IPharmHomeService iPharmHomeService;
	
	@Autowired
	private IPharmOrderingManagerService iPharmOrderingManagerService;
	
	/**
	 * 사용자 번호를 이용하여 해당하는 발주에 대한 리스트 가져오기
	 * @param Map(param)
	 * @return List<PharmOrderingManagerVO>
	 */
	@ResponseBody
	@GetMapping("/orderingList")
	public Map<String, Object> orderingList(@RequestParam Map<String, Object> param, HttpServletRequest request){
		log.debug("orderingList => param : {}", param);
		
		int userNo = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
		param.put("userNo", userNo);
		
		// 현재 페이지 전달
		PaginationInfoVO<PharmOrderingManagerVO> paInfoVO = new PaginationInfoVO<>();
		paInfoVO.setCurrentPage(Integer.parseInt((String) param.get("currentPage")));
		param.put("paInfoVO", paInfoVO);
		
		Map<String, Object> result = iPharmOrderingManagerService.selectOrderingList(param, request);
		log.debug("orderingList => list : {}", result.get("list"));
		
		return result;
	}
	
	/**
	 * 발주에 대한 상세 내역을 보기 위한 페이지로 넘어가기
	 * @param bcncOrderNo
	 * @param user
	 * @param model
	 * @return
	 */
	@GetMapping("/detail")
	public String pharmOrderingDetail(@RequestParam("bcncOrderNo") int bcncOrderNo, @AuthenticationPrincipal CustomUser user,
			Model model) {
		log.debug("pharmOrderingDetailv => bcncOrderNo : {}", bcncOrderNo);
		
		Member member = user.getMember();
		int userNo = member.getUserNo();
		BcncVO bcncVO = iPharmHomeService.getBcncVO(userNo);
		model.addAttribute("bcncOrderNo", bcncOrderNo);
		model.addAttribute("bcncVO", bcncVO);
		model.addAttribute("activeMenu", "ordering");
		return "pharmacist/ordering/ordering_detail";
	}
	
	/**
	 * 발주번호를 사용하여 발주 상세 정보 가져오기
	 * @param bcncOrderNo
	 * @return PharmOrderingManagerVO
	 */
	@ResponseBody
	@GetMapping("/detailData")
	public PharmOrderingManagerVO pharmOrderingDetailData(@RequestParam("bcncOrderNo") int bcncOrderNo){
		log.debug("pharmOrderingDetailData => bcncOrderNo : {}", bcncOrderNo);
		
		PharmOrderingManagerVO pharmOrderingManagerVO = iPharmOrderingManagerService.selectPharmOrderingDetailData(bcncOrderNo);
		
		log.debug("pharmOrderingDetailData =>  pharmOrderingManagerVO : {}", pharmOrderingManagerVO);
		
		return pharmOrderingManagerVO;
	}
	
	/**
	 * 발주번호를 사용하여 발주 취소하기
	 * @param param
	 * @return ResponseEntity<Map<String, Object>>
	 */
	@ResponseBody
	@PostMapping("/orderCancle")
	public ResponseEntity<Map<String, Object>> orderCancle(@RequestBody Map<String, Object> param){
		log.debug("orderCancle => param : {}", param);
		
		int userNo = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
		param.put("userNo", userNo);
		ServiceResult result = iPharmOrderingManagerService.updateOrderCancle(param);
		
		Map<String, Object> params = new HashMap<>();
		params.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(params, HttpStatus.OK);
	}
	
	/**
	 * 사용자 번호로 발주관리 페이지 상단 정보 가져오기
	 * @return Map<String, Object>
	 */
	@ResponseBody
	@GetMapping("/orderTotal")
	public Map<String, Object> orderTotal(){
		int userNo = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
	
		Map<String, Object> result = iPharmOrderingManagerService.selectOrderTotal(userNo);
		
		log.debug("result : {}", result);
		return result;
	}
	
}
