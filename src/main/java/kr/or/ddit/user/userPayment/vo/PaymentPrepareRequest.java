package kr.or.ddit.user.userPayment.vo;

import lombok.Data;
import java.util.List;

@Data
public class PaymentPrepareRequest {
    private int orderAmount;
    private int itemCount;
    private List<PaymentItemVO> items;
    private Long userAdresNo;
    private String dlvyRequestMatter;
}
