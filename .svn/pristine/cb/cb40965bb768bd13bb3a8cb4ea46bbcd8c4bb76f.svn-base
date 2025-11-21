package kr.or.ddit.admin.adminBoardManagement.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminBoardManagement.service.IAdminBoardManagementService;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PaginationInfoVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/admin")
public class AdminBoardManagementController {
	
	@Autowired
	private IAdminBoardManagementService service;
	
	@GetMapping("/boardList")
	public String boardList(@RequestParam(name = "bbsTy", required = false) String bbsTy, Model model) {
		log.debug("boardList => bbsTy : " + bbsTy);
		
		model.addAttribute("bbsTy", bbsTy);
		model.addAttribute("activeMenu","board");
		return "admin/board/board_list";
	}
	
	// 게시글 데이터 가져오는 메서드
	@ResponseBody
	@GetMapping("/boardListData")
	public PaginationInfoVO boardList(
		@RequestParam(name = "currentPage", defaultValue = "1") int currentPage,
		@RequestParam(defaultValue = "제목") String searchType,
		@RequestParam(required = false) String searchWord,
		@RequestParam(defaultValue = "공지사항(일반)") String bbsTy,
		@RequestParam(required = false) String bbsYn
		){
			
		log.info("currentPage : "+currentPage);
		log.info("searchType : "+searchType);
		log.info("searchWord : "+searchWord);
		log.info("boardType : "+bbsTy);
		log.info("bbsYn : "+bbsYn);
			
		PaginationInfoVO<BoardVO> paInfoVO = new PaginationInfoVO<>();
		paInfoVO.setBbsTy(bbsTy);
		paInfoVO.setBbsYn(bbsYn);
			
		// 검색 기능 추가(키워드가 null이 아닐때)
		if(StringUtils.isNoneBlank(searchWord)) {
			paInfoVO.setSearchType(searchType);
			paInfoVO.setSearchWord(searchWord);
		}
			
		// 현재 페이지 전달 후, start/endRow, start/endPage 설정
		// 데이터에 맞는 페이징을 구하기 위해서
		paInfoVO.setCurrentPage(currentPage);
		int totalRecord = service.selectTotalRecord(paInfoVO);
			
		// 검색 조건에 맞는 의약품 갯수
		int boardNomal = service.selectBoardNomal(paInfoVO);
		int boardMajor = service.selectBoardMajor(paInfoVO);
		int inquiryNomal = service.selectInquiryNomal(paInfoVO);
		int inquiryMajor = service.selectInquiryMajor(paInfoVO);
			
		// 의약품 갯수 저장
		paInfoVO.setBoardNomal(boardNomal);
		paInfoVO.setBoardMajor(boardMajor);
		paInfoVO.setInquiryNomal(inquiryNomal);
		paInfoVO.setInquiryMajor(inquiryMajor);
		log.info( "totalRecord : "+ totalRecord);
			
		// 총 게시글 수 설정, 총 페이지 수 결정
		paInfoVO.setTotalRecord(totalRecord);
			
		// 1페이지에 해당하는 screenSize 만큼의 게시글 목록을 가져온다.
		List<BoardVO> BoardList = service.selectBoardList(paInfoVO);
		paInfoVO.setDataList(BoardList);
					
		log.info( "BoardList : "+ BoardList);
			
		// 데이터 넘기기
		return paInfoVO;
	}
	
	// 게시글 상세정보 데이터 가져오기
	@ResponseBody
	@GetMapping("/boardDetail")
	public BoardVO boardDetail(BoardVO boardVO) {
			
		log.info("boardVO : " + boardVO);
			
		boardVO = service.selectBoardDetail(boardVO);
		
		
		
		log.info("boardVO : " + boardVO);
		return boardVO;
	}
	
	// 공지사항 수정과 1대1문의 답변
	@ResponseBody
	@PostMapping("/boardUpdate")
	public ResponseEntity<Map<String, Object>> boardUpdate(BoardVO boardVO){
		log.info("boardVO" + boardVO);
		ServiceResult result = null;
		
		if(boardVO.getBbsTy().equals("공지사항(일반)") || boardVO.getBbsTy().equals("공지사항(약사)")) {
			result = service.boardUpdate(boardVO);
		}else {
			if(boardVO.getBbsYn().equals("답변대기")) {		
				int answerWrter = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
				boardVO.setAnswerWrter(answerWrter);
				result = service.boardAnswer(boardVO);
			}else {
				result = service.boardUpdateAnswer(boardVO);
			}
		}
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
	
	// 공지사항 작성
	@ResponseBody
	@PostMapping("/boardInsert")
	public ResponseEntity<Map<String, Object>> boardInsert(BoardVO boardVO){
		log.info("boardVO" + boardVO);
		
		int bbsWrter = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
		
		if(boardVO.getBbsTy().equals("일반")) {
			boardVO.setBbsTy("일반공지");
		}
		if(boardVO.getBbsTy().equals("약사")) {
			boardVO.setBbsTy("거래처공지");
		}
		boardVO.setBbsWrter(bbsWrter);
		
		ServiceResult result = service.boardInsert(boardVO);
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
}
