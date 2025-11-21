package kr.or.ddit.admin.adminReviewList.service;

import java.util.List;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.ReviewVO;
import kr.or.ddit.vo.SingoVO;

public interface AdminReviewService {

	int selectReviewCount(PaginationInfoVO<ReviewVO> paginationInfoVO);

	List<ReviewVO> selectReviewList(PaginationInfoVO<ReviewVO> paginationInfoVO);

	int updateConfirm(ReviewVO reviewVO);

	ServiceResult deleteReview(ReviewVO reviewVO);

}