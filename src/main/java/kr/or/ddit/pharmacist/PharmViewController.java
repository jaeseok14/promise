package kr.or.ddit.pharmacist;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.vo.BcncVO;

@Controller
@RequestMapping("/pharmacist")
public class PharmViewController {

	@Autowired
	private IPharmHomeService iPharmHomeService;

	
	
}
