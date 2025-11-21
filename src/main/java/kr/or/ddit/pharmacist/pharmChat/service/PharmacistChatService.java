package kr.or.ddit.pharmacist.pharmChat.service;

import java.util.List;
import java.util.Objects;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.pharmacist.pharmChat.mapper.PharmacistChatMapper;
import kr.or.ddit.pharmacist.pharmChat.vo.ExistsLinkVO;
import kr.or.ddit.pharmacist.pharmChat.vo.LoginIdVO;
import kr.or.ddit.pharmacist.pharmChat.vo.MessageInsertVO;
import kr.or.ddit.pharmacist.pharmChat.vo.MessageListItemVO;
import kr.or.ddit.pharmacist.pharmChat.vo.RoomInsertVO;
import kr.or.ddit.pharmacist.pharmChat.vo.RoomUserLinkVO;
import kr.or.ddit.pharmacist.pharmChat.vo.UpdateRoomLastMessageVO;
import kr.or.ddit.pharmacist.pharmChat.vo.UpdateRoomUserLastNoVO;
import kr.or.ddit.pharmacist.pharmChat.vo.UserNoVO;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PharmacistChatService {

  private static final String ROOM_PREFIX = "pharm::";

  private final PharmacistChatMapper mapper;

  /** 약사 로그인아이디 기준으로 '진행중(Y)' 방이 없으면 생성, 있으면 그대로 둠 */
  @Transactional
  public Long ensureActiveRoomForPharmacist(String pharmLoginId, String pharmName) {
    if (pharmLoginId == null || pharmLoginId.isBlank()) {
      throw new IllegalArgumentException("pharmLoginId is blank");
    }
    Long pharmUserNo = userNoByLoginId(pharmLoginId);
    Long roomNo = activeRoomNoByUserNo(pharmUserNo);
    if (roomNo != null) return roomNo;

    Long newRoomNo = mapper.nextRoomSeq();
    RoomInsertVO riv = new RoomInsertVO();
    riv.setRoomNo(newRoomNo);
    riv.setRoomTitle((pharmName == null || pharmName.isBlank()) ? pharmLoginId : pharmName);
    mapper.insertRoom(riv);

    RoomUserLinkVO rul = new RoomUserLinkVO();
    rul.setUserNo(pharmUserNo);
    rul.setRoomNo(newRoomNo);
    mapper.insertRoomUser(rul);

    return newRoomNo;
  }

  /** 메시지 저장 (주제ID = "pharm::<loginId>") */
  @Transactional
  public boolean saveMessage(String roomTopicId, Long actorUserNo, String content) {
    if (roomTopicId == null || !roomTopicId.startsWith(ROOM_PREFIX)) return false;
    String pharmLoginId = roomTopicId.substring(ROOM_PREFIX.length());

    Long pharmUserNo = userNoByLoginId(pharmLoginId);
    if (pharmUserNo == null) return false;

    // 진행중 방 확보 (없으면 새로 생성)
    Long roomNo = ensureActiveRoomForPharmacist(pharmLoginId, null);

    // 발신자 USER_NO 결정
    Long senderUserNo = (actorUserNo == null || actorUserNo == 0L) ? pharmUserNo : actorUserNo;

    // 발신자가 방-사용자 링크에 없으면 링크 추가 (관리자 최초 발신 대비)
    ExistsLinkVO link = new ExistsLinkVO();
    link.setUserNo(senderUserNo);
    link.setRoomNo(roomNo);
    Integer exists = mapper.existsRoomUser(link);
    if (exists == null || exists == 0) {
      RoomUserLinkVO rul = new RoomUserLinkVO();
      rul.setUserNo(senderUserNo);
      rul.setRoomNo(roomNo);
      mapper.insertRoomUser(rul);
    }

    // 메시지 저장
    Long msgNo = mapper.nextMessageSeq();
    MessageInsertVO miv = new MessageInsertVO();
    miv.setMessageNo(msgNo);
    miv.setSenderUserNo(senderUserNo);
    miv.setRoomNo(roomNo);
    miv.setContent(trunc(content, 4000));
    mapper.insertMessage(miv);

    // 최근 메시지/포인터 갱신
    mapper.updateRoomLastMessage(new UpdateRoomLastMessageVO(roomNo, miv.getContent()));
    mapper.updateRoomUserLastNo(new UpdateRoomUserLastNoVO(senderUserNo, roomNo, msgNo));

    return true;
  }

  /** 약사: 진행중 방 종료 (불리언 반환) */
  @Transactional
  public boolean endActiveRoomForPharmacist(String pharmLoginId) {
    Long userNo = userNoByLoginId(pharmLoginId);
    if (userNo == null) return false;
    Long roomNo = activeRoomNoByUserNo(userNo);
    if (roomNo == null) return false;
    mapper.updateRoomEnd(roomNo);
    return true;
  }

  /** 컨트롤러에서 호출하는 표준 시그니처 (alias) */
  @Transactional
  public boolean endActiveRoomByLoginId(String loginId) {
    return endActiveRoomForPharmacist(loginId);
  }

  /** ★ 약사 종료 시 브로드캐스트 토픽을 돌려주는 버전 (ROOM_ENDED 송출용) */
  @Transactional
  public String endActiveRoomAndReturnTopic(String pharmLoginId) {
    Long userNo = userNoByLoginId(pharmLoginId);
    if (userNo == null) return null;
    Long roomNo = activeRoomNoByUserNo(userNo);
    if (roomNo == null) return null;
    mapper.updateRoomEnd(roomNo);
    return buildTopicId(pharmLoginId); // "pharm::<loginId>"
  }

  /** 약사: 진행중 방 메시지 페이지 조회 */
  @Transactional(readOnly = true)
  public Paged<MessageListItemVO> listActiveMessages(String pharmLoginId, int page, int size) {
    Long userNo = userNoByLoginId(pharmLoginId);
    if (userNo == null) return Paged.empty();
    Long roomNo = activeRoomNoByUserNo(userNo);
    if (roomNo == null) return Paged.empty();

    long total = mapper.countMessages(roomNo);
    int startRow = ((page - 1) * size) + 1;
    int endRow   = page * size;

    List<MessageListItemVO> items = mapper.selectMessagesPage(new java.util.HashMap<String,Object>() {{
      put("roomNo", roomNo);
      put("startRow", startRow);
      put("endRow", endRow);
    }});
    return new Paged<>(items, total, page, size);
  }

  // ===== helper =====
  private Long userNoByLoginId(String loginId) {
    if (loginId == null || loginId.isBlank()) return null;
    LoginIdVO liv = new LoginIdVO(); liv.setLoginId(loginId);
    return mapper.selectUserNoByLoginId(liv);
  }

  private Long activeRoomNoByUserNo(Long userNo) {
    if (userNo == null) return null;
    UserNoVO unv = new UserNoVO(); unv.setUserNo(userNo);
    return mapper.selectActiveRoomNoByUserNo(unv);
  }

  private String trunc(String s, int max) {
    if (s == null) return null;
    return s.length() <= max ? s : s.substring(0, max);
  }

  /** 외부에서 주제ID 빌드 필요 시 */
  public String buildTopicId(String pharmLoginId) {
    return ROOM_PREFIX + Objects.requireNonNullElse(pharmLoginId, "");
  }

  // 간단한 페이지 래퍼
  public static record Paged<T>(List<T> items, long total, int page, int size) {
    public static <T> Paged<T> empty() { return new Paged<>(List.of(), 0L, 1, 50); }
  }
}
