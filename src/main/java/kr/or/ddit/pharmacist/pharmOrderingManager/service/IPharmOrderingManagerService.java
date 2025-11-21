package kr.or.ddit.pharmacist.pharmOrderingManager.service;

import java.util.List;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import kr.or.ddit.ServiceResult;
import kr.or.ddit.pharmacist.pharmOrderingManager.vo.PharmOrderingDetailVO;
import kr.or.ddit.pharmacist.pharmOrderingManager.vo.PharmOrderingManagerVO;

public interface IPharmOrderingManagerService {

	/**
	 * 사용자 번호를 이용하여 해당하는 발주에 대한 리스트 가져오기
	 * @param request 
	 * @param Map(param)
	 * @return Map<String, Object>
	 */
	public Map<String, Object> selectOrderingList(Map<String, Object> param, HttpServletRequest request);

	/**
	 * 발주번호를 사용하여 발주 상세 정보 가져오기
	 * @param bcncOrderNo
	 * @return PharmOrderingManagerVO
	 */
	public PharmOrderingManagerVO selectPharmOrderingDetailData(int bcncOrderNo);

	/**
	 * 발주번호를 사용하여 발주 취소하기
	 * @param param
	 * @return ServiceResult
	 */
	public ServiceResult updateOrderCancle(Map<String, Object> param);

	/**
	 * 사용자 번호로 발주관리 페이지 상단 정보 가져오기
	 * @param userNo
	 * @return Map<String, Object>
	 */
	public Map<String, Object> selectOrderTotal(int userNo);

}
