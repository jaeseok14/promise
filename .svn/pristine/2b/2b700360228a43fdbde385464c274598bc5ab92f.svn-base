package kr.or.ddit.pharmacist.pharmChat.controller;

import java.time.Instant;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

import org.springframework.http.ResponseEntity;
import org.springframework.messaging.handler.annotation.MessageExceptionHandler;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestBody;

import kr.or.ddit.pharmacist.pharmChat.service.PharmacistChatService;
import kr.or.ddit.pharmacist.pharmChat.vo.ChatMessagePayloadVO;
import kr.or.ddit.security.vo.Member;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Controller
@RequiredArgsConstructor
@Slf4j
public class PharmChatController {

  private final PharmacistChatService chatService;
  private final SimpMessagingTemplate broker;

  private static final String ROOM_PREFIX = "pharm::";
  private static final ZoneId  KST  = ZoneId.of("Asia/Seoul");
  private static final Locale  KR   = Locale.KOREAN;
  private static final DateTimeFormatter DISP_TIME = DateTimeFormatter.ofPattern("a h:mm", KR);
  private static final DateTimeFormatter YMD_HM    = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm", KR);

  /** enter: 방 생성하지 않음(빈방 금지). 실연결은 보낼 때. */
  @MessageMapping("/chat/enter")
  public void enter(ChatMessagePayloadVO payload) {
    if (payload == null) return;
    String roomId = safe(payload.getRoomId());
    if (!roomId.startsWith(ROOM_PREFIX)) return;
    log.debug("[enter only subscribe] {}", roomId);
  }

  /** 메시지 전송(공용). 첫 전송 시 진행중 방 없으면 이 시점에 생성됨 */
  @MessageMapping("/chat/message")
  public void message(ChatMessagePayloadVO payload,
                      @AuthenticationPrincipal Member me) {
	
    if (payload == null) return;

    final String roomId  = safe(payload.getRoomId());
    final String content = safe(payload.getContent());
    if (roomId.isEmpty() || content.isEmpty()) return;

    Long actorUserNo = payload.getActorUserNo();
    if (actorUserNo == null || actorUserNo <= 0) {
      if (me != null) actorUserNo = (long) me.getUserNo();
      else actorUserNo = null;
    }

    boolean saved = chatService.saveMessage(roomId, actorUserNo, content);
    if (!saved) return;

    String displayName = safe(payload.getSender());
    if (displayName.isEmpty()) {
      if (me != null && safe(me.getUserNm()).length() > 0) displayName = me.getUserNm();
      else displayName = "사용자";
    }

    ZonedDateTime now = ZonedDateTime.now(KST);
    payload.setSender(displayName);
    payload.setSentAt(now.format(DISP_TIME)); // "오전/오후 h:mm"
    payload.setYmd(now.format(YMD_HM));       // "yyyy-MM-dd HH:mm"

    broker.convertAndSend("/sub/chat/room." + roomId, payload);
  }

  /** 약사: 진행중 방 종료 → 종료 브로드캐스트(ROOM_ENDED) 포함 */
  @PostMapping("/pharm/chat/room/end-active")
  public ResponseEntity<?> endActiveForPharmacist(@RequestBody Map<String, Object> body,
                                                  @AuthenticationPrincipal Member me) {
    String loginId = null;
    if (body != null && body.get("loginId") != null) {
      loginId = String.valueOf(body.get("loginId"));
    } else if (me != null) {
      try {
        // 프로젝트 Member에 로그인ID 게터가 다른 이름이면 여기를 맞추세요.
        loginId = me.getUserLoginId();
      } catch (Exception ignore) {}
    }
    if (isBlank(loginId)) return ResponseEntity.badRequest().body("loginId required");

    // ★ 종료 처리 + 토픽ID("pharm::<loginId>") 반환
    String topicId = chatService.endActiveRoomAndReturnTopic(loginId);
    if (topicId == null) return ResponseEntity.notFound().build();

    // ★ 관리자/약사 모두에게 종료 알림 브로드캐스트
    Map<String, Object> payload = new HashMap<>();
    payload.put("type", "ROOM_ENDED");
    payload.put("roomId", topicId);
    payload.put("endedByUserNo", me != null ? (long) me.getUserNo() : null);
    payload.put("at", Instant.now().toString());
    broker.convertAndSend("/sub/chat/room." + topicId, payload);

    return ResponseEntity.ok().build();
  }

  /** 약사: 진행중 방 히스토리 조회 (모달 열 때 사용) */
  @GetMapping("/pharm/chat/room/messages")
  public ResponseEntity<?> listActiveMessages(@AuthenticationPrincipal Member me,
                                              @RequestParam(defaultValue = "1") int page,
                                              @RequestParam(defaultValue = "50") int size) {
    if (me == null) return ResponseEntity.status(401).build();
    String loginId = me.getUserLoginId();
    var paged = chatService.listActiveMessages(loginId, Math.max(page,1), Math.max(size,1));
    return ResponseEntity.ok(paged);
  }

  @MessageExceptionHandler
  public void handle(Exception e){ log.warn("WS handler error:", e); }

  private static String safe(String s){ return s==null ? "" : s.trim(); }
  private static boolean isBlank(String s){ return s==null || s.trim().isEmpty(); }
}
