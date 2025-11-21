package kr.or.ddit.vo;

import java.util.Date;
import java.util.List;
import kr.or.ddit.security.vo.Member;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class BcncVO {
	private int bcncNo; /* 거래처번호 */
	private String tmprHvofYn; /* 임시휴무여부 */
	private String tmprHvofCn; /* 임시휴무내용 */
	private Date tmprHvofBeginDt; /* 임시휴무 시작일시 */
	private Date tmprHvofClosDt; /* 임시휴무 마감일시 */
	private double bcncLa; /* 위도 */
	private double bcncLo; /* 경도 */
	private String bcncUpdtDe; /* 수정일자 yyyy/mm/dd */
	private String hldyYn; /* 공휴일여부 */
	private String bcncNm; /* 거래처명 */
	private String bcncParmacstNm; /* 약사명 */
	private Date bcncOpbizYmd; /* 개업일자 */
	private String bcncSmsYn; /* YES / NO */
	private String bcncTelno; /* 거래처 전화번호 */
	private String bcncTelnoYn; /* 지도 연락처 출력 여부 */
	private String mapYn; /* 지도출력여부 */
	private String bcncAdres; /* 주소 */
	private String bcncDetailAdres; /* 상세주소 */
	private String bcncZipNo; /* 우편번호 */
	private String bcncSttus; /* 사용/중지 or 영업/폐업 */
	private String bcncRegistDe; /* yyyy/mm/dd */
	private String bcncProcess; /* 승인/반려/대기 */
	private String bcncLcnsNo; /* 수정불가 */
	private String bcncBizrnoNo; /* 수정불가 */
	private int bcncPoint; /* 포인트잔액 또는 잔고 */
	private int bcncUnclamt; /* 미수금 */
	private int userNo; /* 사용자번호 */
	private int bcncGradNo; /* 등급번호 */
	private String self; /* 자기소개 */
	
	private List<BcncBsnTimeVO> bcncBsnTimeVOList; /*영업시간 VO*/
	private List<BcncCtgryVO> bcncCtgryVOList; /*약국 카테고리 VO*/
	
	private Member member; /* 사용자 VO */
}
