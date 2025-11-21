package kr.or.ddit.vo;

import java.util.List;

import org.springframework.web.multipart.MultipartFile;

import lombok.Data;

@Data
public class PrductVO {
	
	 // 제품 공통테이블 
	 private String prductNo;
	 private String prductNm;
	 private String prductStndrd;
	 private String prductUnit;
	 private String prductMakr;
	 private int prductUntpc;
	 private int prductSlePc;
	 private String prductSttus;
	 private String prductRegistDt;
	 private String detailImagePath;
	 private int fileGroupNo;
	 private String prductSdefctAtpnCn;
	 private String prductEfcyCn;
	 private String takngMth;
	 private String newSttus;
	 
	 // 의약품 테이블
	 private String mdcinSn;
	 private int mdcinOrderMxmmQy;
	 private String mdcinIrdnt;
	 private String mdcinTy;
//	 private String prductNo;
//	 private String sclasNo;
	 
	 // 건강기능식품 테이블
	 private String htfsSttemntNo;
	 private int htfsInvntryQy;
//	 private String prductNo;
//	 private String sclasNo;
	 private String htfsDc;
	 private Integer bookmarked;
	 // 대분류 컬럼
	 private String clas;
	 private String clasNm;
	 
	 // 분류 컬럼
	 private String mlsfcNo;
	 private String sclasNo;
	 private String sclasNm;
	 
	 // 키워드 컬럼
	 private int kwrdNo;
	 private String kwrdCn;
	 
	 // 이미지 파일 컬럼
	 private List<String> fileNm;
	 private int fileNo;
	 private List<String> fileNoList;
	 private List<MultipartFile> fileList;
	 
	 // 소분류컬럼 리스트
	 private List<String> clasList;
	 
	 // 재고 조회
	 private int totalQy;
	 
		/*
		 * public void setFileNm(List<String> fileNm) {
		 * 
		 * 
		 * }
		 */
	 
}
