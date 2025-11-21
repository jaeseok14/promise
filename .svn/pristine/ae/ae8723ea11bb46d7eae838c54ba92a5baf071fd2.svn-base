package kr.or.ddit.notification.service;

import java.util.List;

import kr.or.ddit.notification.vo.NtcnVO;

public interface INtcnService {
  NtcnVO create(String receiver, String message, String url);
  List<NtcnVO> recent(String receiver);
  int unreadCount(String receiver);
  void markRead(int ntcnNo);
int getPharmsUserNo(int bcncNo);
}
