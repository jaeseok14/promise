package kr.or.ddit.pharmacist.pharmacistPayMiss.vo;

import java.util.List;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class PharmacistMissResultVO {
	
	private String paymentKey;
	private String orderId;
    private Long amount;
    private List<Integer> bcncSetleDetailNo;
    private List<Integer> bcncOrderNo;
    private List<Integer> setlePc;
}
