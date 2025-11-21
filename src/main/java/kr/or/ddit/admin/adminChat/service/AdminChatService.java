package kr.or.ddit.admin.adminChat.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.admin.adminChat.mapper.AdminChatMapper;
import kr.or.ddit.pharmacist.pharmChat.vo.AdminRoomItemVO;
import kr.or.ddit.pharmacist.pharmChat.vo.MessageListItemVO;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class AdminChatService {

    private final AdminChatMapper mapper;

    

    public record Paged<T>(List<T> items, long total, int page, int size) {}

    // === 좌측 사용자 목록(페이징)
    public Paged<AdminRoomItemVO> pageUsersWithRooms(int page, int size){
      int start = (page-1)*size + 1, end = start + size - 1;
      long total = mapper.countUsersWithRooms();
      Map<String,Object> p = Map.of("startRow", start, "endRow", end);
      var items = mapper.selectUsersWithRoomsPage(p);
      return new Paged<>(items, total, page, size);
    }

    // === 글로벌 진행/종료(페이징)
    public Paged<AdminRoomItemVO> pageRoomsByStatus(String roomYn, int page, int size){
      int start = (page-1)*size + 1, end = start + size - 1;
      Map<String,Object> p = new HashMap<>();
      p.put("roomYn", roomYn); p.put("startRow", start); p.put("endRow", end);
      long total = mapper.countAdminRoomsByStatus(p);
      var items = mapper.selectAdminRoomsByStatusPage(p);
      return new Paged<>(items, total, page, size);
    }

    // === 특정 사용자 종료목록(페이징)
    public Paged<AdminRoomItemVO> pageRoomsByLoginId(String loginId, String roomYn, int page, int size){
      int start = (page-1)*size + 1, end = start + size - 1;
      Map<String,Object> p = new HashMap<>();
      p.put("loginId", loginId); p.put("roomYn", roomYn);
      p.put("startRow", start);  p.put("endRow", end);
      long total = mapper.countRoomsByLoginIdAndStatus(p);
      var items = mapper.selectRoomsByLoginIdAndStatusPage(p);
      return new Paged<>(items, total, page, size);
    }
    
    
    public List<AdminRoomItemVO> listUsersWithRooms() {
        return mapper.selectUsersWithRooms();
    }

    public List<AdminRoomItemVO> listRoomsByStatus(String roomYn) {
        Map<String,Object> p = new HashMap<>();
        p.put("roomYn", roomYn);
        return mapper.selectAdminRoomsByStatus(p);
    }

    public List<AdminRoomItemVO> listRoomsByLoginId(String loginId, String roomYn) {
        Map<String,Object> p = new HashMap<>();
        p.put("loginId", loginId);
        p.put("roomYn", roomYn);
        return mapper.selectRoomsByLoginIdAndStatus(p);
    }

    public Map<String, Object> pageMessages(Long roomNo, int page, int size) {
        long total = mapper.countMessages(roomNo);
        int start = (page-1)*size + 1;
        int end   = start + size - 1;
        Map<String,Object> p = new HashMap<>();
        p.put("roomNo", roomNo);
        p.put("startRow", start);
        p.put("endRow", end);
        List<MessageListItemVO> items = mapper.selectMessagesPage(p);
        Map<String,Object> r = new HashMap<>();
        r.put("total", total);
        r.put("items", items);
        return r;
    }

    /**
     * 방을 종료 처리하고 STOMP 브로드캐스트에 쓸 roomId("pharm::<loginId>") 반환
     */
    @Transactional
    public String endRoomAndReturnTopic(Long roomNo) {
        // 1. 해당 roomNo의 loginId 조회
        String loginId = mapper.selectLoginIdByRoomNo(roomNo);

        // 2. 종료 처리
        mapper.updateRoomEnd(roomNo);

        // 3. "pharm::<loginId>" 형태 반환 (브로드캐스트 topic에 사용)
        return loginId != null ? "pharm::" + loginId : null;
    }

    /**
     * roomNo로부터 토픽 roomId 조회 전용
     */
    public String findTopicRoomIdByRoomNo(Long roomNo) {
        String loginId = mapper.selectLoginIdByRoomNo(roomNo);
        return loginId != null ? "pharm::" + loginId : null;
    }
}
