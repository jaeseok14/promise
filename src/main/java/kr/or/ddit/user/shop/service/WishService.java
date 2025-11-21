package kr.or.ddit.user.shop.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import lombok.RequiredArgsConstructor;
import kr.or.ddit.user.shop.mapper.WishMapper;

@Service
@RequiredArgsConstructor
public class WishService implements WishServiceImpl {

    private final WishMapper wishMapper;

    @Override
    @Transactional
    public void addWish(Long userNo, Long prductNo) {
        Integer exists = wishMapper.existsWish(userNo, prductNo);
        if (exists != null && exists > 0) return; // 멱등
        wishMapper.insertWish(userNo, prductNo);
    }

    @Override
    @Transactional
    public void removeWish(Long userNo, Long prductNo) {
        wishMapper.deleteWish(userNo, prductNo); // 존재하지 않아도 멱등
    }
}
