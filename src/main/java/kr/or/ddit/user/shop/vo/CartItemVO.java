package kr.or.ddit.user.shop.vo;

import lombok.Data;

@Data
public class CartItemVO {
    private Long userCartItemNo;
    private Long userCartNo;
    private Long prductNo;
    private Integer userCartItemQy; // 수량
}
