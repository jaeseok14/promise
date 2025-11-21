package kr.or.ddit.pharmacist.pharmChart.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.pharmacist.pharmChart.mapper.IPharmChartMapper;
import kr.or.ddit.vo.PharmChartVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class PharmChartServiceImpl implements IPharmChartService {

	@Autowired
	private IPharmChartMapper iPharmChartMapper;

	/**
	 * 해당하는 사용자 번호로 거래처 번호를 구하여 발주에 대한 데이터로 발주수량 데이터 가져오기 
	 */
	@Override
	public Map<String, Object> selectPharmChart(int userNo, Integer year, Integer month) {
		
		String monthStr = String.format("%02d", month);
		
		log.info("userNo, year, month : " + userNo + ", " + year + ", " + monthStr);
		
		Map<String, Object> resultList = new HashMap<>();
		
		Map<String, Object> param = new HashMap<>();
		param.put("userNo", userNo);
		param.put("year", year);
		param.put("month", monthStr);
		
		// 거래처 번호에 해당하는 발주 데이터 가져오기
		List<PharmChartVO> pharmChartVOList = iPharmChartMapper.selectPharmChartVOList(param);
		
		// 거래처 번호에 해당하는 발주 총 수량 가져오기
		Integer total = iPharmChartMapper.selectPharmChartTotal(param);
		
		resultList.put("pharmChartVOList", pharmChartVOList );
		resultList.put("total", total);
		resultList.put("year", year);
		resultList.put("month", monthStr);
		
		return resultList;
	}

}
