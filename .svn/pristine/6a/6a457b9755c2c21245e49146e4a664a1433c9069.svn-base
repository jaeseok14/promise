// src/main/java/kr/or/ddit/user/shop/service/BestServiceImpl.java
package kr.or.ddit.user.shop.service;

import java.util.List;

import org.springframework.stereotype.Service;

import kr.or.ddit.user.shop.mapper.BestMapper;
import kr.or.ddit.user.shop.vo.BestVO;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class BestServiceImpl implements BestService {
    private final BestMapper bestMapper;

    @Override
    public List<BestVO> getBestProducts() {
        return bestMapper.selectBestProducts();
    }
}