package kr.or.ddit.admin.adminBcncMap.controller;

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
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminBcncMap.service.IAdminBcncMapService;
import kr.or.ddit.vo.BcncVO;
import lombok.extern.slf4j.Slf4j;
import retrofit2.http.POST;

//@Slf4j
@Controller
@RequestMapping("/admin")
public class AdminBcncMapController {

	@Autowired
	private IAdminBcncMapService iAdminBcncMapService;
	
	// 약국지도 페이지로 이동하는 요청
	@GetMapping("/map")
	public String map(Model model) {
		model.addAttribute("activeMenu", "map");
		return "admin/map/map";
	}

	// 지도에 마커로 표현하기 위한 약국의 위도와 경도를 가져오기
	@ResponseBody
	@GetMapping("/mapData")
	public List<BcncVO> mapData(@RequestParam(required = false, name = "bcncNo") String bcncNo) {

		List<BcncVO> bcntVOList = iAdminBcncMapService.selectBcncMapData(bcncNo);
		
		return bcntVOList;
	}

	// 지도에 마커에 해당하는 데이터를 가져오기
	@ResponseBody
	@GetMapping("/bcncDetailData")
	public BcncVO bcncData(BcncVO bcncVO){
//		log.debug("bcncVO : " + bcncVO);
		
		// 지도에서 마커를 클릭시 해당하는 약국의 기본 내용을 보여주기 위한 데이터를 가져오기
		BcncVO bcncData = iAdminBcncMapService.selectBcncData(bcncVO);
		
//		log.debug("bcncData : " + bcncData);
		return bcncData;
	}
	
	// 지도 출력여부 반영하기
	@ResponseBody
	@PostMapping("/bcncMapYn")
	public ResponseEntity<Map<String, Object>> bcncMapYn(@RequestBody Map<String, Object> req){
		ServiceResult result = ServiceResult.OK;
		
//		log.debug("bcncNo : " + req.get("bcncNo"));
//		log.debug("mapYnFlag : " + req.get("mapYnFlag"));
		
		result = iAdminBcncMapService.updateBcncMapYn(req);
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
	
	// 거래처 코드로 지도 검색
	@ResponseBody
	@GetMapping("/bcncMapSearch")
	public BcncVO bcncMapSearch(BcncVO bcncVO) {
		
		bcncVO = iAdminBcncMapService.bcncMapSearch(bcncVO);
		
		return bcncVO;
	}
	 
}
