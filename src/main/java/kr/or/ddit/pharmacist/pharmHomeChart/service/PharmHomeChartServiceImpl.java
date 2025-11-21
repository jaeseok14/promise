package kr.or.ddit.pharmacist.pharmHomeChart.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.pharmacist.pharmHomeChart.mapper.IPharmHomeChartMapper;
import kr.or.ddit.pharmacist.pharmHomeChart.vo.PharmHomeChartVO;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PharmOrderChartVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class PharmHomeChartServiceImpl implements IPharmHomeChartService {

	@Autowired
	private IPharmHomeChartMapper iPharmHomeChartMapper;
	
	/**
	 * 사용자 번호를 이용하여 발주에 대한 데이터 가져오기
	 */
	@Override
	public List<PharmOrderChartVO> selectOrderChart(int userNo) {
		
		return iPharmHomeChartMapper.selectOrderChart(userNo);
	}

	/**
	 * 사용자 번호를 이용하여 결제 상태에 대한 데이터 가져오기
	 */
	@Override
	public List<PharmOrderChartVO> selectSetleData(int userNo) {
		
		return iPharmHomeChartMapper.selectSetleData(userNo);
	}

	/**
	 * 사용자 번호를 이용하여 발주관리 데이터 가져오기
	 */
	@Override
	public List<PharmHomeChartVO> selectOrderData(int userNo) {
		
		return iPharmHomeChartMapper.selectOrderData(userNo);
	}

	/**
	 * 거래처 공지 데이터 가져오기
	 */
	@Override
	public List<BoardVO> selectNoticeData() {
		
		return iPharmHomeChartMapper.selectNoticeData();
	}

	/**
	 * 사용자 번호로 미수금, 발주건, 배송현황, 오늘픽업 갯수 구하기
	 */
	@Override
	public Map<String, Object> selectSubData(int userNo) {
		Map<String, Object> subData = new HashMap<>();
		
		Integer unclamt = iPharmHomeChartMapper.selectSubDataUnclamt(userNo);
		Integer bcncOrder = iPharmHomeChartMapper.selectSubDataBcncOrder(userNo);
		Integer dlivy = iPharmHomeChartMapper.selectSubDataDlivy(userNo);
		Integer pickup = iPharmHomeChartMapper.selectSubDataPickup(userNo);
		
		subData.put("unclamt", unclamt);
		subData.put("bcncOrder", bcncOrder);
		subData.put("dlivy", dlivy);
		subData.put("pickup", pickup);
		
		
		return subData;
	}


}
