package kr.or.ddit.admin.adminChat.controller;

import java.time.Instant;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


import org.springframework.http.ResponseEntity;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;
import kr.or.ddit.admin.adminChat.service.AdminChatService;
import kr.or.ddit.pharmacist.pharmChat.vo.AdminRoomItemVO;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RequestMapping("/admin/chat")
public class AdminChatController {

    private final AdminChatService adminChatService;

    // STOMP 브로드캐스트
    private final SimpMessagingTemplate messagingTemplate;

	@GetMapping
	public String chat(Model model) {
		model.addAttribute("activeMenu","chat");
		return "admin/chat/chat";
	}
    
    // === 좌측 사용자 목록 (페이징)
	@ResponseBody
    @GetMapping("/users-paged")
    public Map<String,Object> usersPaged(@RequestParam(defaultValue="1") int page,
                                         @RequestParam(defaultValue="20") int size){
      var p = adminChatService.pageUsersWithRooms(Math.max(1,page), Math.max(1,size));
      return Map.of("total", p.total(), "items", p.items(), "page", p.page(), "size", p.size());
    }

    // === 글로벌 진행/종료 (페이징)
    @GetMapping("/rooms-paged")
	@ResponseBody
    public Map<String,Object> roomsPaged(@RequestParam String status,
                                         @RequestParam(defaultValue="1") int page,
                                         @RequestParam(defaultValue="20") int size){
      String yn = "ACTIVE".equalsIgnoreCase(status) ? "Y" : "N";
      var p = adminChatService.pageRoomsByStatus(yn, Math.max(1,page), Math.max(1,size));
      return Map.of("total", p.total(), "items", p.items(), "page", p.page(), "size", p.size());
    }

    // === 특정 사용자 방(대개 종료) (페이징)
    @GetMapping("/user/{loginId}/rooms-paged")
	@ResponseBody
    public Map<String,Object> roomsByUserPaged(@PathVariable String loginId,
                                               @RequestParam(required=false) String status,
                                               @RequestParam(defaultValue="1") int page,
                                               @RequestParam(defaultValue="20") int size){
      String yn = status==null ? null : ("ACTIVE".equalsIgnoreCase(status) ? "Y":"N");
      var p = adminChatService.pageRoomsByLoginId(loginId, yn, Math.max(1,page), Math.max(1,size));
      return Map.of("total", p.total(), "items", p.items(), "page", p.page(), "size", p.size());
    }
    
    
    // 좌측 사용자 목록
    @GetMapping("/rooms")
	@ResponseBody
    public List<AdminRoomItemVO> rooms(@RequestParam(value = "status", required = false) String status){
        if(status == null) return adminChatService.listUsersWithRooms();
        return adminChatService.listRoomsByStatus("ACTIVE".equalsIgnoreCase(status) ? "Y" : "N");
    }

    // 가운데-왼쪽: 특정 사용자 방목록
    @GetMapping("/user/{loginId}/rooms")
	@ResponseBody
    public List<AdminRoomItemVO> roomsByUser(@PathVariable String loginId,
                                             @RequestParam(value="status", required=false) String status){
        String yn = status==null ? null : ("ACTIVE".equalsIgnoreCase(status) ? "Y":"N");
        return adminChatService.listRoomsByLoginId(loginId, yn);
    }

    // 팝업: 메시지 페이지
    @GetMapping("/room/{roomNo}/messages")
	@ResponseBody
    public Map<String, Object> messages(@PathVariable Long roomNo,
                                        @RequestParam(defaultValue="1") int page,
                                        @RequestParam(defaultValue="50") int size){
        return adminChatService.pageMessages(roomNo, page, size);
    }

    /**
     * 채팅 종료
     * - DB에서 roomYn='N' 처리
     * - 해당 토픽(/sub/chat/room.{roomId})으로 ROOM_ENDED 브로드캐스트
     *   => 프런트에서 msg.type==='ROOM_ENDED' 수신 → 입력/전송 잠금
     *   => endedByUserNo 로 문구 분기(내가 종료 / 상대가 종료)
     */
    @PostMapping("/room/{roomNo}/end")
	@ResponseBody
    public ResponseEntity<?> endRoom(@PathVariable Long roomNo, HttpSession session){
        // 1) 방 종료 + 토픽 roomId("pharm::<loginId>") 반환
        String topicRoomId = adminChatService.endRoomAndReturnTopic(roomNo);
        if (topicRoomId == null || topicRoomId.isBlank()) {
            topicRoomId = adminChatService.findTopicRoomIdByRoomNo(roomNo);
        }

        // 2) 종료한 사람(관리자) userNo 추출
        Long endedByUserNo = extractUserNo(session);

        // 3) 브로드캐스트 (종료자 정보 포함)
        Map<String, Object> payload = new HashMap<>();
        payload.put("type", "ROOM_ENDED");
        payload.put("roomId", topicRoomId);
        payload.put("endedByUserNo", endedByUserNo); // ★ 추가
        payload.put("at", Instant.now().toString());

        messagingTemplate.convertAndSend("/sub/chat/room." + topicRoomId, payload);
        return ResponseEntity.ok().build();
    }

    /** 세션에서 관리자 userNo를 안전하게 꺼내는 헬퍼 */
    private Long extractUserNo(HttpSession session) {
        try {
            Object adminVO = session.getAttribute("adminMemberVO"); // JSP에서 쓰던 VO
            if (adminVO != null) {
                try {
                    java.lang.reflect.Method m = adminVO.getClass().getMethod("getUserNo");
                    Object v = m.invoke(adminVO);
                    if (v != null) return Long.valueOf(String.valueOf(v));
                } catch (Exception ignore) {}
            }
            Object direct = session.getAttribute("userNo"); // 예비
            if (direct != null) return Long.valueOf(String.valueOf(direct));
        } catch (Exception ignore) {}
        return null;
    }
}
