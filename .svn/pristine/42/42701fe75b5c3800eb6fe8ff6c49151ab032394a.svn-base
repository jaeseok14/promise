package kr.or.ddit.user.shop.service;

import kr.or.ddit.user.shop.vo.ItemSummaryVO;
import kr.or.ddit.user.shop.vo.ReviewBriefVO;

import java.util.List;
import java.util.Map;

public interface ShopService {
    List<ItemSummaryVO> searchItems(Map<String,Object> param);
    ItemSummaryVO getItem(Map<String,Object> param);
    List<ReviewBriefVO> getItemReviews(Map<String,Object> param);
    void reportReview(Map<String, Object> reportData);
}
