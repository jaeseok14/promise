package kr.or.ddit.admin.adminBoardManagement.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PaginationInfoVO;

@Mapper
public interface IAdminBoardManagementMapper {

	public int selectTotalRecord(PaginationInfoVO<BoardVO> paInfoVO);

	public int selectBoardNomal(PaginationInfoVO<BoardVO> paInfoVO);

	public int selectBoardMajor(PaginationInfoVO<BoardVO> paInfoVO);

	public int selectInquiryNomal(PaginationInfoVO<BoardVO> paInfoVO);

	public int selectInquiryMajor(PaginationInfoVO<BoardVO> paInfoVO);

	public List<BoardVO> selectBoardList(PaginationInfoVO<BoardVO> paInfoVO);

	public BoardVO selectBoardDetail(BoardVO boardVO);

	public String selectAnswerCn(BoardVO boardVO);

	public String selectBoardFileNm(BoardVO boardVO);

	public int boardUpdate(BoardVO boardVO);

	public int boardInsert(BoardVO boardVO);

	public int boardAnswer(BoardVO boardVO);

	public int boardUpdateAnswer(BoardVO boardVO);

	public void boardBbsYnUpdate(BoardVO boardVO);

	public void updateBoardBbsRdcnt(BoardVO boardVO);

}
