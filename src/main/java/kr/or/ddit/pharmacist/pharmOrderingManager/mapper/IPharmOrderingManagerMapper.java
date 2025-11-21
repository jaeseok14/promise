package kr.or.ddit.pharmacist.pharmOrderingManager.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.pharmacist.pharmOrderingManager.vo.PharmOrderingCancleVO;
import kr.or.ddit.pharmacist.pharmOrderingManager.vo.PharmOrderingDetailVO;
import kr.or.ddit.pharmacist.pharmOrderingManager.vo.PharmOrderingManagerVO;
import kr.or.ddit.vo.BcncSetleDetailVO;

@Mapper
public interface IPharmOrderingManagerMapper {

	// 사용자 번호를 이용하여 해당하는 발주에 대한 리스트 가져오기
	public List<PharmOrderingManagerVO> selectOrderingList(Map<String, Object> param);

	// 리스트 총 갯수 가져오기
	public int selectOrderingListTotalCount(Map<String, Object> param);

	// 발주 상세 정보 가져오기
	public List<PharmOrderingDetailVO> selectPharmOrderingDetailVO(int bcncOrderNo);

	// 발주 취소 정보 가져오기
	public Map<String, String> selectCancleData(int bcncOrderNo);

	// 결제 정보 가져오기
	public List<BcncSetleDetailVO> selectBcncSetleDetailVO(int bcncOrderNo);

	// 자동발주 번호로 자동발주 시작일 가져오기
	public String selectAtmcOrderBeginDe(int atmcOrderNo);

	// 발주번호를 사용하여 발주 취소하기
	public int updateOrderCancle(Map<String, Object> param);
	
	
	// 발주번호를 사용하여 발주 취소 내역 남기기
	public int insertOrderCancle(Map<String, Object> param);
	
	// 발주번호를 사용하여 결제 정보 가져오기
	public List<PharmOrderingCancleVO> selectPharmOrderingCancleList(Map<String, Object> param);

	// 발주번호를 사용하여 해당 거래처 약국 포인트 변동 시키기
	public int updateBcncPoint(Map<String, Object> param);
	
	// 해당 거래처 약국 포인트 변동 이력 저장하기
	public int insertPointHist(Map<String, Object> param);

	// 발주번호를 사용하여 해당 거래처 약국 미수금 변동 시키기
	public int updateBcncUnclamt(Map<String, Object> param);
	
	// 해당 거래처 약국 미수금 변동 이력 저장하기
	public int insertUnclamtHist(Map<String, Object> param);
	
	// 사용자 번호로 해당하는 모든 발주건 갯수 구하기
	public int selectTotalOrder(int userNo);

	// 사용자 번호로 배송중인 발주건 갯수 구하기
	public int selectTotalNlving(int userNo);

	// 사용자 번호로 미수금 금액 구하기
	public int selectMissPrice(int userNo);

	// 사용자 번호로 결제한 총금액 구하기
	public int selectTotalPrice(int userNo);

	// 총 갯수 구하기
	public int selectTotal(Map<String, Object> param);

	// 요청 갯수 구하기
	public int selectOrder(Map<String, Object> param);

	// 승인 갯수 구하기
	public int selectCheck(Map<String, Object> param);

	// 반려 갯수 구하기
	public int selectBack(Map<String, Object> param);

	// 취소 갯수 구하기
	public int selectCancle(Map<String, Object> param);

	




}
