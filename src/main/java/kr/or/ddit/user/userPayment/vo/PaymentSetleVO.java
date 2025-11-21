package kr.or.ddit.user.userPayment.vo;

import lombok.Data;

@Data
public class PaymentSetleVO {
    private Long userSetleNo;
    private Long userOrderNo;
    private Long userNo;

    private String userSetleMthd;   // 결제수단 (토스페이 등)
    private Long userSetleTotamt;   // 총 결제금액
    private String userSetleDt;     // 결제일시
    private String userSetleSttus;  // PAID / CANCEL 등
}
