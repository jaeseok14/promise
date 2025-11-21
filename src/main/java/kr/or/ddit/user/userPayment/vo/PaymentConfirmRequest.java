package kr.or.ddit.user.userPayment.vo;

import lombok.Data;

@Data
public class PaymentConfirmRequest {
    private String paymentKey;
    private String orderId;
    private int amount;
}
