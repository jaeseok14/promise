package kr.or.ddit.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class BcncOrderDetailVO {
	private int bcncOrderDetailNo; /* 발주상세번호 */
	private int bcncOrderQy; /* 발주수량 */
	private int prdlstUntpc; /* 주문상품단가 */
	private int prdlstSlePc; /* 판매가 */
	private String bcncOrderRm; /* 비고 */
	private int bcncOrderNo; /* 발주번호 */
	private String prductNo; /* 제품번호 */
	
	private String prductNm; /* 제품명 */
	private int totalInvntryQy;/* 총 재고 수량 */
	private int mdcinSn; /* 의약품 품목일련번호 */
	private int dlivyQy; /* 출고수량 */
	private String wrhousNm; /* 창고명 */
	
	private PrductVO prductVO; /* 제품 VO */
	
}
