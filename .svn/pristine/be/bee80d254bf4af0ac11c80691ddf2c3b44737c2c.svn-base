package kr.or.ddit.user.userPickup.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.vo.PickUpItemReqVO;
import kr.or.ddit.vo.PickupVO;

public interface PickupService {
	int createPickup(int userNo, int bcncNo, String pickupTime, List<PickUpItemReqVO> items);

	List<PickupVO> listPickup(int userNo);

	int cancel(String pickupNo, String reason, int userNo);
}
