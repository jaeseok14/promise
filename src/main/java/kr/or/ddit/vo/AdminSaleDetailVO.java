package kr.or.ddit.vo;

import lombok.Data;

@Data
public class AdminSaleDetailVO {
    private String orderNo;      // 주문번호
    private String buyerNm;      // 주문자명(약국/일반사용자)
    private Long   orderSum;     // 주문합계(헤더 합)
    private Long   payAmt;       // 결제 총액(디테일 합)
    private Long   pointAmt;     // 포인트 사용액
    private Long   nonPointAmt;  // 비포인트 결제액(총)
    private Long   kakaoAmt;     
    private Long   tossAmt;      
    private Long   etcAmt;      
    private Long   cancelAmt;   
    private String payBreakdown;
}
