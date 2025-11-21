package kr.or.ddit.security.controller;

import java.util.Iterator;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
public class CommonController {
	
	@GetMapping("/accessError")
	public String accessDenided(
			Authentication auth,Model model
			) {
		log.info("## CommonController: accessDenied() 실행...!");
		log.info("## Authentication 정보----------------------");
		if(auth !=null) {
			log.info("auth.toString()::::"+auth.toString());
		}
		
		model.addAttribute("msg","접근 불가");
		  if (auth != null) {
		        var roles = auth.getAuthorities()
		                        .stream()
		                        .map(GrantedAuthority::getAuthority)
		                        .toList();

		        var roleNames = roles.stream()
		                             .map(r -> r.startsWith("ROLE_") ? r.substring(5) : r)
		                             .toList();

		        model.addAttribute("roleNames", roleNames);
		    }
		return "admin/login/accessError";
	}
}

