package kr.or.ddit.admin.adminSingo.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.SingoVO;

@Mapper
public interface AdminSingoMapper {

	int selectSttmentCount(PaginationInfoVO<SingoVO> paginationInfoVO);

	List<SingoVO> selectSttmentList(PaginationInfoVO<SingoVO> paginationInfoVO);

    List<SingoVO> selecteSingo();

	List<String> selectPharmacyReasons();

	List<String> selectReviewReasons();
	



}
