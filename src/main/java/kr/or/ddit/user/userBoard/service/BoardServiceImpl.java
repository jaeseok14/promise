package kr.or.ddit.user.userBoard.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.user.userBoard.mapper.BoardMapper;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.LikeItemVO;

@Service
public class BoardServiceImpl implements IBoardService{
	
	@Autowired
	private BoardMapper LikeListMapper;



	@Override
	public List<BoardVO> getBoard() {
	
		return LikeListMapper.getBoard();
	}

	}

	
