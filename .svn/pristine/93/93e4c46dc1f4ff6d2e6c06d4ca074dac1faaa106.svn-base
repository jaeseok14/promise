package kr.or.ddit.admin.adminBcncMap.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.BcncVO;

public interface IAdminBcncMapService {

	// 지도에 마커로 표현하기 위한 약국의 위도와 경도를 가져오기
	public List<BcncVO> selectBcncMapData(String bcncNo);

	// 지도에 마커에 해당하는 데이터를 가져오기
	public BcncVO selectBcncData(BcncVO bcncVO);

	// 지도 출력여부 반영하기
	public ServiceResult updateBcncMapYn(Map<String, Object> req);

	// 거래처 코드로 지도 검색
	public BcncVO bcncMapSearch(BcncVO bcncVO);

}
