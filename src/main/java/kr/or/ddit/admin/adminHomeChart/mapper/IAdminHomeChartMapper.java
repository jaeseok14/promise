package kr.or.ddit.admin.adminHomeChart.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.admin.adminHomeChart.vo.AdminHomeChartVO;
import kr.or.ddit.admin.adminHomeChart.vo.SttemntBbsVO;
import kr.or.ddit.vo.AdminOrderVO;
import kr.or.ddit.vo.BcncOrderVO;
import kr.or.ddit.vo.BoardVO;

@Mapper
public interface IAdminHomeChartMapper {

	public List<AdminHomeChartVO> selectBcncCountChart();

	public List<AdminHomeChartVO> selectPriceChart(int year);

	public List<AdminHomeChartVO> selectPriceChartDay(Map<String, Object> param);

	//////////////
	public int selectDrugCountHtfsChart();

	public int selectDrugCountMdcinNomalChart();

	public int selectDrugCountMdcinMajorChart();

	////////////
	public List<AdminOrderVO> selectOrderList();

	public List<BcncOrderVO> selectBcncOrderList();

	public List<BoardVO> selectBoardMajorList();

	public List<BoardVO> selectBoardNomalList();

	public List<SttemntBbsVO> selectStteList();

	public int selectOrderCnt();

	public int selectBcncOrderCnt();

	public int selectBoardNomalCnt();

	public int selectBoardMajorCnt();

	public int selectSttelCnt();

}
