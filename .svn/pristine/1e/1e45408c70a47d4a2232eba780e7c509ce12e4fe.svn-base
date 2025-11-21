package kr.or.ddit.user.userPayment.service;

import kr.or.ddit.user.userPayment.vo.*;

public interface PaymentService {
    String createOrderId();

    void savePendingOrder(String orderId, Long userNo, PaymentPrepareRequest req);

    PaymentVO confirmAndSaveOrder(String paymentKey, String orderId, int amount, Long userNo) throws Exception;

    PaymentVO getOrderDetail(Long orderNo);

    boolean cancelOrder(Long orderNo, String reason);
}
