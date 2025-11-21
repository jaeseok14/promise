package kr.or.ddit.pharmacist.pharmPoint.controller;

import java.nio.charset.StandardCharsets;

import java.util.Base64;
import java.util.Map;

import org.springframework.http.*;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;

import kr.or.ddit.pharmacist.pharmPoint.service.IPharmPointService;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.vo.PharmPointVO;
import lombok.extern.log4j.Log4j;
import lombok.extern.slf4j.Slf4j;


@Slf4j
@RestController
@RequestMapping("/pharmacist/pharmpoint")
public class PharmPointApiController {

 private final IPharmPointService service;

 public PharmPointApiController(IPharmPointService service) {
     this.service = service;
 }

 public static class ConfirmRequest {
     public String paymentKey;
     public String orderId;
     public Long amount;
     public String remark; // 선택
 }

 @PostMapping("/confirm")
 public ResponseEntity<?> confirm(
         @RequestBody ConfirmRequest req,
         @AuthenticationPrincipal CustomUser authentication) {

     int userNo = authentication.getMember().getUserNo(); 



     // 2) 승인+저장
     PharmPointVO param = new PharmPointVO();
     param.setPaymentKey(req.paymentKey);
     param.setOrderId(req.orderId);
     param.setAmount(req.amount);
     param.setRemark(req.remark);

     PharmPointVO approved = service.confirmAndSave(param, userNo);
     System.out.println("---123123123--------" + approved);
     // 3) 클라로 승인결과 반환
     return ResponseEntity.ok(approved);
 }
}
