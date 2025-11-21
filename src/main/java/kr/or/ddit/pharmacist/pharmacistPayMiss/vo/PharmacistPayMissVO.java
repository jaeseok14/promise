package kr.or.ddit.pharmacist.pharmacistPayMiss.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class PharmacistPayMissVO {
	
	private int bcncOrderNo;
	private String prductNm;
	private int bcncSetleDetailNo;
	private String bcncSetleMthd;
	private int setlePc;
	private String bcncSetleDt;
}
