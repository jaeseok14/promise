// src/main/java/kr/or/ddit/user/userPayment/service/PendingOrderStore.java
package kr.or.ddit.user.userPayment.service;

import kr.or.ddit.user.userPayment.vo.PaymentPrepareRequest;
import lombok.AllArgsConstructor;
import lombok.Data;
import org.springframework.stereotype.Component;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Component
public class PendingOrderStore {

    private final Map<String, PendingOrder> store = new ConcurrentHashMap<>();

    public void put(String orderId, Long userNo, PaymentPrepareRequest req) {
        store.put(orderId, new PendingOrder(userNo, req));
    }

    public PendingOrder get(String orderId) {
        return store.get(orderId);
    }

    public void remove(String orderId) {
        store.remove(orderId);
    }

    @Data
    @AllArgsConstructor
    public static class PendingOrder {
        private Long userNo;
        private PaymentPrepareRequest req;
    }
}
