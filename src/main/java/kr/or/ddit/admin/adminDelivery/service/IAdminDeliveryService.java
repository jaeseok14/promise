package kr.or.ddit.admin.adminDelivery.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.DlivyVO;
import kr.or.ddit.vo.InvntryVO;
import kr.or.ddit.vo.WrhousVO;

public interface IAdminDeliveryService {

	public List<DlivyVO> getDlivyList(ParamMap param);

	public Map<String, Object> getDlivyTabCount(Map<String, Object> param);

	public ParamMap getDlivyVO(int dlivyNo);

	public List<WrhousVO> getWrhousListByPrductNo(Map<String, Object> param);

	public List<InvntryVO> getInvntryListByWrhousNo(Map<String, Object> param);

	public List<InvntryVO> getInvntryListByDlivyQyForEarliestExpiry(Map<String, Object> param);

	public Map<String, Object> updateDlivy(Map<String, Object> param);

	public Map<String, Object> updateDlvySttus(Map<String, Object> param);


}
