package kr.or.ddit.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class DlivyDetailVO {
	private int wrhousngNo; /* 입고번호 : 입고ID */
	private int lotNo; /* 로트번호 */
	private int dlivyNo; /* 출고번호 */
	private int dlivyQy; /* 출고수량 */
	private int userOrderNo; /* 주문번호 */
	private int bcncOrderNo; /* 발주번호 */
	
	private int wrhousNo; /* 창고번호 */
	private String wrhousNm; /* 창고명 */
	private String prductNo; /* 제품 번호 */
}
