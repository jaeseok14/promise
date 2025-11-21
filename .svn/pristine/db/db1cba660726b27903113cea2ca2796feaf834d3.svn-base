package kr.or.ddit.vo;

import java.util.List;

import lombok.Data;

@Data
public class MemberVO {
	  // --- 회원(MBER)
	  private int    userNo;
	  private String userNm;
	  private String userTelNo;     // 집전화
	  private String userMbTelNum;  // 휴대폰
	  private String userBrthdy;
	  private String userLoginId;
	  private String userPassword;
	  private String userEmail;
	  private String userSbscrDe;   // 가입일
	  private String userTy;        // user, pharm, admin
	  private String userSttus;     // '사용'/'중지'/'탈퇴'
	  private String userBassAdres; // 주소
	  private String userDetailAdres; // 상세주소
	  private String smsYn;         // SNS_SBSCRB_YN -> 'Y'/'N'
	  private Integer bcncPoint;
	  // --- 거래처(BCNC)
	  private int    bcncNo;           // PK
	  private String bcncCode;         // 업무용 코드(= BCNC_BIZRNO_NO를 코드로 쓰면 alias)
	  private String bcncNm;           // 약국명
	  private String bcncAdres;        // 약국 주소
	  private String bcncTelno;        // 약국 연락처
	  private String bcncBizrnoNo;     // 사업자등록번호
	  private String bcncLcnsNo;       // 면허번호
	  private String registDe;         // 개설/등록일
	  private String runSttus;         // 운영여부('운영중'/'운영중지' 등)
	  private String process;  
	  private String bcncDetailAdres;
	  // 처리상태('전환대기'/'승인'/'거절')
	  private int    point;            // 포인트잔액(BCNC_POINT)
	  private int    unClAmt;          // 미수금(BCNC_UNCLAMT)
	  private double	 bcncLa;
	  private double	 bcncLo;
	  
	  
	  // 필요시 총거래금액
	  private Long   totalAmt;         // (주문합계 join 해서 세팅)
	  
	  private Long ctgryNo;   // CTGRY.CTGRY_NO
	  private String ctgryNm; // CTGRY.CTGRY_NM
	  private String checked; // 'Y' | 'N' (선택여부)
	  private List<Integer> ctgryNos;  
	  
	  //부서
	  private String deptNo;   // 
	  private String deptNm;   // 
	  private String ecnyDe;   // (입사일, yyyyMMdd)
	  private String retireDe; // (퇴사일, yyyyMMdd or null)
	  
      private String day;       
      private String beginTime; 
      private String closTime;  
      private String ceckYn;    
      private String hvofYn;    
      private String rm;        
	  
      private String bcncParmacstNm;
      private String author; 
      
      
      private List<PointDtl> pointDtls; // 내부 static class 또는 별도 public class 사용 가능

      @Data
      public static class PointDtl {
          private int    bcncPointDtlsNo;   // PK
          private String bcncPointTy;       // 충전/차감/환불
          private int    bcncChangePoint;   // 변경 포인트
          private String bcncPointChangeDt; // YYYY.MM.DD
          private String bcncPointDtlsRm;   // 비고
          private int    bcncNo;
          private Integer bcncOrderNo;
          private Integer rtngudNo;
      }
      
      
      
      
      
      
}
