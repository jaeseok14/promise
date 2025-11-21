package kr.or.ddit.admin.adminReviewList.controller;

import java.util.List;

import org.apache.commons.lang3.StringUtils;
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
import kr.or.ddit.admin.adminReviewList.service.AdminReviewService;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.ReviewVO;
import kr.or.ddit.vo.SingoVO;
import lombok.extern.slf4j.Slf4j;


@Slf4j
@Controller
@RequestMapping("/admin")
public class adminReviewListController {
	
	
	@Autowired
	private AdminReviewService adminReviewService;
	
	//리뷰 목록 페이지
	@GetMapping("/reviewList")
	public String review(
		@RequestParam(name="page", required = false, defaultValue = "1")int currentPage,
		@RequestParam(required = false, defaultValue = "all")String searchType,
		@RequestParam(required = false)String searchWord,	
		Model model) {
		
		//리뷰 목록 가져오기
		PaginationInfoVO<ReviewVO> paginationInfoVO = new PaginationInfoVO<>();
		
		//검색을 했을 때
		if(StringUtils.isNotBlank(searchWord)) {
			paginationInfoVO.setSearchType(searchType);
			paginationInfoVO.setSearchWord(searchWord);
			
			model.addAttribute("searchWord", searchWord);
			model.addAttribute("searchWord", searchWord);
		}
		
		paginationInfoVO.setCurrentPage(currentPage);
		
		//총 게시글 가져오기
		int totalRecord = adminReviewService.selectReviewCount(paginationInfoVO);
		paginationInfoVO.setTotalRecord(totalRecord);
		
		//데이터들을 dataList에 한 곳에 모아두기
		List<ReviewVO> dataList = adminReviewService.selectReviewList(paginationInfoVO);
		//데이터들을 꺼내기
		paginationInfoVO.setDataList(dataList);
		model.addAttribute("paginationInfoVO", paginationInfoVO);
		model.addAttribute("activeMenu","review");
		return "admin/review/review_list";
	}
	//삭제
	@PostMapping("/review/delete")
	@ResponseBody // JSON 데이터를 반환하기 위해 추가합니다.
	public ResponseEntity<ServiceResult> deletesReview(@RequestBody ReviewVO reviewVO) {
		ServiceResult result = adminReviewService.deleteReview(reviewVO);
	    return new ResponseEntity<>(result, HttpStatus.OK);
	}
	
	
	@PostMapping("/review/update")
	@ResponseBody
	public String updateConfirm(@RequestBody ReviewVO reviewVO) {
	    log.info("수신된 리뷰 정보: {}", reviewVO);
		int cnt = adminReviewService.updateConfirm(reviewVO);
		return cnt >0? "OK" : "FAILED";
	}

}
