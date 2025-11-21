package kr.or.ddit.security.controller;

import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import kr.or.ddit.ServiceResult;
import kr.or.ddit.security.service.JWTMemberService;
import kr.or.ddit.security.util.TokenProvider;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.util.ParamMap;
import lombok.extern.slf4j.Slf4j;

@RestController
@CrossOrigin(origins="*")
@Slf4j
@RequestMapping("/api/react")
public class UserLoginContoller {
	
	@Autowired
	private JWTMemberService service;
	
	@Autowired
	private TokenProvider provider;
	
	@PostMapping("/checkId")
	public ResponseEntity<String> checkId(@RequestBody Map<String, String> param,HttpServletRequest request){
		log.info("checkId->id : " + param.get("memId"));
		String memId=param.get("memId");
		ServiceResult result=service.checkId(memId);
		return ResponseEntity.status(HttpStatus.OK).body(result.toString());
	}
	
    @PostMapping("/signup")
    public ResponseEntity<String> signup(@RequestBody Member m) {
        String ty = m.getUserTy() == null ? "" : m.getUserTy().trim().toUpperCase();

        if ("USER".equals(ty)) {
            service.signupUser(m);
            return ResponseEntity.ok("OK");
        }
        if ("PHARM".equals(ty)) {
            service.signupPharm(m);
            return ResponseEntity.ok("OK");
        }
        return ResponseEntity.badRequest().body("userTy는 USER 또는 PHARM 이어야 합니다.");
    }
	
	@PostMapping("/signin")
	public ResponseEntity<String> signin(@RequestBody Member memberVO) {
	    log.info("signin->member : " + memberVO.toString());
	    String token = service.signin(memberVO);
	    return ResponseEntity.status(HttpStatus.OK).body(token);
	}

	
	@PostMapping("/AmILogin")
	public ResponseEntity<String> amILogin(HttpServletRequest request) {
	    String auth = request.getHeader("Authorization");
	    if (auth == null || !auth.startsWith("Bearer ")) {
	        return ResponseEntity.ok("FALSE"); // OK만 통과, 나머지는 전부 FALSE
	    }
	    
	    String token = auth.substring(7);
	    try {
	        Claims claims = Jwts.parser()
	                .setSigningKey("springboot2".getBytes(StandardCharsets.UTF_8))
	                .parseClaimsJws(token)
	                .getBody();

	        Integer userNo = claims.get("userNo", Integer.class);
	        log.info("AmILogin OK - userNo={}", userNo);

	        return ResponseEntity.ok("OK");
	    } catch (Exception e) {
	        log.warn("AmILogin invalid token: {}", e.toString());
	        return ResponseEntity.ok("FALSE");
	    }
	}
	
	@PostMapping("/findId")
	public ResponseEntity<List<String>> findId(@RequestBody Member m,@RequestParam(name="mode",required = false) String quiryString) {
		
		log.debug("quiryString::::::::::{}",quiryString);
		
	    List<String> result = service.findid(m);
	    return ResponseEntity.ok(result); // Content-Type: application/json, Body: ["abc123"]
	}
    
    
	// UserLoginContoller.java (메서드명/매핑 유지)
	@PostMapping("/findPassword")
	public ResponseEntity<String> findPassword(@RequestBody Member m) {
	    String result = service.findPassword(m);
	    if ("OK".equals(result)) {
	        return ResponseEntity.ok("OK");
	    } else if ("NO_MATCH".equals(result)) {
	        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("NO_MATCH");
	    } else {
	        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("ERROR");
	    }
	}
	
