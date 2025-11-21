package kr.or.ddit.vo;

import org.apache.commons.io.FileUtils;
import org.springframework.web.multipart.MultipartFile;

import lombok.Data;

@Data
public class ProductFileVO {
	
	private MultipartFile item;
	private int groupNo;
	private int fileNo;
	private String fileName;
	private long fileSize;
	private String fileFancysize;
	private String fileMime;
	private String fileSavepath;
	private int fileGroupNo;
	private int prductNo;
	
	// 기본 생성자
	public ProductFileVO() {}
	
	// 파일 리스트에서 추출한 파일을 ProductFileVO 객체로 변환
	public ProductFileVO(MultipartFile multi) {
		this.item = multi;
		this.fileName = multi.getOriginalFilename();
		this.fileSize = multi.getSize();
		this.fileMime = multi.getContentType();
		this.fileFancysize = FileUtils.byteCountToDisplaySize(fileSize);
	}
}
