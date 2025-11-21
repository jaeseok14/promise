package kr.or.ddit.pharmacist.pharmMypage.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
// 형 프로젝트 보안 유저 객체에 맞춰 import 맞추기!
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.pharmacist.pharmMypage.service.IPharmMyPageService;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.vo.MemberVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/pharmacist/mypage")
public class PharmMyPageController {

	@Autowired
    private IPharmMyPageService service;
    
    

	@GetMapping
	public String mypage(Model model, @AuthenticationPrincipal CustomUser user) {
	    if (user == null) return "redirect:/login";

	    int userNo = user.getMember().getUserNo();

	    MemberVO me = service.getMyInfo(userNo);
	    // header.jsp에서 쓰는 bcncVO (약국명/포인트 등)
	    MemberVO headerVO = service.getPharmDetailByUserNo(userNo); // ← 헤더용만 추가

	    model.addAttribute("activeMenu", "mypage");
	    model.addAttribute("member", me);
	    model.addAttribute("bcncVO", headerVO); // 헤더에서 ${bcncVO.*}로 사용

	    return "pharmacist/myPage/mypage";
	}


    /** 내 정보 저장 */
    @PostMapping("/save")
    @ResponseBody
    public ResponseEntity<?> save(@RequestBody MemberVO payload,
                                  @AuthenticationPrincipal CustomUser user) {
        if (user == null) return ResponseEntity.status(401).build();

        payload.setUserNo(user.getMember().getUserNo());
        service.updateMyInfo(payload);
        return ResponseEntity.ok("{\"result\":\"OK\"}");
    }

 
   
}
