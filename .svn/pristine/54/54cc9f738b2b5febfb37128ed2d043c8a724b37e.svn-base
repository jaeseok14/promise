package kr.or.ddit.user.userPickup.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import jakarta.servlet.http.HttpServletRequest;
import kr.or.ddit.security.util.TokenProvider;
import kr.or.ddit.user.userPickup.service.PickupService;
import kr.or.ddit.vo.CreatePickupReqVO;
import kr.or.ddit.vo.PickupVO;
import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/react/pickup")
@RequiredArgsConstructor
@CrossOrigin("*")
public class PickupController {

    private final PickupService pickupService;
    private final TokenProvider tokenProvider; 


    @PostMapping("/create")
    public ResponseEntity<?> create(@RequestBody CreatePickupReqVO req,
                                    HttpServletRequest request) {
        int userNo = getUserNo(request);
        int pickupNo = pickupService.createPickup(userNo, req.getBcncNo(),req.getPickupTime(),req.getItems());

        Map<String, Object> body = new HashMap<>();
        body.put("pickupNo", pickupNo);
        return ResponseEntity.ok(body);
    }

    private int getUserNo(HttpServletRequest request) {
        String auth = request.getHeader("Authorization");
        if (auth != null && auth.startsWith("Bearer ")) {
            String token = auth.substring(7);
            int userNo = tokenProvider.getUserNo(token); 
            if (userNo > 0) return userNo;
        }
        throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "인증이 필요합니다.");
    }
    
    @GetMapping("/list")
    public ResponseEntity<?> list(HttpServletRequest request) {
        int userNo = getUserNo(request); // 기존 방식 그대로 사용
        List<PickupVO> list = pickupService.listPickup(userNo);
        return ResponseEntity.ok(list);
    }

    @PostMapping("/cancel")
    public ResponseEntity<?> cancel(@RequestParam("pickupNo") String pickupNo,@RequestParam("reason") String reason,HttpServletRequest request){
    	int userNo=getUserNo(request);
    	int result=pickupService.cancel(pickupNo,reason,userNo);
    	
    	return ResponseEntity.ok(result);
    }
    
}
