package kr.or.ddit.vo;

import lombok.Data;

@Data
public class LikeItemVO {
	
	private int WISH_LIST_NO;
	private String WISH_LIST_TY;
	private String USER_NO;
	private int PRDUCT_NO;
	
	//join(제품)
	 private String prductNo;
	 private String prductNm;
	 private String prductStndrd;
	 private String prductUnit;
	 private String prductMakr;
	 private int prductUntpc;
	 private int prductSlePc;
	 private String prductSttus;
	 private String prductRegistDt;
	 private String detailImagePath;
	 private int fileGroupNo;
	 private String prductSdefctAtpnCn;
	 private String prductEfcyCn;
	 private String takngMth;
	 private String newSttus;
	 
	 
	 
	
	

}
