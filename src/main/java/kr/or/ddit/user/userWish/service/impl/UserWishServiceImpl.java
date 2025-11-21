// src/main/java/kr/or/ddit/user/userWish/service/impl/UserWishServiceImpl.java
package kr.or.ddit.user.userWish.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.user.userWish.mapper.UserWishMapper;
import kr.or.ddit.user.userWish.service.UserWishService;
import kr.or.ddit.user.userWish.vo.WishItemVO;

@Service
public class UserWishServiceImpl implements UserWishService {

    @Autowired
    private UserWishMapper userWishMapper;

    @Override
    public List<WishItemVO> getWishList(Long userNo) {
        return userWishMapper.selectWishItemsByUserNo(userNo);
    }

    @Override
    public void addWish(Long userNo, String productNo) {
        Integer exists = userWishMapper.existsWish(userNo, productNo);
        if (exists == null || exists.intValue() == 0) {
            userWishMapper.insertWish(userNo, productNo);
        }
    }

    @Override
    public void removeWish(Long userNo, String productNo) {
        userWishMapper.deleteWish(userNo, productNo);
    }
}
