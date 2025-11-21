package kr.or.ddit.user.shop.mapper;

import org.apache.ibatis.annotations.Mapper;
import java.util.List;
import kr.or.ddit.user.shop.vo.BestVO;

@Mapper   // ⭐ 꼭 붙여야 스프링이 빈으로 인식
public interface BestMapper {
    List<BestVO> selectBestProducts();
}
