package kr.or.ddit.user.userInfo.service;

import kr.or.ddit.user.userInfo.vo.UserSimpleVO;
import kr.or.ddit.user.userInfo.vo.UserAdresVO;

public interface UserInfoService {
    UserSimpleVO getMe(Long userNo);
    UserAdresVO getSelectedAddress(Long userNo);
    UserAdresVO getFallbackAddress(Long userNo); // 선택 없으면 any → 없으면 MBER
}
