// src/main/java/kr/or/ddit/user/userWish/service/UserWishService.java
package kr.or.ddit.user.userWish.service;

import java.util.List;

import kr.or.ddit.user.userWish.vo.WishItemVO;

public interface UserWishService {
    List<WishItemVO> getWishList(Long userNo);
    void addWish(Long userNo, String productNo);
    void removeWish(Long userNo, String productNo);
}
