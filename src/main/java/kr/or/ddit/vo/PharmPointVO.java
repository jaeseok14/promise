// src/main/java/kr/or/ddit/vo/PharmPointVO.java
package kr.or.ddit.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import lombok.Data;

@Data
@JsonIgnoreProperties(ignoreUnknown = true) // 토스 응답의 모르는 필드 무시
public class PharmPointVO {
    // 요청
    private String paymentKey;
    private String orderId;
    private Long amount;

    // 응답
    private String orderName;
    private String status;       // e.g. "DONE"
    private String requestedAt;  // ISO-8601
    private String approvedAt;   // ISO-8601
    private Long totalAmount;

    private String remark; // 비고
}
