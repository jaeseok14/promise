// src/main/java/kr/or/ddit/user/userPayment/controller/PaymentController.java
package kr.or.ddit.user.userPayment.controller;

import kr.or.ddit.security.util.TokenProvider;
import kr.or.ddit.user.userPayment.service.PaymentService;
import kr.or.ddit.user.userPayment.vo.*;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import java.util.HashMap;
import java.util.Map;

@CrossOrigin("*")
@RestController
@RequestMapping("/api/react")
@RequiredArgsConstructor
public class PaymentController {

    private final PaymentService paymentService;
    private final TokenProvider tokenProvider;

    /** Authorization: Bearer xxx → 순수 토큰만 추출 */
    private String resolveToken(String authHeader) {
        if (authHeader == null) return null;
        String s = authHeader.trim();
        if (s.startsWith("Bearer ")) return s.substring(7);
        if (s.startsWith("Bearer"))  return s.substring(6).trim();
        return s;
    }

    /** 토큰에서 userNo 추출(없거나 무효면 401) */
    private Long requireUserNo(String authHeader) {
        String token = resolveToken(authHeader);
        if (token == null || token.isEmpty() || !tokenProvider.validToken(token)) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "LOGIN_REQUIRED");
        }
        Integer no = tokenProvider.getUserNo(token);
        if (no == null) throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "LOGIN_REQUIRED");
        return no.longValue();
    }

    /** 결제 사전준비 */
    @PostMapping("/payment/prepare")
    public Map<String, Object> prepare(@RequestBody PaymentPrepareRequest req,
                                       @RequestHeader(value = "Authorization", required = false) String authHeader) {
        Long userNo = requireUserNo(authHeader); // ✅ 0L 사용 금지, 토큰에서 강제 추출
        String orderId = paymentService.createOrderId();
        paymentService.savePendingOrder(orderId, userNo, req);

        Map<String, Object> out = new HashMap<>();
        out.put("orderId", orderId);
        out.put("orderName", "Promise 주문");
        out.put("customerName", "");
        // 인섭이형 ip로 잠시 수정
        out.put("successUrl",  "http://192.168.36.118:5173/payment/callback/success");
        out.put("failUrl",     "http://192.168.36.118:5173:5173/payment/callback/fail");
        return out;
    }

    /** 결제 승인 */
    @PostMapping("/payment/confirm")
    public PaymentVO confirm(@RequestBody PaymentConfirmRequest req,
                             @RequestHeader(value = "Authorization", required = false) String authHeader) throws Exception {
        Long userNo = requireUserNo(authHeader); // ✅ 토큰 필수
        return paymentService.confirmAndSaveOrder(req.getPaymentKey(), req.getOrderId(), req.getAmount(), userNo);
    }

    /** 주문 상세 */
    @GetMapping("/order/{orderNo}")
    public PaymentVO orderDetail(@PathVariable Long orderNo,
                                 @RequestHeader(value = "Authorization", required = false) String authHeader) {
        // 상세 조회는 로그인 상태에서만 보게 하고 싶다면 아래 한 줄 활성화
        // requireUserNo(authHeader);
        return paymentService.getOrderDetail(orderNo);
    }

    /** 주문 취소 */
    @PostMapping("/order/{orderNo}/cancel")
    public Map<String, Object> cancelOrder(@PathVariable Long orderNo,
                                           @RequestBody Map<String, Object> body,
                                           @RequestHeader(value = "Authorization", required = false) String authHeader) {
        Long userNo = requireUserNo(authHeader); // ✅ 토큰 필수
        String reason = String.valueOf(body.getOrDefault("reason", "단순 취소"));
        boolean ok = paymentService.cancelOrder(orderNo, reason);
        return Map.of("result", ok ? "OK" : "FAIL");
    }
}
