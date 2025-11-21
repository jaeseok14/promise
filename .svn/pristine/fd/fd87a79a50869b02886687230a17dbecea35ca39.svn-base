package kr.or.ddit.admin.adminBcncMap.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.BcncBsnTimeVO;
import kr.or.ddit.vo.BcncCtgryVO;
import kr.or.ddit.vo.BcncVO;

@Mapper
public interface IAdminBcncMapMapper {

	public List<BcncVO> selectBcncMapData(String bcncNo);

	public BcncVO selectBcncData(BcncVO bcntVO);

	public List<BcncBsnTimeVO> selectBcncBsnTimeData(BcncVO bcncVO);

	public List<BcncCtgryVO> selectBcncCtgryData(BcncVO bcncVO);

	public int updateBcncMapYn(Map<String, Object> req);

	public BcncVO bcncMapSearch(BcncVO bcncVO);

}
