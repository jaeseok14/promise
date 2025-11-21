package kr.or.ddit.user.userPickup.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.vo.PickUpItemReqVO;
import kr.or.ddit.vo.PickupVO;

@Mapper
public interface PickupMapper {

	void insertPickupItem(Map<String, Object> pi);

	void insertPickup(Map<String, Object> p);

	List<PickupVO> selectPickupList(int userNo);

	int updatePickupSttus(Map<String, Object> updateMap);

	int insertCancel(Map<String, Object> insertCancelMap);
}

