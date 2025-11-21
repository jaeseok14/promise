package kr.or.ddit.admin.adminStorage.service;

import java.util.List;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.InvntryVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.StorageMdcinVO;
import kr.or.ddit.vo.WrhousngVO;

public interface IAdminMedicineService {
	public PaginationInfoVO<StorageMdcinVO> getMedicinePagingVO(ParamMap paramMap);

	public List<WrhousngVO> getWrhousngMdcinList(String prductNm);

	public ServiceResult addInvntry(InvntryVO invntryVO);

	public List<WrhousngVO> getWrhousngVOList(ParamMap paramMap);

	public List<InvntryVO> getInvntryList(ParamMap paramMap);

	public ServiceResult delInvntry(InvntryVO invntryVO);

	public ServiceResult updInvntry(InvntryVO invntryVO);
}
