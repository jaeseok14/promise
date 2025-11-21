package kr.or.ddit.admin.adminDelivery.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;

import kr.or.ddit.admin.adminDelivery.service.IAdminDeliveryService;
import kr.or.ddit.util.ParamMap;

@Controller
@RequestMapping("/admin")
public class adminDeliveryViewController {

	@Autowired
	IAdminDeliveryService iAdminDeliveryService;
	
	@GetMapping("/deliveryList")
	public String deliveryList(Model model) {
		model.addAttribute("activeMenu","delivery");
		return "admin/delivery/delivery_list";
	}
	
	@GetMapping("/deliveryDetail/{dlivyNo}")
	public String deliveryDetail(
			@PathVariable int dlivyNo
			, Model model) throws JsonProcessingException {
		// 상세화면 데이터 담은 Map<String,Object>
		ParamMap param = iAdminDeliveryService.getDlivyVO(dlivyNo);
		model.addAttribute("data",param);
		model.addAttribute("activeMenu","delivery");
		return "admin/delivery/delivery_detail";
	}
}
