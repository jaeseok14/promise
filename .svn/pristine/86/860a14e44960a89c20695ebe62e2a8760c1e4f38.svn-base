package kr.or.ddit.pharmacist.pharmHomeChart.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.pharmacist.pharmHomeChart.vo.PharmHomeChartVO;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PharmOrderChartVO;

public interface IPharmHomeChartService {

	// 사용자 번호를 이용하여 발주에 대한 데이터 가져오기
	public List<PharmOrderChartVO> selectOrderChart(int userNo);

	// 사용자 번호를 이용하여 결제 상태에 대한 데이터 가져오기
	public List<PharmOrderChartVO> selectSetleData(int userNo);

	// 사용자 번호를 이용하여 발주관리 데이터 가져오기
	public List<PharmHomeChartVO> selectOrderData(int userNo);

	// 거래처 공지 데이터 가져오기
	public List<BoardVO> selectNoticeData();

	// 사용자 번호로 미수금, 발주건, 배송현황, 오늘픽억 갯수 구하기
	public Map<String, Object> selectSubData(int userNo);

}
