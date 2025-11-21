package kr.or.ddit.vo;

import java.util.List;

import lombok.Data;

@Data
public class ClManagementVO {
	
	private String lclasNm;	// 대분류 이름
	private String lclasNo; // 대분류 번호
	
	private List<String> sclasNm; // 소분류 이름 리스트 
	private List<String> sclasNo; // 소분류 번호 리스트
	
	private List<String> mlsfcNm; // 중분류 이름 리스트
	private List<String> mlsfcNo; // 중분류 번호 리스트
	
	private String sclasDel; // 삭제시킬 소분류 이름 리스트 문자열
	
	private String sclasAddNm; // 추가시킬 소분류 이름 리스트 문자열
	
	private String addMlsfcNm; // 추가시킬 소분류에 해당하는 중분류의 이름
	private String addMlsfcNo; // 추가시킬 소분류에 해당하는 중분류의 번호
	
	
	
	
	
}
