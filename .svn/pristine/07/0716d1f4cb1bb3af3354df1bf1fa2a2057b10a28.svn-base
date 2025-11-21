package kr.or.ddit.user.drugcheck.controller;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import jakarta.servlet.http.HttpServletRequest;
import kr.or.ddit.ServiceResult;
import kr.or.ddit.security.util.TokenProvider;
import kr.or.ddit.user.drugcheck.service.IDrugCheckService;
import kr.or.ddit.vo.DrugCheckVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.UserIntrcSearchHistVO;
import lombok.extern.slf4j.Slf4j;
import retrofit2.http.GET;

@Slf4j
@RestController
@RequestMapping("/api/react")
@CrossOrigin("*")
public class DrugCheckController {
	
	@Autowired
	private IDrugCheckService iDrugCheckService;
	
	@Autowired
	private TokenProvider tokenProvider;
	
	// 약품 상호작용 의약품 검색 리스트 가져오기
	@GetMapping("/drugCheckList")
	public List<PrductVO> drugList(@RequestParam("searchWord") String searchWord){
		log.info("drugList 실행--------");
		log.info("searchWord : " + searchWord);
		
		List<PrductVO> prductVOList = iDrugCheckService.selectDrugList(searchWord);
		
		log.info("prductVOList : " + prductVOList);
		
		return prductVOList;
	}
	
	// 의약품 상호작용 검사
	@GetMapping("/drugCheckCompare")
	public DrugCheckVO drugCheckCompare(
			@RequestParam Map<String, String> drugCheck
			) {
		log.info("drugCheck : " + drugCheck.get("drugCheck1") + " , " + drugCheck.get("drugCheck2"));
		
		DrugCheckVO drugCheckVO = iDrugCheckService.drugCheckCompare(drugCheck);
		
		log.info("drugCheckVO : " + drugCheckVO);
		
		return drugCheckVO;
	}
	
	// 회원일 경우에 상호작용 검색 이력 저장
	@PostMapping("/drugCheckHist")
	public ResponseEntity<Map<String, Object>> drugCheckHist(
			@RequestBody Map<String, Object> drugCheckHistVO,
			@RequestHeader(value = "Authorization", required = false) String auth){
		log.info("drugCheckHistVO : " + drugCheckHistVO.get("drugCheck1") + " , " + drugCheckHistVO.get("drugCheck2"));
		log.info("auth : " + auth);
		ServiceResult result = null;
		
		String token = "";
		
		if(auth != null && auth.startsWith("Bearer ")) {
			token = auth.substring(7);
		}else {
			result = ServiceResult.FAILED;
			Map<String, Object> param = new HashMap<>();
			param.put("status", result.toString());
			return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
		}
		
		int userNo = tokenProvider.getUserNo(token);
		log.info("userNo : " + userNo);
		
		
		if(userNo > 0) {
			drugCheckHistVO.put("userNo", userNo);
			
			result = iDrugCheckService.insertDrugCheckHist(drugCheckHistVO);
		}else {
			result = ServiceResult.FAILED;
		}
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
	
	// 사용자의 상호작용 검색 이력 가져오기
	@GetMapping("/drugCheckHistList")
	public List<UserIntrcSearchHistVO> drugCheckHistList(
			@RequestHeader("Authorization") String auth
			){
		log.info("auth : " + auth);
		
		List<UserIntrcSearchHistVO> userIntrcSearchHistVOList = new ArrayList<>();
		
		String token = "";
		if(auth != null && auth.startsWith("Bearer ")) {
			token = auth.substring(7);
		}else {
			return userIntrcSearchHistVOList;
		}
		
		int userNo = tokenProvider.getUserNo(token);
		log.info("userNo : " + userNo);
		
		userIntrcSearchHistVOList = iDrugCheckService.selectDrugCheckHistList(userNo);
		log.info("userIntrcSearchHistVOList : " + userIntrcSearchHistVOList);
		
		return userIntrcSearchHistVOList;
	}
	
	// 상호작용 검사 이력 번호를 기반으로 이력에 대한 데이터 가져오기
	@GetMapping("/drugCheckData")
	public UserIntrcSearchHistVO drugCheckData(@RequestParam("userIntrcSearchHistNo") int userIntrcSearchHistNo) {
		
		log.info("userIntrcSearchHistNo : " + userIntrcSearchHistNo);
		
		UserIntrcSearchHistVO userIntrcSearchHistVO = iDrugCheckService.selectDrugCheckData(userIntrcSearchHistNo);
		
		return userIntrcSearchHistVO;
	}
	
	
}
