package kr.or.ddit.user.userPayment.vo;

import lombok.Data;
import java.util.Date;
import java.util.List;

@Data
public class PaymentVO {
    private Long userOrderNo;
    private String userOrderSttus;
    private Date userOrderDt;
    private Long userNo;

    private List<PaymentItemVO> items;
    private PaymentSetleVO setle;
    private PaymentAdresVO address;
}
