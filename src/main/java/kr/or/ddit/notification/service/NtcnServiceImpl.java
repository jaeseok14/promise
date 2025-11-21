package kr.or.ddit.notification.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.notification.mapper.NtcnMapper;
import kr.or.ddit.notification.vo.NtcnVO;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class NtcnServiceImpl implements INtcnService {

  private final NtcnMapper mapper;

  @Override
  @Transactional
  public NtcnVO create(String receiver, String message, String url) {
    NtcnVO n = new NtcnVO();
    n.setNtcnRecptr(receiver);
    n.setMssageCn(message);
    n.setPathUrl(url);
    mapper.insert(n);
    return n;
  }

  @Override
  public List<NtcnVO> recent(String receiver) {
    Map<String,Object> param = new HashMap<>();
    param.put("receiver", receiver);
    return mapper.findRecent(param);
  }

  @Override
  public int unreadCount(String receiver) {
    Map<String,Object> param = new HashMap<>();
    param.put("receiver", receiver);
    return mapper.countUnread(param);
  }

  @Override
  @Transactional
  public void markRead(int ntcnNo) {
    Map<String,Object> param = new HashMap<>();
    param.put("ntcnNo", ntcnNo);
    int updated = mapper.markRead(param);
    if (updated == 0) throw new IllegalArgumentException("알림 없음 또는 권한 없음");
  }

	@Override
	public int getPharmsUserNo(int bcncNo) {
		return mapper.getPharmsUserNo(bcncNo);
	}
}
