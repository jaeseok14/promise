package kr.or.ddit.pharmacist.pharmacistPickup.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.pharmacist.pharmacistPickup.mapper.PharmPickupMapper;
import kr.or.ddit.user.userPickup.mapper.PickupMapper; // 리액트 때 쓰던 Mapper 재사용 (insertCancel)
import kr.or.ddit.vo.PickupVO;

@Service
public class PharmPickupServiceImpl implements IPharmPickupService {

    @Autowired private PharmPickupMapper pickupMapper;   // 약사쪽 페이지용
    @Autowired private PickupMapper userPickupMapper;    // 공용(사용자) mapper: insertCancel 재탕

    @Transactional(readOnly = true)
    @Override
    public List<PickupVO> selectPickupPageList(Map<String, Object> p) {
        return pickupMapper.selectPickupPageList(p);
    }

    @Transactional(readOnly = true)
    @Override
    public int selectPickupPageCount(Map<String, Object> p) {
        return pickupMapper.selectPickupPageCount(p);
    }

    @Transactional
    @Override
    public int updatePickupItemSttus(Map<String, Object> p) {
        return pickupMapper.updatePickupItemSttus(p);
    }

    /**
     * 상태 업데이트 + (픽업취소 시) 취소사유 저장
     */
    @Transactional
    @Override
    public int updatePickupSttus(Map<String, Object> p) {

        // 1) 상태 변경
        int updated = pickupMapper.updatePickupSttus(p);

        // 2) 상태가 '픽업취소'인 경우에만 취소사유 insert
        Object st = p.get("pickupSttus");
        if (updated > 0 && st != null && "픽업취소".equals(st.toString())) {
            // 컨트롤러에서 p에 userNo, reason을 담아 보냄 (mapper xml: #{userNo}, #{pickupNo}, #{reason})
            userPickupMapper.insertCancel(p);
        }
        return updated;
    }

    @Transactional(readOnly = true)
    @Override
    public List<PickupVO.Item> getPickupItems(Map<String, Object> p) {
        return pickupMapper.selectPickupItems(p);
    }
}
