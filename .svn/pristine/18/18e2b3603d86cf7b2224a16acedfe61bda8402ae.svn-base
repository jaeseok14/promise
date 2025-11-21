 package kr.or.ddit.pharmacist.pharmPoint.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.pharmacist.pharmPoint.service.IPharmPointService;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.vo.BcncVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/pharmacist/pharmpoint")
public class PharmPointController {
	
    @Autowired
    private IPharmPointService iPharmPointService;
    
    @Autowired
    private IPharmHomeService iPharmHomeService;


    @GetMapping({"/point", "/point/success", "/point/fail"})
    public String pharmPoint(Model model,
    		@AuthenticationPrincipal CustomUser authentication) {
    	log.info("-----------------------"+authentication.getMember());
    	Member member = authentication.getMember();
    	log.debug("-----------------------"+member.toString());
		int userNo = member.getUserNo();
		
    	BcncVO bcncVO = iPharmHomeService.getBcncVO(userNo);
        int point = iPharmPointService.getCurrentPoint(userNo);
    	
       // model.addAttribute("activeMenu","ordering");
        model.addAttribute("bcncVO", bcncVO);
        model.addAttribute("point", point); 
        return "pharmacist/point/point";
    }
    
    
    

}
