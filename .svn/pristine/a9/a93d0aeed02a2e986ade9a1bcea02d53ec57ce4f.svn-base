package kr.or.ddit.user.shop.mapper;

import kr.or.ddit.user.shop.vo.ItemSummaryVO;
import kr.or.ddit.user.shop.vo.ReviewBriefVO;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface ProductMapper {
    List<ItemSummaryVO> searchItems(Map<String,Object> param);
    ItemSummaryVO selectItem(Map<String,Object> param);
    List<ReviewBriefVO> selectItemReviews(Map<String,Object> param);
    int insertReviewReport(Map<String, Object> reportData);
    int hideReview(long reviewNo);
}
