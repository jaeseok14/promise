package kr.or.ddit.pharmacist.pharmOrdering.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.AtmcOrderVO;
import kr.or.ddit.vo.BcncOrderDetailVO;
import kr.or.ddit.vo.BcncOrderVO;
import kr.or.ddit.vo.BcncPointDtlsVO;
import kr.or.ddit.vo.BcncSetleDetailVO;
import kr.or.ddit.vo.BcncSetleVO;
import kr.or.ddit.vo.BcncVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.UnclamtHistVO;

@Mapper
public interface IPharmOrderingMapper {

	public List<PrductVO> getPrductList(String prductNm);

	public int insertAtmcOrder(AtmcOrderVO atmcOrderVO);

	public int insertSingleBcncOrder(BcncOrderVO bcncOrderVO);

	public int insertScheduledBcncOrder(BcncOrderVO bcncOrderVO);

	public int insertBcncOrderDetail(BcncOrderDetailVO bcncOrderDetailVO);

	public int insertBcncSetle(BcncSetleVO bcncSetleVO);

	public int insertBcncSetleDetail(BcncSetleDetailVO bcncSetleDetailVO);

	public int insertBcncPointDtls(BcncPointDtlsVO bcncPointDtlsVO);

	public Integer selectBcncPoint(int bcncNo);
	
	public int updateBcncPoint(BcncVO bcncVO);

	public int insertUnclamtHist(UnclamtHistVO unclamtHistVO);

	public Integer getBcncUnclamt(int bcncNo);

	public int updateBcncUnclamt(Map<String, Integer> of);

}
