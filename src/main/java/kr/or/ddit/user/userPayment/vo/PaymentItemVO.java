package kr.or.ddit.user.userPayment.vo;

import lombok.Data;

@Data
public class PaymentItemVO {
    // ✅ 장바구니 아이템 PK (있으면 정확 삭제)
    private Long userCartItemNo;
    
    // 기존 결제 준비용 필드
    private String productNo;
    private String productNm;
    private int unitPrice;
    private int qty;


}
