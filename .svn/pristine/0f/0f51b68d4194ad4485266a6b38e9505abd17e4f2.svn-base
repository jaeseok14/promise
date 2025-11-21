package kr.or.ddit.admin.adminFoodList.controller;

import java.io.File;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.util.Map;

import org.apache.commons.io.FileUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.web.servlet.view.AbstractView;


import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class FoodDownloadView extends AbstractView{
	

	
	@Override
	protected void renderMergedOutputModel(Map<String, Object> model, HttpServletRequest request,
			HttpServletResponse response) throws Exception {
		// 이 Map에는 파일 경로 , 파일 이름, 파일 크기 등이 담겨있음
		Map<String, Object> noticeFileMap = (Map<String, Object>) model.get("noticeFileMap");
		
		//실제 저장된 파일 객체 생성(다운로드 할 대상 파일)
		File saveFile = new File(noticeFileMap.get("fileSavepath").toString());
		
		//다운로드시 보여줄 원래의 파일명
		String fileName = noticeFileMap.get("fileName").toString();
		
		//요청 header 정보들 중, User-Agent 영역 안에 여러 키워드 정보들을 가지고
		//특정 키워드가 포함되어 잇는지를 체크해서 파일명의 출력 인코딩 부분을 설정
		//사용 브라우저 또는 
		
		//현상에 따라 발생하는 알고리즘이므로, 내가 사용하게 되는 브라우전의 버전이나 얻어온 header 정보들의
		//값에 따라 차이가 발생할 수 있음
		String agent =	request.getHeader("User-Agent");
		if(StringUtils.containsIgnoreCase(agent, "msie") || 
				StringUtils.containsIgnoreCase(agent, "trident")) {		//IE,chrome
		fileName = URLEncoder.encode(fileName,"UTF-8");
		}else {
			fileName = new String(fileName.getBytes(), "ISO-8859-1");
		}
		//응답 헤더 설정 - 파일 다운로드로 동작하도록 설정
		response.setHeader("Content-Disposition", "attachment; filename=\"" +fileName + "\"");
		//파일 크기 설정 (다운로드 비 진행률 등을 위해 필요)
		response.setHeader("Content-Length", noticeFileMap.get("fileSize").toString());
		
		//try(){} ::: try with resource
		// ()안에 명시한 객체는 finally로 최종 열린 객체에 대한 close()를 처리하지 않아도 자동 close()가 이루어짐
		try (
				OutputStream os = response.getOutputStream();
		){

			FileUtils.copyFile(saveFile, os );
		}

	}

}

