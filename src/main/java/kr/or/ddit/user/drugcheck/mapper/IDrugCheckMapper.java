package kr.or.ddit.user.drugcheck.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.AtpnVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.UserIntrcSearchHistVO;
import kr.or.ddit.vo.UsjntTabooVO;

@Mapper
public interface IDrugCheckMapper {

	public List<PrductVO> selectDrugList(String searchWord);

	public UsjntTabooVO selectUsjntTaboo(Map<String, String> drugCheck);

	public List<AtpnVO> selectAtpn(Map<String, String> drugCheck);

	public int insertDrugCheckHist(Map<String, Object> drugCheckHistVO);

	public List<UserIntrcSearchHistVO> selectDrugCheckHistList(int userNo);

	public Map<String, String> selectDrugName(Map<String, String> data);

	public UserIntrcSearchHistVO selectDrugCheckData(int userIntrcSearchHistNo);

}
