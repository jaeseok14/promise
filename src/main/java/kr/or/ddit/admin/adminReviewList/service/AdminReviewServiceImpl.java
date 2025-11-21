package kr.or.ddit.admin.adminReviewList.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminReviewList.mapper.ReviewMapper;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.ReviewVO;
import kr.or.ddit.vo.SingoVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class AdminReviewServiceImpl implements AdminReviewService{

	@Autowired
	private ReviewMapper reviewMapper;

	@Override
	public int selectReviewCount(PaginationInfoVO<ReviewVO> paginationInfoVO) {
	
		return reviewMapper.selectReviewCount(paginationInfoVO);
	}

	@Override
	public List<ReviewVO> selectReviewList(PaginationInfoVO<ReviewVO> paginationInfoVO) {
		
		return reviewMapper.selectReviewList(paginationInfoVO);
	}

	@Override
	public int updateConfirm(ReviewVO reviewVO) {

		return reviewMapper.updateConfirm(reviewVO);
	}

	@Override
	public ServiceResult deleteReview(ReviewVO reviewVO) {
		ServiceResult result = ServiceResult.OK;
		Integer[] reviewNos = reviewVO.getSingoTargetNos();
		if(reviewNos != null && reviewNos.length > 0) {
			for(int i = 0; i < reviewNos.length; i++) {
				int status = reviewMapper.deleteReview(reviewNos[i]);
				if(status == 0) {
					result = ServiceResult.FAILED;
					break;
				}
			}
		
	    }
		
		return result;
	}

	
	
}
