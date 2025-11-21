package kr.or.ddit.admin.adminClManagement.service;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.ClManagementVO;

public interface IAdminClManagementService {
	
	// 건강기능식품 중분류, 소분류 이름 목록 가져오기
	public ClManagementVO selectPrductSList(ClManagementVO clManagementVO);
	
	// 분류관리에서 소분류 번호로 소분류 삭제하기
	public ServiceResult deleteSclasDel(String[] sclasDelList);
	
	// 분류관리에서 소분류 이름으로 소분류 추가하기
	public ServiceResult insertSclasAdd(ClManagementVO clManagementVO);
	
	// 분류관리에서 중분류 이름으로 중분류 추가하기
	public ServiceResult insertMlsfcAdd(ClManagementVO clManagementVO);

}
