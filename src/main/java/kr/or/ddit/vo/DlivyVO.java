package kr.or.ddit.vo;

import java.util.Date;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class DlivyVO {
	private int dlivyNo; /* 출고번호 */
	private int userNo; /* 사용자번호 : 누가 출고를 시켰는지 */
	private Date dlivyDt; /* 출고일시 */
	private String dlivySttus; /* 출고상태 : 출고대기/출고완료/배송완료 */
	private String dlivyTy; /* 출고타입 : 발주/주문 */
	private int dlivyRequstNo; /* 출고요청번호 */
	private String dlvyInvcNo; /* 배송송장번호 */
	private String dlvySttus; /* 배송상태 : 배송전/배송중/배송완료 */
	
	private int totalDlivyQy; /* 총 출고 수량 */
	private Date bcncOrderDt; /* 발주일시 */
	private String bcncOrderRequstCn; /* 발주 요청사항 */
	private String userMbtlnum; /* 사용자 휴대전화번호 */
	
	private BcncVO bcncVO; /* 거래처 */
}
