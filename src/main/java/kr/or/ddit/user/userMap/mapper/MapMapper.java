package kr.or.ddit.user.userMap.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import kr.or.ddit.vo.MapVO;

@Mapper
public interface MapMapper {
    // 기준점(centerLat/centerLng)이 주어지면 거리(km) 계산해서 가까운 순으로 반환
    List<MapVO> selectAllWithCoords(
        @Param("centerLat") Double centerLat,
        @Param("centerLng") Double centerLng,
        @Param("limit") Integer limit
    );

    List<MapVO> selectCategoryWithCoords(
            @Param("centerLat") Double centerLat,
            @Param("centerLng") Double centerLng,
            @Param("limit") Integer limit,
            @Param("productNos") List<Integer> productNos
        );
}
