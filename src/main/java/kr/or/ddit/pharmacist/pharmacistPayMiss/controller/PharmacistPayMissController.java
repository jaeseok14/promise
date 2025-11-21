package kr.or.ddit.pharmacist.pharmacistPayMiss.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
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

import jakarta.servlet.http.HttpSession;
import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.pharmacist.pharmPoint.service.IPharmPointService;
import kr.or.ddit.pharmacist.pharmacistPayMiss.service.IPharmacistPayMissService;
import kr.or.ddit.pharmacist.pharmacistPayMiss.vo.PharmMissVO;
import kr.or.ddit.pharmacist.pharmacistPayMiss.vo.PharmacistMissResultVO;
import kr.or.ddit.pharmacist.pharmacistPayMiss.vo.PharmacistPayMissVO;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.vo.BcncVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/pharmacist")
public class PharmacistPayMissController {

	@Autowired
	private IPharmHomeService iPharmHomeService;
	
	@Autowired
	private IPharmPointService iPharmPointService;
	
	@Autowired
	private IPharmacistPayMissService iPharmacistPayMissService;
	
	// 미수금 관리 페이지
	@GetMapping("/payMiss")
	public String payMiss(
			@AuthenticationPrincipal CustomUser user
			, Model model) {
		Member member = user.getMember();
		int userNo = member.getUserNo();
		BcncVO businessConnectionVO = iPharmHomeService.getBcncVO(userNo);
		if(businessConnectionVO != null) {
			model.addAttribute("bcncVO", businessConnectionVO);
		}
		model.addAttribute("activeMenu","payMiss");
		return "pharmacist/payment/pay_management";
	}
	
	// 미수금 데이터 가져오기
	@ResponseBody
	@GetMapping("/payMissData")
	public List<PharmacistPayMissVO> payMissData(){
		int userNo = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
	
		List<PharmacistPayMissVO> list = iPharmacistPayMissService.selectPayMissData(userNo);
		
		return list;
	}
	
	@GetMapping({"/setlePage", "/setlePage/success", "/setlePage/fail"})
	public String setlePage(
			@RequestParam(name = "price", required = false) String price,
			@RequestParam(name = "bcncSetleDetailNo", required = false)List<Integer>bcncSetleDetailNo,
			@RequestParam(name = "bcncOrderNo", required = false)List<Integer>bcncOrderNo,
			@RequestParam(name = "setlePc", required = false)List<Integer>setlePc,
			@AuthenticationPrincipal CustomUser user
			, Model model, HttpSession session) {
		
		log.debug("setlePage => price : {}", price);
		log.debug("setlePage => bcncSetleDetailNo : {}", bcncSetleDetailNo);
		log.debug("setlePage => bcncOrderNo : {}", bcncOrderNo);
		log.debug("setlePage => setlePc : {}", setlePc);
		
		Member member = user.getMember();
		int userNo = member.getUserNo();
		BcncVO businessConnectionVO = iPharmHomeService.getBcncVO(userNo);
		int point = iPharmPointService.getCurrentPoint(userNo);
		if(businessConnectionVO != null) {
			model.addAttribute("bcncVO", businessConnectionVO);
		}
		if(bcncSetleDetailNo != null && bcncSetleDetailNo.size() > 0) {			
			session.setAttribute("setlePcs", setlePc);
			session.setAttribute("bcncOrderNos", bcncOrderNo);
			session.setAttribute("bcncSetleDetailNos", bcncSetleDetailNo);
		}
		
		model.addAttribute("price", price);
		model.addAttribute("point", point); 
		model.addAttribute("activeMenu","payMiss");
		return "pharmacist/payment/setlePage";
	} 
	
	@PostMapping("/setlePage/confirm")
	 public ResponseEntity<?> confirm(
	         @RequestBody PharmacistMissResultVO req,
	         @AuthenticationPrincipal CustomUser authentication,
	         HttpSession session) {
		
		 log.debug("confirm => PharmacistMissResultVO : {}", req);
		
	     int userNo = authentication.getMember().getUserNo(); 
	     

	     // 2) 승인+저장
	     PharmMissVO param = new PharmMissVO();
	     param.setPaymentKey(req.getPaymentKey());
	     param.setOrderId(req.getOrderId());
	     param.setAmount(req.getAmount());
//	     param.setBcncSetleDetailNo(req.getBcncSetleDetailNo());
	     param.setBcncSetleDetailNo((List<Integer>) session.getAttribute("bcncSetleDetailNos"));
//	     param.setBcncOrderNo(req.getBcncOrderNo());
	     param.setBcncOrderNo((List<Integer>) session.getAttribute("bcncOrderNos"));
//	     param.setSetlePc(req.getSetlePc());
	     param.setSetlePc((List<Integer>) session.getAttribute("setlePcs"));
	     
	     log.debug("setBcncOrderNo : {}", (List<Integer>) session.getAttribute("bcncOrderNos"));
	     
	     PharmMissVO approved = iPharmacistPayMissService.confirmAndSave(param, userNo);
	     System.out.println("---123123123--------" + approved);
	     
	     session.removeAttribute("bcncSetleDetailNos");
	     session.removeAttribute("bcncOrderNos");
	     session.removeAttribute("setlePcs");
	     // 3) 클라로 승인결과 반환
	     return ResponseEntity.ok(approved);
	 }
}
