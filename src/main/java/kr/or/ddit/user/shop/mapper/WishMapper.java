package kr.or.ddit.user.shop.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface WishMapper {

    Integer existsWish(@Param("userNo") Long userNo, @Param("prductNo") Long prductNo);

    int insertWish(@Param("userNo") Long userNo, @Param("prductNo") Long prductNo);

    int deleteWish(@Param("userNo") Long userNo, @Param("prductNo") Long prductNo);
}
