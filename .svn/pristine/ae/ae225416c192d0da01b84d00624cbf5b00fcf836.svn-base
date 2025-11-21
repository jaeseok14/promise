// UserDrugSearchController.java
package kr.or.ddit.user.userDrugSearch.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.user.userDrugSearch.service.IUserDrugSearchService;
import kr.or.ddit.vo.PrductVO;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@RestController
@RequestMapping("/api/react/drugs")
@CrossOrigin("*")
@Slf4j
public class UserDrugSearchController {
		
	@Autowired
	private IUserDrugSearchService service;
	
	  // q 없이 호출하면: 의약품 전체
    // field: all(기본), name, efcy, kwrd
	@GetMapping("/search")
	public ResponseEntity<List<PrductVO>> search(
	    @RequestParam(value="q", required=false) String q,
	    @RequestParam(value="field", required=false, defaultValue="all") String field,
	    @AuthenticationPrincipal CustomUser principal
	) {
	    log.info("check {}" , principal);
		Integer userNo = (principal != null) ? principal.getMember().getUserNo() : null;
	    
	    List<PrductVO> list = service.search(q, field, userNo);
	    return ResponseEntity.ok(list);
	}

}
