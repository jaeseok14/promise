package kr.or.ddit.user.shop.service;

public interface WishServiceImpl {
    void addWish(Long userNo, Long prductNo);
    void removeWish(Long userNo, Long prductNo);
}
