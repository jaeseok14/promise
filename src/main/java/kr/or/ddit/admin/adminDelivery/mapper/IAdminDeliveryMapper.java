package kr.or.ddit.admin.adminDelivery.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.BcncOrderDetailVO;
import kr.or.ddit.vo.DlivyDetailVO;
import kr.or.ddit.vo.DlivyVO;
import kr.or.ddit.vo.InvntryVO;
import kr.or.ddit.vo.WrhousVO;

@Mapper
public interface IAdminDeliveryMapper {

	public int getTotalCount(ParamMap param);

	public int getTotalCountSearchByDlivyNo(ParamMap param);

	public int getTotalCountSearchByBcncNm(ParamMap param);

	public int getTotalCountSearchByBcncParmacstNm(ParamMap param);

	public int getTotalCountSearchByBcncAdres(ParamMap param);

	public List<DlivyVO> getDlivyList(ParamMap param);

	public List<DlivyVO> getDlivyListSearchByDlivyNo(ParamMap param);

	public List<DlivyVO> getDlivyListSearchByBcncNm(ParamMap param);

	public List<DlivyVO> getDlivyListSearchByBcncParmacstNm(ParamMap param);

	public List<DlivyVO> getDlivyListSearchByBcncAdres(ParamMap param);

	public ParamMap getDlivyCounts(Map<String, Object> param);

	public ParamMap getDlivyCountsSearchByDlivyNo(Map<String, Object> param);

	public ParamMap getDlivyCountsSearchByBcncNm(Map<String, Object> param);

	public ParamMap getDlivyCountsSearchByBcncParmacstNm(Map<String, Object> param);

	public ParamMap getDlivyCountsSearchByBcncAdres(Map<String, Object> param);

	public DlivyVO getDlivyVO(int dlivyNo);

	public List<BcncOrderDetailVO> getBcncOrderDetailList(int bcncOrderNo);

	public List<WrhousVO> getWrhousListByPrductNo(Map<String, Object> param);

	public List<InvntryVO> getInvntryListByWrhousNo(Map<String, Object> param);

	public List<InvntryVO> getInvntryListByDlivyQyForEarliestExpiry(Map<String, Object> param);

	public List<DlivyDetailVO> getDlivyDetailList(int dlivyNo);

	public Integer getWrhousngNoByLotNo(int lotNo);

	public int insertDlivyDetail(Map<String, Integer> insertMap);

	public int updateDlivy(int dlivyNo);

	public int updateInvntry(Map<String, Integer> queryMap);

	public int updateDlvySttus(Map<String, Object> param);

}
