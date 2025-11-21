package kr.or.ddit.notification.mapper;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.notification.vo.NtcnVO;

import java.util.List;
import java.util.Map;

@Mapper
public interface NtcnMapper {

  int insert(NtcnVO n);                     // VO 파라미터

  List<NtcnVO> findRecent(Map<String,Object> param); // { receiver }
  int countUnread(Map<String,Object> param);          // { receiver }
  int markRead(Map<String,Object> param);             // { ntcnNo}

  int getPharmsUserNo(int bcncNo);
}
