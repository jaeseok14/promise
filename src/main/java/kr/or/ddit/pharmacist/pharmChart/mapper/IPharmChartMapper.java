package kr.or.ddit.pharmacist.pharmChart.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.PharmChartVO;

@Mapper
public interface IPharmChartMapper {

	public List<PharmChartVO> selectPharmChartVOList(Map<String, Object> param);

	public int selectPharmChartTotal(Map<String, Object> param);

}
