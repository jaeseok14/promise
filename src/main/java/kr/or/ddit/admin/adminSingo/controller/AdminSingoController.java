package kr.or.ddit.admin.adminSingo.controller;

import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import kr.or.ddit.admin.adminSingo.service.ISingoService;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.SingoVO;
import lombok.extern.slf4j.Slf4j;


@Slf4j
@Controller
@RequestMapping("/admin")
public class AdminSingoController {
	
	@Autowired
	private ISingoService adminSingoService;
	

	//신고 목록 페이지
	@GetMapping("/singoList")
	public String singo_list(
		@RequestParam(name="page", required = false, defaultValue = "1")int currentPage,
		@RequestParam(required = false, defaultValue = "all")String searchType,
		@RequestParam(required = false)String searchWord,	
		@RequestParam(name ="sttemntTy", required = false, defaultValue = "0") String sttemntTy,
		@RequestParam(name = "sttemntResn", required = false)String sttemntResn,
			Model model) {
			
		//신고 목록 가져오기
		PaginationInfoVO<SingoVO> paginationInfoVO = new PaginationInfoVO<>();
		
		// 하위 분류 필터링 로직 추가 (추가된 코드)
		if (StringUtils.isNotBlank(sttemntResn) && !"전체".equals(sttemntResn)) {

		paginationInfoVO.setSttemntResn(sttemntResn);

		}
		
		//검색 및 분류 선택 시, 단 전체를 선택하지 않고 다른 분류를 선택했을 때 해당
		if (!"0".equals(sttemntTy) || StringUtils.isBlank(sttemntTy)) {
		    paginationInfoVO.setSttemntTy(sttemntTy);
		  
		}
		

		//검색을 했을 때 
		if(StringUtils.isNotBlank(searchWord)) {
			paginationInfoVO.setSearchWord(searchWord);
			paginationInfoVO.setSearchType(searchType);
		
		
			
		model.addAttribute("searchWord", searchWord);
		model.addAttribute("searchType", searchType);
		
		}
		
		// 현재 페이지 세팅
		paginationInfoVO.setCurrentPage(currentPage);
		
		//총 게시글 수 가져오기
		int totalRecord = adminSingoService.selectSttmentCount(paginationInfoVO);
		paginationInfoVO.setTotalRecord(totalRecord);
		
		//데이터들을 dataList에 한 곳에 모아두기
		List<SingoVO> dataList = adminSingoService.selectSttmentList(paginationInfoVO);
		//데이터들을 꺼내기
		paginationInfoVO.setDataList(dataList);
		model.addAttribute("paginationInfoVO", paginationInfoVO);
		
		
		//분류 카테고리 목록
		//신고 분류 
		List<SingoVO> singoList = adminSingoService.selecteSingo();
		model.addAttribute("singoList", singoList);
		model.addAttribute("selectedsttemtTy", sttemntTy);

	    
		
		// 신고 분류(sttemntTy)에 따라 해당 신고 사유(타입) 목록을 가져옴
		if ("약국".equals(sttemntTy)) {
		// 약국 신고 사유 목록을 가져오는 서비스 메소드 호출
		List<String> pharmacyReasons = adminSingoService.selectPharmacyReasons();
		model.addAttribute("reasons", pharmacyReasons);
		
		} else if ("리뷰".equals(sttemntTy)) {
		// 리뷰 신고 사유 목록을 가져오는 서비스 메소드 호출
		List<String> reviewReasons = adminSingoService.selectReviewReasons();
		model.addAttribute("reasons", reviewReasons);
		}
			
		model.addAttribute("activeMenu","singo");
		return "admin/singo/singo_list";
		}
	}
