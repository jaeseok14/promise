// src/main/java/kr/or/ddit/user/userOrder/vo/OrderVO.java
package kr.or.ddit.user.userOrder.vo;

import java.util.Date;
import java.util.List;

import lombok.Data;

@Data
public class OrderVO {
    private Long userOrderNo;
    private String userOrderSttus;
    private Date userOrderDt;
    private Long totalAmount;

    // ✅ 추가: 상태 변경 기준 날짜(없으면 userOrderDt로 대체)
    // Mapper에서 USER_ORDER_STTUS_DT 로 매핑됨
    private Date userOrderSttusDt;

    private List<OrderItemVO> items;
}
