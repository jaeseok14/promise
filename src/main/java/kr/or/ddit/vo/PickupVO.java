package kr.or.ddit.vo;

import java.time.LocalDateTime;
import java.util.List;

import lombok.Data;

@Data
public class PickupVO {
    private int pickupNo;
    private int userNo;
    private int bcncNo;
    private String pickupSttus;
    private String  pickupTime;

    private String bcncNm;
    private String bcncAdres;
    private String bcncTelno;

    private String userNm;
    private String userMbtlnum;
    private String pickupReqstDt; // 접수(신청) 일시 문자열

    // 요약용
    private String firstItemName;
    private int itemCount;

    // 상세 품목
    private List<Item> items;

    @Data
    public static class Item {
        private int pickupItemNo;
        private String prductNo;
        private String prductNm;
        private int pickupQy;
        private String pickupItemSttus;

        // 취소 정보
        private Integer userNo;         
        private String pickupCanclResn; 
    }


}
