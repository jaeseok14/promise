package kr.or.ddit.pharmacist.pharmChat.vo;

import lombok.Data;

/** STOMP payload */
@Data
public class ChatMessagePayloadVO {
  private String roomId;       // 주제ID: "pharm::<loginId>"
  private String sender;       // 화면에 표시할 발신자 이름
  private String content;      // 본문
  private Long actorUserNo;    // 실제 DB에 저장할 USER_NO (관리자/약사)
  private String sentAt;
  private String Ymd;
}
