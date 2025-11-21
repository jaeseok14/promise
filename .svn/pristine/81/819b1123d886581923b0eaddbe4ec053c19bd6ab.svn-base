package kr.or.ddit.user.shop.service;

import kr.or.ddit.user.shop.mapper.ProductMapper;
import kr.or.ddit.user.shop.vo.ItemSummaryVO;
import kr.or.ddit.user.shop.vo.ReviewBriefVO;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;

@Service
public class ShopServiceImpl implements ShopService {

    private final ProductMapper productMapper;
    public ShopServiceImpl(ProductMapper productMapper){ this.productMapper = productMapper; }

    @Override
    public List<ItemSummaryVO> searchItems(Map<String, Object> param) {
        return productMapper.searchItems(param);
    }
    
    @Override
    public ItemSummaryVO getItem(Map<String, Object> param) {
        return productMapper.selectItem(param);
    }
    @Override
    public List<ReviewBriefVO> getItemReviews(Map<String, Object> param) {
        return productMapper.selectItemReviews(param);
    }
    
    @Override
    @Transactional // ★ 신고 등록과 리뷰 숨김 처리를 하나의 트랜잭션으로 묶음
    public void reportReview(Map<String, Object> reportData) {
        // 1. STTEMNT_BBS 테이블에 신고 내역 등록
        productMapper.insertReviewReport(reportData);

        // 2. REVIEW 테이블의 EXPSR_YN을 0으로 업데이트
        long reviewNo = Long.parseLong(String.valueOf(reportData.get("sttemntTrgetNo")));
        productMapper.hideReview(reviewNo);
    }
}
