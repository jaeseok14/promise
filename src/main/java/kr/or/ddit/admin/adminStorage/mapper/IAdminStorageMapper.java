package kr.or.ddit.admin.adminStorage.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.security.vo.Member;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.SectorTyVO;
import kr.or.ddit.vo.SectorVO;
import kr.or.ddit.vo.WrhousVO;

@Mapper
public interface IAdminStorageMapper {

	public int getStorageCount(PaginationInfoVO<WrhousVO> pagingVO);

	public List<WrhousVO> getStorageList(PaginationInfoVO<WrhousVO> pagingVO);

	public int addStorage(WrhousVO storage);

	public WrhousVO getStorage(int wrhousNo);

	public int updStorage(WrhousVO storage);

	public int delStorage(int wrhousNo);

	public List<SectorVO> getSectorList(int wrhousNo);

	public List<SectorTyVO> getSectorTyList();

	public int updSectorWithSectorTyNo(SectorVO sectorVO);

	public int updSectorWithoutSectorTyNo(SectorVO sectorVO);

	public int addSector(SectorVO sectorVO);

	public int delSector(int sectorSn);

	public List<Member> getAdminList();


}
