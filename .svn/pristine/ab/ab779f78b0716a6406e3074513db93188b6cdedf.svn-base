package kr.or.ddit.user.shop.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface CartMapper {

    Long selectUserCartNo(@Param("userNo") Long userNo);
    int insertUserCart(@Param("userNo") Long userNo);
    int mergeCartItem(@Param("userCartNo") Long userCartNo,
                      @Param("prductNo") String prductNo,
                      @Param("qty") Integer qty);

    // 조회/수정/삭제
    List<Map<String,Object>> selectCartItemsByUser(@Param("userNo") Long userNo);
    int updateCartItemQty(@Param("userNo") Long userNo,
                          @Param("userCartItemNo") Long userCartItemNo,
                          @Param("qty") Integer qty);
    int deleteCartItem(@Param("userNo") Long userNo,
                       @Param("userCartItemNo") Long userCartItemNo);
    int deleteCartItems(@Param("userNo") Long userNo,
                        @Param("ids") List<Long> userCartItemNos);

    // 최근 주문
    List<Map<String,Object>> selectRecentOrderedProducts(@Param("userNo") Long userNo,
                                                         @Param("months") int months,
                                                         @Param("limit") int limit);

    // 배지용 합계
    Integer selectCartCount(@Param("userNo") Long userNo);
}
