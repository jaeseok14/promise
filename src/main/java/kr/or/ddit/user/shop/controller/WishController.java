package kr.or.ddit.user.shop.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.user.shop.service.WishService;

/**
 * JWT 기반(커스텀 Security 필터)으로 인증된 사용자만 접근.
 * Authentication의 principal = CustomUser 이고, 그 안의 member.userNo 를 SpEL로 바로 주입받는다.
 */
@RestController
@RequestMapping("/api/react/wish")
@RequiredArgsConstructor
@CrossOrigin("*")
public class WishController {

    private final WishService wishService;

    // 요청 바디 DTO (필요한 필드만)
    public static record WishReq(Long prductNo) {}

    @PostMapping
    @PreAuthorize("isAuthenticated()")
    @ResponseStatus(HttpStatus.OK)
    public void add(@RequestBody WishReq body,
                    @AuthenticationPrincipal(expression = "member.userNo") Number userNo) {
        // Number -> long 으로 통일 (DB NUMBER(9,0) 대응: Integer/Long 모두 수용)
        wishService.addWish(userNo.longValue(), body.prductNo());
    }

    @DeleteMapping
    @PreAuthorize("isAuthenticated()")
    @ResponseStatus(HttpStatus.OK)
    public void remove(@RequestBody WishReq body,
                       @AuthenticationPrincipal(expression = "member.userNo") Number userNo) {
        wishService.removeWish(userNo.longValue(), body.prductNo());
    }
}
