package kr.or.ddit.user.shop.vo;

import lombok.Data;

@Data
public class ItemSummaryVO {
    // DB 스키마상 PRDUCT.PRDUCT_NO 는 VARCHAR2(50) 이므로 String 사용
    private String productNo;          // PRDUCT.PRDUCT_NO
    private String productNm;          // PRDUCT.PRDUCT_NM
    private String productMakr;        // PRDUCT.PRDUCT_MAKR
    private Integer productSlePc;      // PRDUCT.PRDUCT_SLE_PC (NUMBER -> Integer)
    private Long fileGroupNo;          // PRDUCT.FILE_GROUP_NO
    private String defaultImagePath;   // PRDUCT.DETAIL_IMAGE_PATH (없으면 null)
    private Integer wished;            // 0/1 (LEFT JOIN WISH_LIST)
    private Integer reviewAvg;         // ★ 0~5 (평균 반올림 값; 리뷰 없으면 0)
    private Integer reviewCount;       // ★ 리뷰 개수
}
