package kr.or.ddit.pharmacist.pharmHomeChart.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class PharmHomeChartVO {
	
	private int bcncOrderNo;
	private String dlvySttus;
	private String setleSttus;
	private int atmcOrderNo;
	private String bcncOrderDt;
	private String prductNm;
	private int totalPrice;
	private int unclamtChangeAmount;
	private String bcncOrderSttus;
}
