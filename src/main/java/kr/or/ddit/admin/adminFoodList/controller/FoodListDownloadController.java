package kr.or.ddit.admin.adminFoodList.controller;


import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.View;

import kr.or.ddit.admin.adminFoodList.service.FoodService;
import kr.or.ddit.vo.FileVO;


@Controller
public class FoodListDownloadController {
	
	@Autowired
	private FoodService foodService;
	
	@GetMapping("/food/download.do")
	public View foodDownload(int fileNo, ModelMap model) {
		//file 번호와 일치하는 파일 객체 가져오기
	FileVO fileVO =	foodService.noticeDownload(fileNo);
	
	Map<String, Object> noticeFileMap = new HashMap<>();
	noticeFileMap.put("fileName", fileVO.getFileName());	//파일명 추가
	noticeFileMap.put("fileSize", fileVO.getFileSize());	//파일크기 추가
	noticeFileMap.put("fileSavepath", fileVO.getFileSavepath());	//파일 저장 경로 추가
	model.addAttribute("noticeFileMap", noticeFileMap);
	
	// 리턴되는 noticeDownloadView 는 jsp 페이지로 존재하는 페이지 name을 요청하는 게 아니라.
	// 클래스를 요청하는 것인데 해당 클래스가 스프링에서 제공하는 AbstractView 클래스를 상속받은 클래스인데
	// 그 클래스는 AbstractView를 상속받아 renderMergedOutputModel 함수를 재정의할 때 view로 취급됨
	return new FoodDownloadView();
	}
}
	


