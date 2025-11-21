package kr.or.ddit.admin.adminHomeChart.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class AdminHomeChartVO {
	
	////////////////////////
	// 거래처 수 차트
	private String bcncNm;
	private int bcncCount;
	////////////////////////
	// 매출액 차트
	private int year;
	private int month;
	private int day;
	private int totalPrice;
	////////////////////////
	// 제품별 갯구 차트
	private int htfs;
	private int mdcinNomal;
	private int mdcinMajor;
	////////////////////////

	
}
