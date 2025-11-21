package kr.or.ddit.pharmacist.pharmChat.vo;

import lombok.Data;

/**
 * 사용처
 * - STOMP 엔드포인트: /pub/chat/enter (클라이언트 → 서버)
 * - 컨트롤러: ChatWebSocketController.enter(...)
 * - 주체: 약사/관리자 공용. 약사면 pharmacist=true, 관리자면 adminLoginId 세팅
 */
@Data
public class ChatEnterPayloadVO {
  private String pharmLoginId;  // 약사 로그인 ID
  private String pharmName;     // 약사 표시 이름
  private boolean pharmacist;   // 약사면 true
  private String adminLoginId;  // 관리자 입장 시 자신의 ID(선택)
}
