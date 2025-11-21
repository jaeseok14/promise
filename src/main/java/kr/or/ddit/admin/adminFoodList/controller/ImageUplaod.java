package kr.or.ddit.admin.adminFoodList.controller;


import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.net.URLEncoder;
import java.util.UUID;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.MultipartHttpServletRequest;

import com.google.gson.JsonArray;
import com.google.gson.JsonObject;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@Controller
public class ImageUplaod {

	@Value("${kr.or.ddit.upload.path}")
	private String uploadPath;
	
	//CKEDITOR 본문 내용에 이미지 업로드 하기
	@RequestMapping("/imageUpload.do")
	public String imageUpload(
			HttpServletRequest req, HttpServletResponse resp,
			MultipartHttpServletRequest multiFile) throws Exception {
	
		//CKEDITOR4 특정 버전 이후부터 html 형식의 데이터를 리턴하는 방법에서
		// JSON 데이터를 구성해서 리턴하는 방식으로 변경
		JsonObject json = new JsonObject();	//JSON 객체를 만들기 위한 준비
		PrintWriter printWriter = null;	//외부 응답으로 내보낼때 사용할 객체
		OutputStream out = null;		//본문내용에 추가한 이미지를 파일로 생성할 객체
		long limitSize = 1024 * 1024 * 4;	//업로드 파일 최대 크기(1MB)
		
		// CKEditor 본문 내용에 이미지를 업로드 해보면 upload라는 키로 파일 데이터가 전달되는걸 알 수 있다
		MultipartFile file =multiFile.getFile("upload");	//upload라는 키로 MultipartFile 타입의 파일 데이터를 꺼냄
		
		//파일 객체가 null이 아니고 파일 사이즈가 0보다 크고 파일명이 공백이 아닌 경우는 파일 데이터가 존재하는 경우
		if(file !=null && file.getSize() >0 && StringUtils.isNotBlank(file.getOriginalFilename())) {
		//데이터  Mime 타입이 'image/'를  포함한 이미지 파일일 때	
			if(file.getContentType().toLowerCase().startsWith("image/")) {
				if(file.getSize() > limitSize) {	//에러표시
					/*
					 * {
					 * "uploaded":0,
					 * "error" : [
					 * {
					 * 	"message" : "1MB 미만의 이미지만 업로드 가능합니다!"
					 * 		}
					 * 	]
					 * }
					 */
					
					JsonObject jsonMsg = new JsonObject();
					JsonArray jsonArr = new JsonArray();
					jsonMsg.addProperty("message", "1MB 미만의 이미지만 업로드 가능합니다");
					jsonArr.add(jsonMsg);
					json.addProperty("uploaded", 0);
					json.add("error", jsonArr.get(0));
					
					resp.setCharacterEncoding("UTF-8");
					
					printWriter = resp.getWriter();
					printWriter.println(json);
				}else {			//정상범위
					try {
						String originalFileName = file.getOriginalFilename();
						String fileName = UUID.randomUUID().toString() + "_"+
						originalFileName.replaceAll(" ", "_");
						
						byte[] bytes = file.getBytes(); 	//파일 데이터 얻어오기
						String path = uploadPath + "/htfs/detail";
						
						
						//업로드 경로로 설정된 폴더 구조가 존재하지 않는 경우, 파일을 복사할 수 없으므로 폴더 구조가 존재하지
						//않는 경우 생성하고 존재하는 경우 건너뛰도록 한다.
						File uploadFile = new File(path);
						if(!uploadFile.exists()) {
							uploadFile.mkdirs();
						}
						
						path +="/" + fileName;	//업로드 경로 + 파일명
						out = new FileOutputStream(new File(path));
						out.write(bytes);		//파일 복사
						
						/*
						 * {
						 * 	"uploaded" : 1,
						 *  "fileName" :"XXXX-XXXX_원본파일명.jpg",
						 *  "url" :"/resources/img/XXXX-XXXXX_원본파일명.jpg"
						 * }
						 */
						
						printWriter = resp.getWriter();
						String fileUrl = req.getContextPath() + "/upload/htfs/detail/"+
						URLEncoder.encode(fileName , "UTF-8");
						
						json.addProperty("uploaded", 1);
						json.addProperty("fileName", fileName);
						json.addProperty("url", fileUrl);
						
						resp.setCharacterEncoding("UTF-8");
						printWriter.println(json);
					} catch (IOException e) {
						e.printStackTrace();
					}finally {
						if(out !=null) {
							out.close();
						}
						if(printWriter !=null) {
							printWriter.close();
						}
						
					}
				}
			}
		}
		return null;
	}
	
}
