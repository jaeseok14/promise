package kr.or.ddit.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class PharmOrderChartVO {
	
	private int year;
	private int month;
	/**
	 * 발주건수
	 */
	private int count;
	/**
	 * 발주금액
	 */
	private int pay;
	
	/**
	 * 결제상태 갯수
	 */
	private int payresultcnt;
	
	/**
	 * 결제상태 이름
	 */
	private String payresultstr;
}
