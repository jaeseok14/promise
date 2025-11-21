package kr.or.ddit.pharmacist.pharmOrdering.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.exception.InvalidPaymentException;
import kr.or.ddit.pharmacist.pharmOrdering.service.IPharmOrderingService;
import kr.or.ddit.vo.BcncOrderVO;
import kr.or.ddit.vo.PrductVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@RequestMapping("/pharmacist/ordering/api")
public class PharmOrderingWriteApiController {

	@Autowired
	private IPharmOrderingService iPharmOrderingService;

	@GetMapping("/prducts")
	public Map<String, Object> pharmGetPrductList(@RequestParam String prductNm) {
		Map<String, Object> result = new HashMap<>();
		// 파라미터 조회
		// 파라미터 검증
		if (!prductNm.isBlank()) {
			// 서비스 요청
			List<PrductVO> dataList = iPharmOrderingService.getPrductList(prductNm);

			if (dataList != null && dataList.size() > 0) {
				result.put("dataList", dataList);
				result.put("HttpStatus", "OK");
			} else {
				result.put("HttpStatus", "BAD_REQUEST");
			}
		} else {
			result.put("HttpStatus", "BAD_REQUEST");
		}
		// 결과 반환
		return result;
	}

	@PostMapping("/ordering")
	public Map<String, Object> pharmInsertOrdering(@RequestBody BcncOrderVO bcncOrderVO) {
		Map<String, Object> result = new HashMap<>();
		// 파라미터 조회
		// 파라미터 검증
		// 서비스 요청
		if (bcncOrderVO != null) {
			Map<String, Object> serviceResult = iPharmOrderingService.insertOrdering(bcncOrderVO);
			result.putAll(serviceResult);
		} else {
			throw new InvalidPaymentException("클라이언트로부터 전달된 데이터가 존재하지 않습니다.");
		}
		// 결과 반환
		return result;
	}
}
