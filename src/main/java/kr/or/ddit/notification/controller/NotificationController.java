package kr.or.ddit.notification.controller;

import lombok.Data;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.Payload;
import org.springframework.messaging.simp.SimpMessageSendingOperations;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpServletRequest;
import kr.or.ddit.notification.service.INtcnService;
import kr.or.ddit.notification.vo.NtcnVO;
import kr.or.ddit.security.util.TokenProvider;
import kr.or.ddit.security.vo.CustomUser;

import java.security.Principal;
import java.util.List;
import java.util.Map;

@RestController            // REST와 STOMP를 한 클래스에서 처리
@RequiredArgsConstructor
@RequestMapping("/api/ntcn") // REST prefix
@CrossOrigin("*")
@Slf4j
public class NotificationController {

  private final INtcnService service;
  private final SimpMessageSendingOperations messaging;
  
  
  
  // ===== STOMP (발행: /pub/ntcn/send) =====
  @Data
  public static class SendNtcnReq {
    private String receiver; // 수신자 ID (NTCN_RECPTR)
    private String message;  // 내용 (MSSAGE_CN)
    private String linkUrl;  // PATH_URL
  }

  @MessageMapping("/ntcn/send") // 클라에서 /pub/ntcn/send 로 보냄
  public void send(@Payload SendNtcnReq req, Principal principal) {
    // 필요 시 principal 검증 로직 추가 (ex. 약사/관리자만 허용 등)
	    System.out.println("[WS] recv => " + req);
	  
    NtcnVO saved = service.create(req.getReceiver(), req.getMessage(), req.getLinkUrl());

    // 수신자 개인 채널로 푸시: /sub/ntcn/{receiver}
    messaging.convertAndSend("/sub/ntcn/" + saved.getNtcnRecptr(), Map.of(
        "ntcnNo",   saved.getNtcnNo(),
        "receiver", saved.getNtcnRecptr(),
        "message",  saved.getMssageCn(),
        "linkUrl",  saved.getPathUrl(),
        "ntcnYn",   "N"
    ));
  }

  // ===== REST (목록/배지/읽음) =====
  @GetMapping("/recent")
  public List<NtcnVO> recent(@RequestParam String receiver) {
    return service.recent(receiver); // ntcnDt는 문자열(TO_CHAR)
  }

  @GetMapping("/unread-count")
  public Map<String, Integer> unreadCount(@RequestParam String receiver) {
    return Map.of("unread", service.unreadCount(receiver));
  }

  @PostMapping("/{ntcnNo}/read")
  public void markRead(@PathVariable int ntcnNo) {
    service.markRead(ntcnNo);
  }
  
  @GetMapping("/getUserNo")
  public int getUserNo(@AuthenticationPrincipal CustomUser user) {
	  return user.getMember().getUserNo();
  }
  
  @GetMapping("/getPharmsUserNo")
  public int getPharmsUserNo(@RequestParam int bcncNo) {
	  log.info("bcnc::::{}",bcncNo);
	  return service.getPharmsUserNo(bcncNo);
  }
}
