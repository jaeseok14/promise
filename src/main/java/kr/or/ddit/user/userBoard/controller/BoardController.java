package kr.or.ddit.user.userBoard.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.user.userBoard.service.BoardServiceImpl;
import kr.or.ddit.user.userBoard.service.IBoardService;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.LikeItemVO;

@CrossOrigin("*")
@RestController
@RequestMapping("/api/react/board")
public class BoardController {
	
	@Autowired
	private IBoardService iboardservice;

    @GetMapping("/list")
    public ResponseEntity<List<BoardVO>> getLikeList() {
        List<BoardVO> list = iboardservice.getBoard(); // <- 실제 구현
        return ResponseEntity.ok(list);
    }
}