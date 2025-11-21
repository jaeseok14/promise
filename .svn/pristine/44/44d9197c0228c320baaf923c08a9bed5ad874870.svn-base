package kr.or.ddit.admin.adminStorage.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import kr.or.ddit.admin.adminStorage.service.IAdminStorageService;
import kr.or.ddit.vo.WrhousVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/admin")
public class AdminStorageViewController {
	
	@Autowired
	private IAdminStorageService storageService;
	
	@GetMapping("/storageList")
	public String storageList(Model model) {
		model.addAttribute("activeMenu","storage");
		return "admin/storage/storage_list";
	}
	
	@GetMapping("/storageDetail/{wrhousNo}")
	public String storageDetail(
			@PathVariable int wrhousNo,
			Model model,
			RedirectAttributes ra) {
		WrhousVO storage = storageService.getStorage(wrhousNo);
		if(storage == null) {
			ra.addFlashAttribute("errMsg","해당 창고 상세 정보를 조회할 수 없습니다.\n관리자에게 문의하세요.");
			return "redirect:/admin/storageList";
		}
		model.addAttribute("storage",storage);
		model.addAttribute("activeMenu","storage");
		return "admin/storage/storage_detail";
	}
}
