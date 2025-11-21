package kr.or.ddit.pharmacist.pharmChat.mapper;

import java.util.HashMap;
import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import kr.or.ddit.pharmacist.pharmChat.vo.LoginIdVO;
import kr.or.ddit.pharmacist.pharmChat.vo.UserNoVO;
import kr.or.ddit.pharmacist.pharmChat.vo.RoomInsertVO;
import kr.or.ddit.pharmacist.pharmChat.vo.RoomUserLinkVO;
import kr.or.ddit.pharmacist.pharmChat.vo.ExistsLinkVO;
import kr.or.ddit.pharmacist.pharmChat.vo.MessageInsertVO;
import kr.or.ddit.pharmacist.pharmChat.vo.MessageListItemVO;
import kr.or.ddit.pharmacist.pharmChat.vo.UpdateRoomLastMessageVO;
import kr.or.ddit.pharmacist.pharmChat.vo.UpdateRoomUserLastNoVO;

@Mapper
public interface PharmacistChatMapper {

    // 로그인아이디 -> USER_NO
    Long selectUserNoByLoginId(LoginIdVO vo);

    // 진행중(Y) 방 중 최신 1건
    Long selectActiveRoomNoByUserNo(UserNoVO vo);

    // 방 번호 시퀀스
    Long nextRoomSeq();

    // 방 생성
    int insertRoom(RoomInsertVO vo);

    // 방-사용자 링크
    int insertRoomUser(RoomUserLinkVO vo);

    // 링크 존재 여부
    Integer existsRoomUser(ExistsLinkVO vo);

    // 메시지 번호 시퀀스
    Long nextMessageSeq();

    // 메시지 저장
    int insertMessage(MessageInsertVO vo);

    // 방 최근 메시지 갱신
    int updateRoomLastMessage(UpdateRoomLastMessageVO vo);

    // 링크 최근 메시지 포인터 갱신
    int updateRoomUserLastNo(UpdateRoomUserLastNoVO vo);

    // ★ 진행중 방 종료 (추가)
    int updateRoomEndByRoomNo(Long roomNo);

	long countMessages(Long roomNo);

	List<MessageListItemVO> selectMessagesPage(HashMap<String, Object> hashMap);

	void updateRoomEnd(Long roomNo);
}
