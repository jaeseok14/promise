package kr.or.ddit.admin.adminStorage.service;

import java.util.List;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.SectorTyVO;
import kr.or.ddit.vo.SectorVO;
import kr.or.ddit.vo.WrhousVO;

public interface IAdminStorageService {

	public PaginationInfoVO<WrhousVO> getStoragePagingVO(ParamMap paramMap);

	public ServiceResult addStorage(WrhousVO storage);

	public WrhousVO getStorage(int wrhousNo);

	public ServiceResult updStorage(WrhousVO storage);

	public ServiceResult delStorage(int wrhousNo);

	public List<SectorVO> getSectorList(int wrhousNo);

	public List<SectorTyVO> getSectorTyList();

	public ServiceResult updSector(SectorVO sectorVO);

	public int addSector(SectorVO sectorVO);

	public ServiceResult adminDelSector(ParamMap paramMap);

	public List<Member> getAdminList();

	


}
