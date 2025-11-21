package kr.or.ddit.user.userReview.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.user.userReview.vo.UserReviewListRowVO;
import kr.or.ddit.user.userReview.vo.UserReviewWriteVO;

@Mapper
public interface UserReviewMapper {
    Integer assertWritable(@Param("userNo") Long userNo,
                           @Param("orderNo") Long orderNo,
                           @Param("userOrderItemNo") Long userOrderItemNo);

    void insertReview(UserReviewWriteVO vo);

    void markOrderItemReviewed(@Param("userOrderItemNo") Long userOrderItemNo);

    List<UserReviewListRowVO> selectMyReviews(@Param("userNo") Long userNo);

    void deleteReview(@Param("reviewNo") Long reviewNo, @Param("userNo") Long userNo);
}
