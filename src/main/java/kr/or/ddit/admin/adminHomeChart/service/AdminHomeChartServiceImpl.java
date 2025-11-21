package kr.or.ddit.admin.adminHomeChart.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.admin.adminHomeChart.mapper.IAdminHomeChartMapper;
import kr.or.ddit.admin.adminHomeChart.vo.AdminHomeChartVO;
import kr.or.ddit.admin.adminHomeChart.vo.SttemntBbsVO;
import kr.or.ddit.vo.AdminOrderVO;
import kr.or.ddit.vo.BcncOrderVO;
import kr.or.ddit.vo.BoardVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class AdminHomeChartServiceImpl implements IAdminHomeChartService {
	
	@Autowired
	private IAdminHomeChartMapper iAdminHomeChartMapper;
	
	// 거래처 수
	@Override
	public List<AdminHomeChartVO> selectBcncCountChart() {
		
		return iAdminHomeChartMapper.selectBcncCountChart();
	}

	// 매출액
	@Override
	public List<AdminHomeChartVO> selectPriceChart(int year) {
		
		return iAdminHomeChartMapper.selectPriceChart(year);
	}

	@Override
	public List<AdminHomeChartVO> selectPriceChartDay(Map<String, Object> param) {
		
		return iAdminHomeChartMapper.selectPriceChartDay(param);
	}

	@Override
	public AdminHomeChartVO selectDrugCountChart() {
		AdminHomeChartVO adminHomeChartVO = new AdminHomeChartVO();
		int htfs = iAdminHomeChartMapper.selectDrugCountHtfsChart();
		int mdcinNomal = iAdminHomeChartMapper.selectDrugCountMdcinNomalChart();
		int mdcinMajor = iAdminHomeChartMapper.selectDrugCountMdcinMajorChart();
		
		adminHomeChartVO.setHtfs(2000);
		adminHomeChartVO.setMdcinNomal(mdcinNomal);
		adminHomeChartVO.setMdcinMajor(mdcinMajor);
		
		return adminHomeChartVO;
	}

	@Override
	public Map<String, Object> selectTotalBoardList() {
		Map<String, Object> result  = new HashMap<>();
		
		List<AdminOrderVO> userOrderList = iAdminHomeChartMapper.selectOrderList();
		List<BcncOrderVO> bcncOrderList = iAdminHomeChartMapper.selectBcncOrderList();
		List<BoardVO> boardNomalList = iAdminHomeChartMapper.selectBoardNomalList();
		List<BoardVO> boardMajorList = iAdminHomeChartMapper.selectBoardMajorList();
		List<SttemntBbsVO> stteList = iAdminHomeChartMapper.selectStteList();
		
		int userOrderCnt = iAdminHomeChartMapper.selectOrderCnt();
		int bcncOrderCnt = iAdminHomeChartMapper.selectBcncOrderCnt();
		int boardNomalCnt = iAdminHomeChartMapper.selectBoardNomalCnt();
		int boardMajorCnt = iAdminHomeChartMapper.selectBoardMajorCnt();
		int sttelCnt = iAdminHomeChartMapper.selectSttelCnt();
		
		
		result.put("userOrderList", userOrderList);
		result.put("bcncOrderList", bcncOrderList);
		result.put("boardNomalList", boardNomalList);
		result.put("boardMajorList", boardMajorList);
		result.put("stteList", stteList);
		result.put("userOrderCnt", userOrderCnt);
		result.put("bcncOrderCnt", bcncOrderCnt);
		result.put("boardNomalCnt", boardNomalCnt);
		result.put("boardMajorCnt", boardMajorCnt);
		result.put("sttelCnt", sttelCnt);
		return result;
	}

}
