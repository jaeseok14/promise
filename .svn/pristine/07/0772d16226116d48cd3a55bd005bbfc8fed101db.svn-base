package kr.or.ddit.pharmacist.pharmHomeChart.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.pharmacist.pharmHomeChart.vo.PharmHomeChartVO;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PharmOrderChartVO;

@Mapper
public interface IPharmHomeChartMapper {

	// 사용자 번호를 이용하여 발주에 대한 데이터 가져오기
	public List<PharmOrderChartVO> selectOrderChart(int userNo);

	// 사용자 번호를 이용하여 결제 상태에 대한 데이터 가져오기
	public List<PharmOrderChartVO> selectSetleData(int userNo);

	// 사용자 번호를 이용하여 발주관리 데이터 가져오기
	public List<PharmHomeChartVO> selectOrderData(int userNo);

	// 거래처 공지 데이터 가져오기
	public List<BoardVO> selectNoticeData();

	// 미수금 가져오기
	public Integer selectSubDataUnclamt(int userNo);

	// 발주진행중 건 가져오기
	public Integer selectSubDataBcncOrder(int userNo);

	// 배송진행중 건 가져오기
	public Integer selectSubDataDlivy(int userNo);

	// 픽업진행중 건 가져오기
	public Integer selectSubDataPickup(int userNo);

}
