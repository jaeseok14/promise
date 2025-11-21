package kr.or.ddit.user.userPickup.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import kr.or.ddit.user.userPickup.mapper.PickupProductMapper;
import kr.or.ddit.vo.PickupProductVO;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PickupProductServiceImpl implements PickupProductService {

    private final PickupProductMapper pickupProductMapper;

    @Override
    public List<PickupProductVO> autocomplete(String keyword) {
        if (keyword == null || keyword.trim().length() < 2) {
            return List.of(); // 2글자 미만이면 빈 리스트
        }
        return pickupProductMapper.searchProducts(keyword.trim());
    }

}
