package kr.or.ddit.admin.adminBoardManagement.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminBoardManagement.mapper.IAdminBoardManagementMapper;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PaginationInfoVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class AdminBoardManagementServiceImpl implements IAdminBoardManagementService {

	@Autowired
	private IAdminBoardManagementMapper mapper;
	
	// 검색에 맞는 게시글 갯수 구하는 메서드 추가로 게시글타입 조건까지 포함
	@Override
	public int selectTotalRecord(PaginationInfoVO<BoardVO> paInfoVO) {
		
		return mapper.selectTotalRecord(paInfoVO);
	}

	// 검색조건과 게시글 타입 조건에 해당하는 일반공지사항 갯수 조회
	@Override
	public int selectBoardNomal(PaginationInfoVO<BoardVO> paInfoVO) {
		
		return mapper.selectBoardNomal(paInfoVO);
	}

	// 검색조건과 게시글 타입 조건에 해당하는 약사공지사항 갯수 조회
	@Override
	public int selectBoardMajor(PaginationInfoVO<BoardVO> paInfoVO) {
		
		return mapper.selectBoardMajor(paInfoVO);
	}

	// 검색조건과 게시글 타입 조건에 해당하는 일반1대1 문의 갯수 조회
	@Override
	public int selectInquiryNomal(PaginationInfoVO<BoardVO> paInfoVO) {
		
		return mapper.selectInquiryNomal(paInfoVO);
	}

	// 검색조건과 게시글 타입 조건에 해당하는 약사1대1 문의 갯수 조회
	@Override
	public int selectInquiryMajor(PaginationInfoVO<BoardVO> paInfoVO) {
		
		return mapper.selectInquiryMajor(paInfoVO);
	}

	// 검색조건과 게시글 타입 조건에 해당하는 게시글 데이터 리스트 조회
	@Override
	public List<BoardVO> selectBoardList(PaginationInfoVO<BoardVO> paInfoVO) {
		
		return mapper.selectBoardList(paInfoVO);
	}

	// 주문 상세정보 데이터 가져오기
	@Override
	public BoardVO selectBoardDetail(BoardVO boardVO) {
		
		mapper.updateBoardBbsRdcnt(boardVO);
		
		BoardVO boardVO2 = mapper.selectBoardDetail(boardVO);
		String answerCn = mapper.selectAnswerCn(boardVO);
		String fileNm = mapper.selectBoardFileNm(boardVO2);
		
		boardVO2.setAnswerCn(answerCn);
		boardVO2.setFileNm(fileNm);
		
		return boardVO2;
	}

	// 공지사항 수정
	@Override
	@Transactional
	public ServiceResult boardUpdate(BoardVO boardVO) {
		ServiceResult result = null;
		int cnt = mapper.boardUpdate(boardVO);
		
		if(cnt > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		return result;
	}

	// 공지사항 작성
	@Override
	@Transactional
	public ServiceResult boardInsert(BoardVO boardVO) {
		ServiceResult result = null;
		int cnt = mapper.boardInsert(boardVO);
		
		if(cnt > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		return result;
	}

	// 1대1 문의 답변 작성
	@Override
	@Transactional
	public ServiceResult boardAnswer(BoardVO boardVO) {
		ServiceResult result = null;
		int cnt = mapper.boardAnswer(boardVO);
		
		if(cnt > 0) {
			mapper.boardBbsYnUpdate(boardVO);
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		return result;
	}

	@Override
	@Transactional
	public ServiceResult boardUpdateAnswer(BoardVO boardVO) {
		ServiceResult result = null;
		int cnt = mapper.boardUpdateAnswer(boardVO);
		
		if(cnt > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		return result;
	}

}
