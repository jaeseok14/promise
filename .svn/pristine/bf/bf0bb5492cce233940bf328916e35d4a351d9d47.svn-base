package kr.or.ddit.admin.adminHome.controller;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.servlet.http.HttpSession;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import lombok.extern.slf4j.Slf4j;

@Controller
@Slf4j
@RequestMapping("/admin")
public class HomeController {

  @GetMapping("/home")
  public String home(Model model,HttpSession session,@AuthenticationPrincipal CustomUser user) {
	  System.out.println(user + "00000022200");
	  System.out.println(user.getMember().getUserNo() + " userno0000000");
    Member memberVO=((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember();
    session.setAttribute("adminMemberVO",memberVO);
    model.addAttribute("activeMenu","home");
    model.addAttribute("userNo",user.getMember().getUserNo());
    return "admin/home/home";
  }
}
