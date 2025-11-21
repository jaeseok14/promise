package kr.or.ddit.user.mypage.controller;

import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.user.mypage.service.IUserMyPageService;
	
@RestController
@RequestMapping("/api/react")
@CrossOrigin("*")
public class UserMypageController {

	@Autowired
	private IUserMyPageService service;
	
	@GetMapping("/getNameNumber")
	public Map<String, Object> getNameNumber(@AuthenticationPrincipal CustomUser user){
		return service.getNameNumber(user.getMember().getUserNo()); 
	}
}
