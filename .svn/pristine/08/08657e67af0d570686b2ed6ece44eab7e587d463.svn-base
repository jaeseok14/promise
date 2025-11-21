package kr.or.ddit.admin.adminChat.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.pharmacist.pharmChat.vo.AdminRoomItemVO;
import kr.or.ddit.pharmacist.pharmChat.vo.MessageListItemVO;

@Mapper
public interface AdminChatMapper {
    List<AdminRoomItemVO> selectUsersWithRooms();
    List<AdminRoomItemVO> selectAdminRoomsByStatus(Map<String,Object> param);
    List<AdminRoomItemVO> selectRoomsByLoginIdAndStatus(Map<String,Object> param);
    long countMessages(Long roomNo);
    List<MessageListItemVO> selectMessagesPage(Map<String,Object> param);
    int updateRoomEnd(Long roomNo);
    String selectLoginIdByRoomNo(Long roomNo);
    
    // === 페이징용 카운트 ===
    long countUsersWithRooms();
    long countAdminRoomsByStatus(Map<String,Object> p);
    long countRoomsByLoginIdAndStatus(Map<String,Object> p);

    // === 페이징 조회 ===
    List<AdminRoomItemVO> selectUsersWithRoomsPage(Map<String,Object> p);
    List<AdminRoomItemVO> selectAdminRoomsByStatusPage(Map<String,Object> p);
    List<AdminRoomItemVO> selectRoomsByLoginIdAndStatusPage(Map<String,Object> p);
}
