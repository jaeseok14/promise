package kr.or.ddit.vo;

import lombok.Data;

@Data
public class AdminSaleVO {
    private String  dateKey;
    private Integer orderCnt;    // null 가능
    private String  payMethod;   // '카드결제' / '포인트 결제' / '전체합계' / '-'
    private Long    payAmt;      // null 가능
    private Long    pointAmt;    // ★ 추가
    private Long    cancelAmt;   // 지금은 0
    private Long orderSum;
    // getter/setter
}
