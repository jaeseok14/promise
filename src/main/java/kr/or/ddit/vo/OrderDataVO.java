package kr.or.ddit.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class OrderDataVO {

	private String prductNm;		// 제품이름 
	private int userOrderQy;		// 주문수량
	private int salep;				// 판매금 
	private int unitp;				// 단가
		
}
