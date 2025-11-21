package kr.or.ddit.user.userReview.service;

import java.security.Principal;
import java.util.List;

import kr.or.ddit.user.userReview.vo.UserReviewListRowVO;
import kr.or.ddit.user.userReview.vo.UserReviewWriteVO;

public interface UserReviewService {
    Long resolveUserNo(Principal principal);
    void write(UserReviewWriteVO vo);
    List<UserReviewListRowVO> list(Long userNo);
    void delete(Long userNo, Long reviewNo);
}
