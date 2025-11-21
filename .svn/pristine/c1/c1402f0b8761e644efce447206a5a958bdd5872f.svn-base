package kr.or.ddit.user.userquestion.service;

import java.util.List;

import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.BoardVO;

public interface IUserQuestionService {

	/**
	 * 일반 사용자 1대1문의 게시판 파일 업로드
	 */
	public int insertUserQuestionFile(MultipartFile file) throws Exception;
	
	/**
	 * 일반 사용자 1대1문의 게시판 작성
	 */
	public ServiceResult insertUserQuestion(BoardVO boardVO);

	/**
	 * 해당하는 사용자의 1대1문의 리스트 가져오기
	 */
	public List<BoardVO> selectUserBoardList(int userNo);

}
