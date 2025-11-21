// IPharmPickupService.java
package kr.or.ddit.pharmacist.pharmacistPickup.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.vo.PickupVO;

public interface IPharmPickupService {
    List<PickupVO> selectPickupPageList(Map<String,Object> p);
    int selectPickupPageCount(Map<String,Object> p);

    int updatePickupItemSttus(Map<String, Object> p);
    int updatePickupSttus(Map<String, Object> p);

    // ★ 품목 단건 조회
    List<PickupVO.Item> getPickupItems(Map<String, Object> p);
}
