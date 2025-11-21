package kr.or.ddit.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class BcncBsnTimeVO {
	
	 private int bsnTime_Sn;    /*영업시간순번*/
	 private int bcncNo;        /*거래처번호*/
	 private String beginTime;  /*시작시간*/
	 private String closTime;   /*마감시간*/ 
	 private String ceckYn;     /*체크여부*/
	 private String day;        /*요일*/
	 private String bsnTime_Rm; /*비고*/
}
