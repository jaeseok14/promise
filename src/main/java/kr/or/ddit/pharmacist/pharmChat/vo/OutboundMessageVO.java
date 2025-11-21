package kr.or.ddit.pharmacist.pharmChat.vo;

import lombok.Data;

@Data
public class OutboundMessageVO {
    private String sender;
    private String content;
    private Long actorUserNo;  // 에코 방지용
    private String ymd;        // "yyyy-MM-dd HH:mm"
}
