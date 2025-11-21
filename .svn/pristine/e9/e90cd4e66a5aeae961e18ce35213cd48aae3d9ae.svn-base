// src/main/java/kr/or/ddit/user/userAddr/controller/UserAddrController.java
package kr.or.ddit.user.userAddr.controller;

import java.util.List;
import java.util.Map;

import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpServletRequest;
import kr.or.ddit.security.util.TokenProvider;
import kr.or.ddit.user.userAddr.service.UserAddrService;
import kr.or.ddit.user.userAddr.vo.UserAddrVO;
import lombok.RequiredArgsConstructor;
import org.springframework.dao.DataIntegrityViolationException;

@RestController
@RequestMapping("/api/react/user/addresses")
@RequiredArgsConstructor
@CrossOrigin(
	    origins = "http://192.168.36.118:5173",
	    allowedHeaders = "*",
	    exposedHeaders = { "Authorization" },
	    methods = { RequestMethod.GET, RequestMethod.POST, RequestMethod.PATCH, RequestMethod.DELETE, RequestMethod.OPTIONS }
	)
public class UserAddrController {

    private final UserAddrService userAddrService;
    private final TokenProvider tokenProvider;

    // 로그인한 회원의 배송지 목록 조회
    @GetMapping
    public List<UserAddrVO> list(HttpServletRequest req) {
        String token = req.getHeader("Authorization");
        Integer userNo = tokenProvider.getUserNo(token.replace("Bearer ", ""));
        return userAddrService.getAddresses(userNo);
    }

    // 신규 배송지 등록
    @PostMapping
    public Map<String, Object> insert(@RequestBody UserAddrVO vo, HttpServletRequest req) {
        String token = req.getHeader("Authorization");
        Integer userNo = tokenProvider.getUserNo(token.replace("Bearer ", ""));
        vo.setUserNo(userNo);

        // INSERT 수행 시 vo.userAdresNo 가 채워지도록 (아래 4) MyBatis selectKey 설정 필요)
        userAddrService.insertAddress(vo);

        // 프론트에서 대표선택 호출에 사용할 키를 반환
        return Map.of("userAdresNo", vo.getUserAdresNo());
    }
    
    @PostMapping("/select")
    public int selectViaPost(@RequestBody Map<String, Object> body, HttpServletRequest req) {
        String token = req.getHeader("Authorization");
        Integer userNo = tokenProvider.getUserNo(token.replace("Bearer ", ""));
        int userAdresNo = Integer.parseInt(String.valueOf(body.get("userAdresNo")));
        return userAddrService.selectAddress(userNo, userAdresNo);
    }
    // 대표 배송지 선택
    @PatchMapping("/{userAdresNo}/select")
    public int select(@PathVariable("userAdresNo") int userAdresNo, HttpServletRequest req) {
        String token = req.getHeader("Authorization");
        Integer userNo = tokenProvider.getUserNo(token.replace("Bearer ", ""));
        return userAddrService.selectAddress(userNo, userAdresNo);
    }
    
    @DeleteMapping("/{userAdresNo}")
    public int delete(@PathVariable("userAdresNo") int userAdresNo, HttpServletRequest req) {
        String token = req.getHeader("Authorization");
        Integer userNo = tokenProvider.getUserNo(token.replace("Bearer ", ""));
        try {
            return userAddrService.deleteAddress(userNo, userAdresNo); // 성공 시 > 0
        } catch (DataIntegrityViolationException e) {
            // FK(자식 레코드 존재) → 실패지만 200 OK + 본문 0 (콘솔에 500 안 뜸)
            return 0;
        } catch (Exception e) {
            // 기타 예외도 200 OK + 본문 0
            return 0;
        }
    }
}
