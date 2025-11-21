package kr.or.ddit.user.userquestion.service;

import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.user.userquestion.mapper.IUserQuestionMapper;
import kr.or.ddit.vo.AnswerVO;
import kr.or.ddit.vo.AttachfileVO;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.ProductFileVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
@Transactional
public class UserQuestionServiceImpl implements IUserQuestionService {
	
	@Autowired
	private IUserQuestionMapper iUserQuestionMapper;

	/**
	 * 일반 사용자 1대1문의 게시판 파일 업로드
	 */
	// 일반 사용자 1대1문의 게시판 파일 업로드
	@Override
	public int insertUserQuestionFile(MultipartFile file) throws Exception {
		
		int groupNo = iUserQuestionMapper.selectNewGroupNo();
		
		uploadFiles(file, groupNo);
		
		return groupNo;
	}
	
	/**
	 * 파일 업로드 메소드
	 * @param file
	 * @param groupNo
	 * @throws Exception
	 */
	// 파일 업로드 메소드
	private void uploadFiles(MultipartFile file, int groupNo) throws Exception {
		String saveLocate = "D:/team3" + "/document/attachfile/userQuestion/" + groupNo;
		
		File sFile = new File(saveLocate);
		if(!sFile.exists()) {
			sFile.mkdirs();
		}
		
		if(file != null && !file.isEmpty()) {
				String saveName = UUID.randomUUID().toString();
				saveName += "_" + file.getOriginalFilename().replaceAll(" ", "_");
				String path = saveLocate + "/" + saveName;
				String fileName = "/document/attachfile/userQuestion/" + groupNo +"/"+ saveName;
				
				AttachfileVO attachfileVO = new AttachfileVO();
				attachfileVO.setGroupNo(groupNo);
				attachfileVO.setFileSavePath(path);
				attachfileVO.setFileName(fileName);
				
				iUserQuestionMapper.insertUserQuestionFile(attachfileVO);
				
				File destFile = new File(path);
				file.transferTo(destFile);
		}
	}

	/**
	 * 일반 사용자 1대1문의 게시판 작성
	 */
	// 일반 사용자 1대1문의 게시판 작성
	@Override
	public ServiceResult insertUserQuestion(BoardVO boardVO) {
		ServiceResult result = null;
		
		int cnt = iUserQuestionMapper.insertUserQuestion(boardVO);
		
		if(cnt > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	/**
	 * 해당하는 사용자의 1대1문의 리스트 가져오기
	 */
	// 해당하는 사용자의 1대1문의 리스트 가져오기
	@Override
	public List<BoardVO> selectUserBoardList(int userNo) {
		
		List<BoardVO> userBoardList = iUserQuestionMapper.selectUserBoardList(userNo);
		
		AnswerVO answerVO = new AnswerVO();
		
		Map<String, Object> answer = new HashMap<>();
		
		for(int i=0; i<userBoardList.size(); i++) {
			if("Y".equals(userBoardList.get(i).getBbsYn())) {
				answerVO = iUserQuestionMapper.selectBoardAnswer(userBoardList.get(i).getBbsNo());
				log.debug("answer : {}", answer);
				userBoardList.get(i).setAnswerVO(answerVO);
			}
			if(userBoardList.get(i).getFileGroupNo() > 0){
				String fileNm = iUserQuestionMapper.selectUserQuetionFileNm(userBoardList.get(i).getFileGroupNo());
				log.debug("fileNm : {}", fileNm);
				userBoardList.get(i).setFileNm(fileNm);
			}
			
		}
		
		return userBoardList;
	}
	
}
