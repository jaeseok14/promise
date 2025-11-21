package kr.or.ddit.user.userPickup.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.user.userPickup.mapper.PickupMapper;
import kr.or.ddit.vo.PickUpItemReqVO;
import kr.or.ddit.vo.PickupVO;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PickupServiceImpl implements PickupService {

    private final PickupMapper pickupMapper;

    @Transactional
    @Override
    public int createPickup(int userNo, int bcncNo,String pickupTime,List<PickUpItemReqVO> items) {

        Map<String, Object> p = new HashMap<>();
        p.put("userNo", userNo);
        p.put("bcncNo", bcncNo);
        p.put("pickupTime", pickupTime);
        
        pickupMapper.insertPickup(p);
        int pickupNo = (int) p.get("pickupNo");

        if (items != null && !items.isEmpty()) {
            for (PickUpItemReqVO it : items) {
                Map<String, Object> pi = new HashMap<>();
                pi.put("pickupNo", pickupNo);
                pi.put("prductNo", it.getProductNo()); // int
                pi.put("pickupQy", it.getPickupQy());   // int
                pickupMapper.insertPickupItem(pi);
            }
        }

        return pickupNo;
    }

    @Transactional(readOnly = true)
    @Override
    public List<PickupVO> listPickup(int userNo) {
        return pickupMapper.selectPickupList(userNo);
    }

    @Transactional
	@Override
	public int cancel(String pickupNo, String reason, int userNo) {
    	
    	int result=0;
    	Map<String, Object> updateMap=new HashMap<>();
    	updateMap.put("pickupNo", pickupNo);
    	
    	Map<String, Object> insertCancelMap=new HashMap<>();
    	insertCancelMap.put("userNo", userNo);
    	insertCancelMap.put("reason", reason);
    	insertCancelMap.put("pickupNo", pickupNo);
    	
    	result=pickupMapper.updatePickupSttus(updateMap);
    	
    	result=pickupMapper.insertCancel(insertCancelMap);
    	
    	return result;
	}
}