	@GetMapping("/getUserInfo")
	public Map<String, Object> getUserInfo(HttpServletRequest request){
		Map<String, Object> result = new HashMap<>();
		// 토큰 정보에서 userNo 추출
		String auth = request.getHeader("Authorization");
		String token = auth.substring(7);
		try {
			Claims claims = Jwts.parser().setSigningKey("springboot2".getBytes(StandardCharsets.UTF_8))
					.parseClaimsJws(token).getBody();

			Integer userNo = claims.get("userNo", Integer.class);
			
			Member userInfo = service.getUserInfo(userNo);
			
			if (userInfo != null) {
				result.put("status", "success");
				result.put("userInfo", userInfo);
			} else {
				result.put("status", "failed");
				result.put("error", "NoDataFoundException");
				result.put("message", "회원정보가 없습니다. 관리자에게 문의하세요.");
			}

			return result;
		} catch (Exception e) {
			log.warn("AmILogin invalid token: {}", e.toString());
			result.put("status", "failed");
			result.put("error", "NoDataFoundException");
			result.put("message", "회원정보가 없습니다. 관리자에게 문의하세요.");
			
			return result;
		}
	}
//	@CrossOrigin(origins="http://localhost:5173")
	@PutMapping("/updateUserInfo")
	public Map<String, Object> updateUserInfo(
			@RequestBody Map<String,Object> param
			, HttpServletRequest request){
		Map<String, Object> result = new HashMap<>();
		ParamMap paramMap = ParamMap.init(param);
		int paramUserNo = paramMap.getInteger("userNo");
		// 토큰 정보에서 userNo 추출
		String auth = request.getHeader("Authorization");
		String token = auth.substring(7);
		try {
			Claims claims = Jwts.parser().setSigningKey("springboot2".getBytes(StandardCharsets.UTF_8))
					.parseClaimsJws(token).getBody();

			Integer userNo = claims.get("userNo", Integer.class);
			// 로그인 정보 토큰 정보 비교
			if(userNo != paramUserNo) {
				result.put("status", "failed");
				result.put("error", "BAD_REQUEST");
				result.put("message", "로그인 정보와 토큰 정보가 다릅니다. 관리자에게 문의하세요.");
				
				return result;
			}
			List<String> nullKeys = paramMap.getNullKeys();
			if(!nullKeys.isEmpty()) {
				String nullKeyNames = String.join(", ", nullKeys);
				result.put("status", "failed");
				result.put("error", "BAD_REQUEST");
				result.put("message", "다음 항목이 null 입니다:	"+nullKeyNames);
			}
			// 서비스 호출
			int status = service.updateUserInfo(paramMap);
			
			if (status > 0) {
				result.put("status", "success");
			} else {
				result.put("status", "failed");
				result.put("error", "NoDataFoundException");
				result.put("message", "회원정보가 없습니다. 관리자에게 문의하세요.");
			}
		} catch (Exception e) {
			result.put("status", "failed");
			result.put("error", "NoDataFoundException");
			result.put("message", "회원정보가 없습니다. 관리자에게 문의하세요.");
		}
		return result;
	}
	@PutMapping("/checkPassword")
	public Map<String, Object> checkPassword(
			@RequestBody Map<String,Object> param
			, HttpServletRequest request){
		Map<String, Object> result = new HashMap<>();
		ParamMap paramMap = ParamMap.init(param);
		int paramUserNo = paramMap.getInteger("userNo");
		// 토큰 정보에서 userNo 추출
		String auth = request.getHeader("Authorization");
		String token = auth.substring(7);
		try {
			Claims claims = Jwts.parser().setSigningKey("springboot2".getBytes(StandardCharsets.UTF_8))
					.parseClaimsJws(token).getBody();
			
			Integer userNo = claims.get("userNo", Integer.class);
			// 로그인 정보 토큰 정보 비교
			if(userNo != paramUserNo) {
				result.put("status", "failed");
				result.put("error", "BAD_REQUEST");
				result.put("message", "로그인 정보와 토큰 정보가 다릅니다. 관리자에게 문의하세요.");
				
				return result;
			}
			List<String> nullKeys = paramMap.getNullKeys();
			if(!nullKeys.isEmpty()) {
				String nullKeyNames = String.join(", ", nullKeys);
				result.put("status", "failed");
				result.put("error", "BAD_REQUEST");
				result.put("message", "다음 항목이 null 입니다:	"+nullKeyNames);
			}
			// 서비스 호출
			int status = service.checkPassword(paramMap);
			
			if (status > 0) {
				result.put("status", "success");
			} else {
				result.put("status", "failed");
				result.put("error", "NoDataFoundException");
				result.put("message", "회원정보가 일치하지 않습니다. 관리자에게 문의하세요.");
			}
		} catch (Exception e) {
			result.put("status", "failed");
			result.put("error", "NoDataFoundException");
			result.put("message", "회원정보가 없습니다. 관리자에게 문의하세요.");
		}
		return result;
	}
	@PutMapping("/deactiveAccount")
	public Map<String, Object> deactiveAccount(
			@RequestBody Map<String,Object> param
			, HttpServletRequest request){
		Map<String, Object> result = new HashMap<>();
		ParamMap paramMap = ParamMap.init(param);
		int paramUserNo = paramMap.getInteger("userNo");
		// 토큰 정보에서 userNo 추출
		String auth = request.getHeader("Authorization");
		String token = auth.substring(7);
		try {
			Claims claims = Jwts.parser().setSigningKey("springboot2".getBytes(StandardCharsets.UTF_8))
					.parseClaimsJws(token).getBody();
			
			Integer userNo = claims.get("userNo", Integer.class);
			// 로그인 정보 토큰 정보 비교
			if(userNo != paramUserNo) {
				result.put("status", "failed");
				result.put("error", "BAD_REQUEST");
				result.put("message", "로그인 정보와 토큰 정보가 다릅니다. 관리자에게 문의하세요.");
				
				return result;
			}
			List<String> nullKeys = paramMap.getNullKeys();
			if(!nullKeys.isEmpty()) {
				String nullKeyNames = String.join(", ", nullKeys);
				result.put("status", "failed");
				result.put("error", "BAD_REQUEST");
				result.put("message", "다음 항목이 null 입니다:	"+nullKeyNames);
			}
			// 서비스 호출
			int status = service.deactiveAccount(paramMap);
			
			if (status > 0) {
				result.put("status", "success");
			} else {
				result.put("status", "failed");
				result.put("error", "NoDataFoundException");
				result.put("message", "회원정보가 일치하지 않습니다. 관리자에게 문의하세요.");
			}
		} catch (Exception e) {
			result.put("status", "failed");
			result.put("error", "NoDataFoundException");
			result.put("message", "회원정보가 없습니다. 관리자에게 문의하세요.");
		}
		return result;
	}
}
