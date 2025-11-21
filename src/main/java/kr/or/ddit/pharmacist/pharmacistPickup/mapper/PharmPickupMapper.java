package kr.or.ddit.pharmacist.pharmacistPickup.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.PickupVO;

@Mapper
public interface PharmPickupMapper {

    // 목록(요약) — 기존 페이징/카운트 쿼리 사용 중이라면 유지
    List<PickupVO> selectPickupPageList(Map<String,Object> p);
    int selectPickupPageCount(Map<String,Object> p);

    // 상태 업데이트
    int updatePickupItemSttus(Map<String, Object> map);
    int updatePickupSttus(Map<String, Object> p);

    // ★ 상세 품목만 단건 조회 (AJAX)
    List<PickupVO.Item> selectPickupItems(Map<String, Object> p);
}
