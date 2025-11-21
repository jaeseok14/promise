// src/main/java/kr/or/ddit/user/shop/vo/BestVO.java
package kr.or.ddit.user.shop.vo;

import lombok.Data;

@Data
public class BestVO {
    private String prductNo;
    private String prductNm;
    private String prductMakr;
    private Integer prductSlePc;
    private Integer fileGroupNo;
    private Double avgScore;
    private Integer reviewCount;
    private String cates;   // ✅ 카테고리 추가
}
