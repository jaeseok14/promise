package kr.or.ddit.user.userInfo.controller;

import kr.or.ddit.security.util.TokenProvider;
import kr.or.ddit.user.userInfo.service.UserInfoService;
import kr.or.ddit.user.userInfo.vo.UserSimpleVO;
import kr.or.ddit.user.userInfo.vo.UserAdresVO;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@CrossOrigin("*")
@RestController
@RequestMapping("/api/react/user")
@RequiredArgsConstructor
public class UserInfoController {

    private final UserInfoService userInfoService;
    private final TokenProvider tokenProvider;

    /** Authorization: Bearer xxx 에서 순수 토큰만 추출 */
    private String resolveToken(String authHeader) {
        if (authHeader == null) return null;
        String s = authHeader.trim();
        if (s.startsWith("Bearer ")) return s.substring(7);
        if (s.startsWith("Bearer"))  return s.substring(6).trim();
        return s;
    }

    /** 헤더에서 userNo 추출 (없으면 401) */
    private Long requireUserNo(String authHeader) {
        String token = resolveToken(authHeader);
        if (token == null || token.isEmpty() || !tokenProvider.validToken(token)) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "LOGIN_REQUIRED");
        }
        Integer no = tokenProvider.getUserNo(token);
        if (no == null) throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "LOGIN_REQUIRED");
        return no.longValue();
    }

    // 로그인 사용자 정보
    @GetMapping("/me")
    public UserSimpleVO me(@RequestHeader(value = "Authorization", required = false) String authHeader) {
        Long userNo = requireUserNo(authHeader);
        UserSimpleVO me = userInfoService.getMe(userNo);
        if (me == null) throw new ResponseStatusException(HttpStatus.NOT_FOUND, "USER_NOT_FOUND");
        return me;
    }

    // 선택된 배송지 (없으면 404 → 프론트가 /address/fallback 호출)
    @GetMapping("/address/selected")
    public UserAdresVO selected(@RequestHeader(value = "Authorization", required = false) String authHeader) {
        Long userNo = requireUserNo(authHeader);
        UserAdresVO a = userInfoService.getSelectedAddress(userNo);
        if (a == null) throw new ResponseStatusException(HttpStatus.NOT_FOUND, "NO_SELECTED_ADDRESS");
        return a;
    }

    // fallback: 주소록 있으면 최근 1건, 없으면 MBER 값을 조립해서 반환
    @GetMapping("/address/fallback")
    public UserAdresVO fallback(@RequestHeader(value = "Authorization", required = false) String authHeader) {
        Long userNo = requireUserNo(authHeader);
        UserAdresVO a = userInfoService.getFallbackAddress(userNo);
        if (a == null) throw new ResponseStatusException(HttpStatus.NOT_FOUND, "ADDRESS_NOT_FOUND");
        return a;
    }
}
