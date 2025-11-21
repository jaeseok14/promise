package kr.or.ddit.admin.adminOrdering.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.BcncOrderCanclDtlsVO;
import kr.or.ddit.vo.BcncOrderDetailVO;
import kr.or.ddit.vo.BcncOrderVO;
import kr.or.ddit.vo.BcncSetleDetailVO;
import kr.or.ddit.vo.BcncSetleVO;
import kr.or.ddit.vo.BcncVO;
@Mapper
public interface IAdminOrderingMapper {

	public int getTotalCount(ParamMap param);
	
	public int getTotalCountSearchByBcncOrderNo(ParamMap param);
	
	public int getTotalCountSearchByBcncNm(ParamMap param);
	
	public int getTotalCountSearchByBcncParmacstNm(ParamMap param);
	
	public int getTotalCountSearchByPrductNm(ParamMap param);
	
	public int getTotalCountSearchByBcncSetleMthd(ParamMap param);

	public List<BcncOrderVO> getBcncOrderList(ParamMap param);

	public List<BcncOrderVO> getBcncOrderListSearchByBcncOrderNo(ParamMap param);

	public List<BcncOrderVO> getBcncOrderListSearchByBcncNm(ParamMap param);

	public List<BcncOrderVO> getBcncOrderListSearchByBcncParmacstNm(ParamMap param);

	public List<BcncOrderVO> getBcncOrderListSearchByPrductNm(ParamMap param);

	public List<BcncOrderVO> getBcncOrderListSearchByBcncSetleMthd(ParamMap param);

	public List<BcncOrderDetailVO> getBcncOrderDetailList(int bcncOrderNo);

	public List<BcncSetleDetailVO> getBcncSetleDetailList(int bcncSetleNo);

	public Object getBcncOrderTotalCount(ParamMap param);

	public Object getBcncOrderRequestCount(ParamMap param);

	public Object getBcncOrderApproveCount(ParamMap param);

	public Object getBcncOrderRejectCount(ParamMap param);

	public Object getBcncOrderCancleCount(ParamMap param);

	public BcncOrderVO getBcncOrderVO(int bcncOrderNo);

	public BcncVO getBcncVO(int bcncNo);

	public BcncSetleVO getBcncSetleVO(int bcncOrderNo);

	public BcncOrderCanclDtlsVO getBcncOrderCanclDtlsVO(int bcncOrderNo);

	public int rejectBcncOrder(ParamMap param);

	public int approveBcncOrder(ParamMap param);

	public ParamMap getBcncOrderCounts(Map<String, Object> param);

	public ParamMap getBcncOrderCountsSearchByBcncOrderNo(Map<String, Object> param);

	public ParamMap getBcncOrderCountsSearchByBcncNm(Map<String, Object> param);

	public ParamMap getBcncOrderCountsSearchByBcncParmacstNm(Map<String, Object> param);

	public ParamMap getBcncOrderCountsSearchByPrductNm(Map<String, Object> param);

	public ParamMap getBcncOrderCountsSearchByBcncSetleMthd(Map<String, Object> param);

	public int insertDlivyVO(ParamMap param);


}
