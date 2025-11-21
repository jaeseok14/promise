package kr.or.ddit.user.userBoard.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.LikeItemVO;

@Mapper
public interface BoardMapper {

	List<BoardVO> getBoard();

	
}
