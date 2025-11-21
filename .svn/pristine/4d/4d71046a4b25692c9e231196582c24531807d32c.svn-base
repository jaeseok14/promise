package kr.or.ddit.user.userquestion.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.AnswerVO;
import kr.or.ddit.vo.AttachfileVO;
import kr.or.ddit.vo.BoardVO;

@Mapper
public interface IUserQuestionMapper {

	/**
	 * 파일그룹번호 가져오기
	 * @return int groupNo(파일그룹번호)
	 */
	public int selectNewGroupNo();

	/**
	 * 일반 사용자 1대1문의 게시판 파일 업로드
	 * @param attachfileVO
	 */
	public void insertUserQuestionFile(AttachfileVO attachfileVO);

	/**
	 * 일반 사용자 1대1문의 게시판 작성
	 * @param boardVO
	 * @return int 성공 여부 cnt
	 */
	public int insertUserQuestion(BoardVO boardVO);

	/**
	 * 해당하는 사용자의 1대1문의 리스트 가져오기
	 * @param userNo
	 * @return List<BoardVO> 사용자 번호에 해당하는 문의 게시글 리스트
	 */
	public List<BoardVO> selectUserBoardList(int userNo);

	/**
	 * 해당하는 사용사의 1대1문의 게시글이 답변이 있다면 답변에 대한 데이터 가져오기
	 * @param bbsNo
	 * @return Map 데이터
	 */
	public AnswerVO selectBoardAnswer(int bbsNo);

	/**
	 * 게시글에 해당하는 이미지 파일을 썸네일로 보여주기 위한 파일이름 가져오기
	 * @param fileGroupNo
	 * @return String 파일이름
	 */
	public String selectUserQuetionFileNm(int fileGroupNo);

}
