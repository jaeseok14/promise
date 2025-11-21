package kr.or.ddit.user.userMap.service;

import java.util.List;
import org.springframework.stereotype.Service;

import kr.or.ddit.user.userMap.mapper.MapMapper;
import kr.or.ddit.vo.MapVO;

@Service
public class MapServiceImpl implements MapService {
    private final MapMapper mapMapper;

    public MapServiceImpl(MapMapper mapMapper){
        this.mapMapper = mapMapper;
    }

    @Override
    public List<MapVO> findAllWithCoords(Double centerLat, Double centerLng, Integer limit) {
        Integer useLimit = (limit == null || limit <= 0) ? Integer.valueOf(500) : limit;
        return mapMapper.selectAllWithCoords(centerLat, centerLng, useLimit);
    }

	@Override
	public List<MapVO> findCategoryWithCoords(Double centerLat, Double centerLng, Integer limit,
			List<Integer> productNos) {
        Integer useLimit = (limit == null || limit <= 0) ? Integer.valueOf(500) : limit;
        return mapMapper.selectCategoryWithCoords(centerLat, centerLng, useLimit,productNos);
	}
}
