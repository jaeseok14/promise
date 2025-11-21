package kr.or.ddit.admin.adminBcncMap.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminBcncMap.mapper.IAdminBcncMapMapper;
import kr.or.ddit.vo.BcncBsnTimeVO;
import kr.or.ddit.vo.BcncCtgryVO;
import kr.or.ddit.vo.BcncVO;

@Service
@Transactional
public class AdminBcncMapServiceImpl implements IAdminBcncMapService {
	
	@Autowired
	private IAdminBcncMapMapper iAdminBcncMapMapper;
	
	// 지도에 마커로 표현하기 위한 약국의 위도와 경도를 가져오기
	@Override
	public List<BcncVO> selectBcncMapData(String bcncNo) {
		
		return iAdminBcncMapMapper.selectBcncMapData(bcncNo);
	}

	// 지도에 마커에 해당하는 데이터를 가져오기
	@Override
	public BcncVO selectBcncData(BcncVO bcncVO) {
		
		BcncVO bcncData = iAdminBcncMapMapper.selectBcncData(bcncVO);
		List<BcncBsnTimeVO> bcncBsnTimeVOList = iAdminBcncMapMapper.selectBcncBsnTimeData(bcncVO);
		List<BcncCtgryVO>  bcncCtgryVOList = iAdminBcncMapMapper.selectBcncCtgryData(bcncVO);
		
		bcncData.setBcncBsnTimeVOList(bcncBsnTimeVOList);
		bcncData.setBcncCtgryVOList(bcncCtgryVOList);
		
		return bcncData;
	}

	// 지도 출력여부 반영하기
	@Override
	public ServiceResult updateBcncMapYn(Map<String, Object> req) {
		
		ServiceResult result = null;
		
		int cnt = 0;
		if(req.get("mapYnFlag") == Boolean.TRUE) {
			req.put("mapYn", "Y"); 
		}else{
			req.put("mapYn", "N");
		}
		cnt = iAdminBcncMapMapper.updateBcncMapYn(req);
		
		if(cnt > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		return result;
	}

	// 거래처 코드로 지도 검색
	@Override
	public BcncVO bcncMapSearch(BcncVO bcncVO) {
		
		return iAdminBcncMapMapper.bcncMapSearch(bcncVO);
	}

}
