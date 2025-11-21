package kr.or.ddit.admin.adminOrdering.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.websocket.server.PathParam;
import kr.or.ddit.admin.adminOrdering.service.IAdminOrderingService;
import kr.or.ddit.vo.BcncOrderVO;
import kr.or.ddit.vo.BcncVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/admin")
public class AdminOrderingViewController {
	
	@Autowired
	private IAdminOrderingService iAdminOrderingService;
	
	@GetMapping("/orderingList")
	public String orderingList(Model model) {
		model.addAttribute("activeMenu","ordering");
		return "admin/ordering/ordering_list";
	}
	
	@GetMapping("/orderingDetail/{bcncOrderNo}")
	public String orderingDetail(
			@PathVariable int bcncOrderNo,
			Model model) {
		BcncOrderVO bcncOrderVO = iAdminOrderingService.getBcncOrderVO(bcncOrderNo);
		model.addAttribute("bcncOrderVO",bcncOrderVO);
		model.addAttribute("activeMenu","ordering");
		return "admin/ordering/ordering_detail";
	}
}
