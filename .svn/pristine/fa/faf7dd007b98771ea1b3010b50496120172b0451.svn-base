package kr.or.ddit.admin.adminClManagement.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminClManagement.service.IAdminClManagementService;
import kr.or.ddit.vo.ClManagementVO;
import lombok.extern.slf4j.Slf4j;

// 분류관리 컨트롤러

@Slf4j
@Controller
@RequestMapping("/admin")
public class AdminClManagement {
	
	@Autowired
	private IAdminClManagementService service;
	
	@GetMapping("/division")
	public String division(Model model) {
		model.addAttribute("activeMenu", "division");
		return "admin/division/division";
	}

	// 분류관리 데이터 가져오는 메서드
	@ResponseBody
	@GetMapping("/divisionData")
	public ClManagementVO drugListData(ClManagementVO clManagementVO) {

		log.info("lclas : " + clManagementVO.getLclasNm());
		
		clManagementVO = service.selectPrductSList(clManagementVO);
		
		return clManagementVO;
	}
	
	// 분류관리에서 소분류 번호로 소분류 삭제하기
	@ResponseBody
	@PostMapping("/divisionDel")
	public ResponseEntity<Map<String, Object>> divisionDel(ClManagementVO clManagementVO){
		ServiceResult result = null;
		
		log.info("삭제 리스트 : " + clManagementVO.getSclasDel());
		
		String[] sclasDelList = clManagementVO.getSclasDel().split(",");
		
		result = service.deleteSclasDel(sclasDelList);
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
	
	// 분류관리에서 소분류 이름으로 소분류 추가하기
	@ResponseBody
	@PostMapping("/divisionAdd")
	public ResponseEntity<Map<String, Object>> divisionAdd(@RequestBody ClManagementVO clManagementVO){
		ServiceResult result = null;
		
		log.info("추가할 소분류 이름 : " + clManagementVO.getSclasAddNm());
		log.info("추가할 중분류 이름 : " + clManagementVO.getAddMlsfcNm());
		
		result = service.insertSclasAdd(clManagementVO);
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
	
	// 분류관리에서 중분류 이름으로 중분류 추가하기
		@ResponseBody
		@PostMapping("/mlsfcAdd")
		public ResponseEntity<Map<String, Object>> mlsfcAdd(@RequestBody ClManagementVO clManagementVO){
			ServiceResult result = null;
			
			log.info("추가할 중분류 이름 : " + clManagementVO.getAddMlsfcNm());
			log.info("대분류 이름 : " + clManagementVO.getLclasNm());
			
			result = service.insertMlsfcAdd(clManagementVO);
						
			Map<String, Object> param = new HashMap<>();
			param.put("status", result.toString());
			
			return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
		}
}
