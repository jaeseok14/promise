package kr.or.ddit.security.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonAlias;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import lombok.Data;

@Data
public class Member {
	  private String userTy;	// 사용자 타입(약사,사용자)

	 // 공통(회원)
	  private int userNo;	// 시퀀스 PK
	  
	  private String userLoginId;	// 아이디
	  private String userPassword;	// 비밀번호
	  private String userNm;	// 사용자 이름
	  private String userMbtlnum;	// 휴대 전화번호
	  private String userEmail;	// 이메일 
	  private String userBassAdres;  // 주소
	  private String userDetailAdres;// 상세주소
	  private String userZipNo;// 우편번호
	  private String termAgre1Yn;	// 약관동의1
	  private String termAgre2Yn; // 약관동의2
	  private String termAgre3Yn; // 약관동의3
	  private String snsSbscrbYn; // SNS 가입여부

	  // 권한
	  private List<MemberAuth> authList; // [{ "author": "ROLE_USER" }]
	  private String userSttus;	// 회원가입 insert를 위한 유저 타입 user,pharm
	  
	  
	  // 약사 전용
	  private int bcncNo;	// 시퀀스 PK 
	  
	  private String bcncBizrnoNo;	// 사업자번호
	  private String bcncNm;	// 거래처명(약국명)
	  private String bcncTelno;	// 거래처전화번호(약국 연락처)
	  private String bcncAdres;     // 약국 주소
	  private String bcncDetailAdres;	// 약국 상세주소
	  private String bcncZipNo;	// 약사 우편번호
	  private String bcncLcnsNo;	// 면허증 번호
  	  private String bcncLa;	// 위도
	  private String bcncLo;	// 경도
	  
	  // 관리자 전용
	  private String deptNm; // 부서명

	  // 카테고리 
	  private List<String> categories;
	  
	  
}
