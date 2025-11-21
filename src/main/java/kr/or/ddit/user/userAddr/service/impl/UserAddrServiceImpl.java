// src/main/java/kr/or/ddit/user/userAddr/service/impl/UserAddrServiceImpl.java
package kr.or.ddit.user.userAddr.service.impl;

import java.util.List;

import org.springframework.stereotype.Service;

import kr.or.ddit.user.userAddr.mapper.UserAddrMapper;
import kr.or.ddit.user.userAddr.service.UserAddrService;
import kr.or.ddit.user.userAddr.vo.UserAddrVO;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class UserAddrServiceImpl implements UserAddrService {

    private final UserAddrMapper userAddrMapper;

    @Override
    public List<UserAddrVO> getAddresses(int userNo) {
        List<UserAddrVO> list = userAddrMapper.getAddresses(userNo);
        // 만약 주소가 없으면 기본 배송지 생성
        if (list == null || list.isEmpty()) {
            userAddrMapper.insertDefaultAddress(userNo);
            list = userAddrMapper.getAddresses(userNo);
        }
        return list;
    }

    @Override
    public int insertAddress(UserAddrVO vo) {
        return userAddrMapper.insertAddress(vo);
    }

    @Override
    public int selectAddress(int userNo, int userAdresNo) {
        userAddrMapper.clearDefault(userNo);
        return userAddrMapper.setDefault(userNo, userAdresNo);
    }
    
    @Override
    public int deleteAddress(int userNo, int userAdresNo) {
        // 삭제 대상이 대표(Y)인지 확인
        String isDef = userAddrMapper.isDefault(userNo, userAdresNo);
        int cnt = userAddrMapper.deleteAddress(userNo, userAdresNo);

        if (cnt > 0 && "Y".equalsIgnoreCase(String.valueOf(isDef))) {
            // 대표가 사라졌다면 대체 대표 선정
            Integer candidate = userAddrMapper.findDefaultCandidate(userNo);
            if (candidate != null) {
                userAddrMapper.clearDefault(userNo);
                userAddrMapper.setDefault(userNo, candidate);
            } else {
                // 남은 주소가 없다면 회원 기본정보로 기본배송지 생성
                userAddrMapper.insertDefaultAddress(userNo);
            }
        }
        return cnt;
    }
}
