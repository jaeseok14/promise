package kr.or.ddit.admin.adminHomeChart.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.admin.adminHomeChart.vo.AdminHomeChartVO;

public interface IAdminHomeChartService {

	public List<AdminHomeChartVO> selectBcncCountChart();

	public List<AdminHomeChartVO> selectPriceChart(int year);

	public List<AdminHomeChartVO> selectPriceChartDay(Map<String, Object> param);

	public AdminHomeChartVO selectDrugCountChart();

	public Map<String, Object> selectTotalBoardList();

}
