package kr.or.ddit.admin.adminStorage.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.InvntryVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.StorageMdcinVO;
import kr.or.ddit.vo.WrhousngVO;

@Mapper
public interface IAdminMedicineMapper {

	public int getMedicineCount(ParamMap paramMap);

	public List<StorageMdcinVO> getMedicineList(ParamMap paramMap);

	public List<WrhousngVO> getWrhousngMdcinList(String prductNm);

	public int addInvntry(InvntryVO invntryVO);

	public List<WrhousngVO> getWrhousngVOList(ParamMap paramMap);

	public List<InvntryVO> getInvntryList(ParamMap paramMap);

	public int delInvntry(InvntryVO invntryVO);

	public int updInvntry(InvntryVO invntryVO);

}
