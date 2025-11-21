// src/main/java/kr/or/ddit/user/userWish/controller/UserWishController.java
package kr.or.ddit.user.userWish.controller;

import java.security.Principal;
import java.util.List;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;

import kr.or.ddit.user.userWish.service.UserWishService;
import kr.or.ddit.user.userWish.vo.WishItemVO;

@CrossOrigin("*")
@RestController
@RequestMapping("/api/react/wish")
public class UserWishController {

    @Autowired
    private UserWishService userWishService;

    // 현재 로그인 사용자의 USER_NO 추출 (헤더 우선, 그 다음 SecurityContext)
    private Long currentUserNo(Authentication auth,
                               Principal principal,
                               @RequestHeader(value = "X-USER-NO", required = false) String headerUserNo) {
        try {
            if (headerUserNo != null && headerUserNo.trim().length() > 0) {
                return Long.valueOf(headerUserNo.trim());
            }
        } catch (Exception ignore) {}

        try {
            if (auth != null && auth.getPrincipal() != null) {
                Object p = auth.getPrincipal(); // CustomUser 형태 가정
                // 리플렉션 방식으로 Member.getUserNo() 접근 (의존 줄이기)
                java.lang.reflect.Method getMember = p.getClass().getMethod("getMember");
                Object member = getMember.invoke(p);
                if (member != null) {
                    try {
                        java.lang.reflect.Method getUserNo = member.getClass().getMethod("getUserNo");
                        Object v = getUserNo.invoke(member);
                        if (v != null) {
                            return Long.valueOf(String.valueOf(v));
                        }
                    } catch (NoSuchMethodException e2) {
                        // getUserNo가 없을 경우 USER_NO 필드 직접 시도
                        try {
                            java.lang.reflect.Field f = member.getClass().getDeclaredField("userNo");
                            f.setAccessible(true);
                            Object v = f.get(member);
                            if (v != null) return Long.valueOf(String.valueOf(v));
                        } catch (Exception ignore2) {}
                    }
                }
            }
        } catch (Exception ignore) {}

        return null;
    }

    // 1) 내 찜 목록 조회
    @GetMapping
    public ResponseEntity<List<WishItemVO>> getMyWishes(Authentication auth,
                                                         Principal principal,
                                                         @RequestHeader(value = "X-USER-NO", required = false) String headerUserNo) {
        Long userNo = currentUserNo(auth, principal, headerUserNo);
        if (userNo == null) return ResponseEntity.status(401).build();
        List<WishItemVO> list = userWishService.getWishList(userNo);
        return ResponseEntity.ok(list);
    }

    // 2) 찜 해제
    @DeleteMapping("/{productNo}")
    public ResponseEntity<Void> removeWish(@PathVariable("productNo") String productNo,
                                           Authentication auth,
                                           Principal principal,
                                           @RequestHeader(value = "X-USER-NO", required = false) String headerUserNo) {
        Long userNo = currentUserNo(auth, principal, headerUserNo);
        if (userNo == null) return ResponseEntity.status(401).build();
        userWishService.removeWish(userNo, productNo);
        return ResponseEntity.noContent().build();
    }

    // 3) 찜 추가 (필요 시 사용)
    @PostMapping("/{productNo}")
    public ResponseEntity<Void> addWish(@PathVariable("productNo") String productNo,
                                        Authentication auth,
                                        Principal principal,
                                        @RequestHeader(value = "X-USER-NO", required = false) String headerUserNo) {
        Long userNo = currentUserNo(auth, principal, headerUserNo);
        if (userNo == null) return ResponseEntity.status(401).build();
        userWishService.addWish(userNo, productNo);
        return ResponseEntity.ok().build();
    }
}
