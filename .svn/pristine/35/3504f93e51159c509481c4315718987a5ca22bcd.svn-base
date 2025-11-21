package kr.or.ddit.user.userDrugSearch.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.vo.PrductVO;

@Mapper
public interface IUserDrugSearchMapper {
 List<PrductVO> searchMdcinProducts(Map<String,Object> param);
 int insertUserSearchHist(Map<String,Object> param);
 int deleteUserSearchHist(Map<String,Object> param);
 List<PrductVO> selectUserBookmarks(@Param("userNo") int userNo);
 
}
