package kr.or.ddit.vo;

import java.util.Date;

import lombok.Data;

@Data
public class ScheduleVO {
    private Long schdulSn;     // PK
    private String schdulNm;   // 제목
    private Date beginDt; // 시작일시
    private Date closDt;  // 종료일시
    private String schdulCn;   // 내용
    private String schdulColor;// 색상
    private String schdulTy;   // 구분
    private Long userNo;       // 작성자
}
