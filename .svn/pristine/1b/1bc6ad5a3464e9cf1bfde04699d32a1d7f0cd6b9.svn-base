package kr.or.ddit.user.userquestion.controller;

import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.io.IOUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminDrugManagement.controller.MediaUtils;
import kr.or.ddit.security.util.TokenProvider;
import kr.or.ddit.user.userquestion.service.IUserQuestionService;
import kr.or.ddit.vo.BoardVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/react")
public class UserQuestionController {
	
	@Autowired
	private TokenProvider tokenProvider;
	
	@Autowired
	private IUserQuestionService iUserQuestionService;
	
	// 일반 사용자 1대1문의 게시판 작성
	@PostMapping("/userQuestionInsert")
	public ResponseEntity<Map<String, Object>> userQuestionInsert(
			BoardVO boardVO,
			@RequestHeader("Authorization") String auth,
			@RequestParam(name = "fileData", required = false) MultipartFile file
			) throws Exception{
		log.info("문의 내용 : " + boardVO + ", " + auth + ", " + file);
		
		ServiceResult result = ServiceResult.OK;
		int groupNo;
		if(file != null && !file.isEmpty()) {
			groupNo = iUserQuestionService.insertUserQuestionFile(file);
			boardVO.setFileGroupNo(groupNo);
		}
		
		String token = "";
		if(auth != null && auth.startsWith("Bearer ")) {
			token = auth.substring(7);
		}
		
		int userNo = tokenProvider.getUserNo(token);
		
		boardVO.setBbsWrter(userNo);
		
		result = iUserQuestionService.insertUserQuestion(boardVO);
		
		Map<String, Object> params = new HashMap<>();
		params.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(params, HttpStatus.OK);
	}
	/**
	 * 해당하는 사용자의 1대1문의 리스트 가져오기
	 * @param auth
	 * @return List
	 */
	// 해당하는 사용자의 1대1문의 리스트 가져오기
	@GetMapping("/userQuestionList")
	public List<BoardVO> userQuestionList(@RequestHeader("Authorization") String auth){
		log.debug("auth : {}", auth);
		
		// 프론트에서 보내준 Authorization을 통해 토큰을 구하여 토큰을 기반으로 사용자 번호를 구한다.
		String token = "";
		if(auth != null && auth.startsWith("Bearer ")) {
			token = auth.substring(7);
		}
		
		int userNo = tokenProvider.getUserNo(token);
		
		// 사용자 번호를 이용해 사용자 번호가 작성한 1대1문의 게시글 정보들을 가져온다.
		List<BoardVO> userBoardList = iUserQuestionService.selectUserBoardList(userNo);
		
		return userBoardList;
	}
	
	// 썸네일 파일로 가져오기 위한 메서드
	@ResponseBody
	@GetMapping("/displayFile")
	public ResponseEntity<byte[]> displayFile(String fileName){
		InputStream in = null;
		ResponseEntity<byte[]> entity = null;
		
		try {
			
			String formatName = fileName.substring(fileName.lastIndexOf(".") + 1);
			MediaType mType = MediaUtils.getMediaType(formatName);
			HttpHeaders headers = new HttpHeaders();
			in = new FileInputStream("D:/team3" + "/" + fileName);
			
			if(mType != null) {	// 이미지 파일
				headers.setContentType(mType);
			}else {				// 일반적인 파일
				fileName = fileName.substring(fileName.indexOf("_") + 1);
				headers.setContentType(MediaType.APPLICATION_OCTET_STREAM);
				headers.add("Content-Disposition", "attachment;filename=\""+
				new String(fileName.getBytes("UTF-8"), "ISO-8859-1") + "\"");
			}
			
			entity = new ResponseEntity<byte[]>(IOUtils.toByteArray(in), headers, HttpStatus.CREATED);
			
		} catch (Exception e) {
			e.printStackTrace();
			entity = new ResponseEntity<byte[]>(HttpStatus.BAD_REQUEST);
		}finally {
			if(in != null) {
				try {
					in.close();
				} catch (IOException e) {
					e.printStackTrace();
				}
			}
		}
		return entity;
	}
	
}
