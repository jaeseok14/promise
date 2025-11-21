package kr.or.ddit.admin.adminReviewList.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.ReviewVO;

@Mapper
public interface ReviewMapper {

	int selectReviewCount(PaginationInfoVO<ReviewVO> paginationInfoVO);

	List<ReviewVO> selectReviewList(PaginationInfoVO<ReviewVO> paginationInfoVO);

	int updateConfirm(ReviewVO reviewVO);

	int deleteReview(Integer integer);

}
