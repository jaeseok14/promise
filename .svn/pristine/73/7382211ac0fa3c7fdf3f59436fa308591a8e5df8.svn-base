package kr.or.ddit.user.userReview.service.impl;

import java.security.Principal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.user.userReview.mapper.UserReviewMapper;
import kr.or.ddit.user.userReview.service.UserReviewService;
import kr.or.ddit.user.userReview.vo.UserReviewListRowVO;
import kr.or.ddit.user.userReview.vo.UserReviewWriteVO;

@Service
public class UserReviewServiceImpl implements UserReviewService {

    @Autowired
    private UserReviewMapper mapper;

    @Override
    public Long resolveUserNo(Principal principal) {
        if(principal instanceof Authentication){
            Object p = ((Authentication) principal).getPrincipal();
            try{
                java.lang.reflect.Method m = p.getClass().getMethod("getMember");
                Object member = m.invoke(p);
                java.lang.reflect.Method m2 = member.getClass().getMethod("getUserNo");
                Object no = m2.invoke(member);
                if(no != null) return Long.valueOf(no.toString());
            }catch(Exception e){}
        }
        throw new RuntimeException("USER_NO 확인 실패");
    }

    @Override
    @Transactional
    public void write(UserReviewWriteVO vo) {
        // 본인 주문 & 미리뷰 아이템인지 검사 (없으면 예외)
        Integer ok = mapper.assertWritable(vo.getUserNo(), vo.getOrderNo(), vo.getUserOrderItemNo());
        if (ok == null || ok == 0) throw new RuntimeException("리뷰 작성 불가한 항목입니다.");

        // REVIEW INSERT (XML 정본 컬럼 준수)
        mapper.insertReview(vo);

        // USER_ORDER_ITEM.REVIEW_YN = 1
        mapper.markOrderItemReviewed(vo.getUserOrderItemNo());
    }

    @Override
    public List<UserReviewListRowVO> list(Long userNo) {
        return mapper.selectMyReviews(userNo);
    }

    @Override
    @Transactional
    public void delete(Long userNo, Long reviewNo) {
        // 리뷰는 삭제만 수행 (REVIEW_YN은 유지 — 테이블 구조상 리뷰-아이템 직접연결 컬럼 없음)
        mapper.deleteReview(reviewNo, userNo);
    }
}
