package kr.or.ddit.admin.adminBoardManagement.service;

import java.util.List;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PaginationInfoVO;

public interface IAdminBoardManagementService {
	
	// 검색에 맞는 게시글 갯수 구하는 메서드 추가로 게시글타입 조건까지 포함
	public int selectTotalRecord(PaginationInfoVO<BoardVO> paInfoVO);

	// 검색조건과 게시글 타입 조건에 해당하는 일반공지사항 갯수 조회
	public int selectBoardNomal(PaginationInfoVO<BoardVO> paInfoVO);
	
	// 검색조건과 게시글 타입 조건에 해당하는 약사공지사항 갯수 조회
	public int selectBoardMajor(PaginationInfoVO<BoardVO> paInfoVO);

	// 검색조건과 게시글 타입 조건에 해당하는 일반1대1 문의 갯수 조회
	public int selectInquiryNomal(PaginationInfoVO<BoardVO> paInfoVO);

	// 검색조건과 게시글 타입 조건에 해당하는 약사1대1 문의 갯수 조회
	public int selectInquiryMajor(PaginationInfoVO<BoardVO> paInfoVO);

	// 검색조건과 게시글 타입 조건에 해당하는 게시글 데이터 리스트 조회
	public List<BoardVO> selectBoardList(PaginationInfoVO<BoardVO> paInfoVO);

	// 주문 상세정보 데이터 가져오기
	public BoardVO selectBoardDetail(BoardVO boardVO);

	// 공지사항 수정
	public ServiceResult boardUpdate(BoardVO boardVO);
	
	// 공지사항 작성
	public ServiceResult boardInsert(BoardVO boardVO);
	
	// 1대1 문의 답변 작성
	public ServiceResult boardAnswer(BoardVO boardVO);
	
	// 1대1 문의 답변 수정
	public ServiceResult boardUpdateAnswer(BoardVO boardVO);

}
