package kr.or.ddit.user.userInfo.service.impl;

import kr.or.ddit.user.userInfo.mapper.UserInfoMapper;
import kr.or.ddit.user.userInfo.service.UserInfoService;
import kr.or.ddit.user.userInfo.vo.UserSimpleVO;
import kr.or.ddit.user.userInfo.vo.UserAdresVO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class UserInfoServiceImpl implements UserInfoService {

    private final UserInfoMapper mapper;

    @Override
    public UserSimpleVO getMe(Long userNo) {
        return mapper.selectUserMe(userNo);
    }

    @Override
    public UserAdresVO getSelectedAddress(Long userNo) {
        return mapper.selectSelectedAddress(userNo);
    }

    @Override
    public UserAdresVO getFallbackAddress(Long userNo) {
        UserAdresVO any = mapper.selectAnyAddress(userNo);
        if (any != null) return any;
        return mapper.selectMemberFallback(userNo);
    }
}
