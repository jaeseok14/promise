package kr.or.ddit.user.drugcheck.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.DrugCheckVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.UserIntrcSearchHistVO;

public interface IDrugCheckService {
	
	// 약품 상호작용 의약품 검색 리스트 가져오기
	public List<PrductVO> selectDrugList(String searchWord);

	// 의약품 상호작용 검사
	public DrugCheckVO drugCheckCompare(Map<String, String> drugCheck);

	// 회원일 경우에 상호작용 검색 이력 저장
	public ServiceResult insertDrugCheckHist(Map<String, Object> drugCheckHistVO);

	// 사용자의 상호작용 검색 이력 가져오기
	public List<UserIntrcSearchHistVO> selectDrugCheckHistList(int userNo);

	// 상호작용 검사 이력 번호를 기반으로 이력에 대한 데이터 가져오기
	public UserIntrcSearchHistVO selectDrugCheckData(int userIntrcSearchHistNo);

}
