// src/main/java/kr/or/ddit/user/userWish/mapper/UserWishMapper.java
package kr.or.ddit.user.userWish.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.user.userWish.vo.WishItemVO;

@Mapper
public interface UserWishMapper {
    List<WishItemVO> selectWishItemsByUserNo(@Param("userNo") Long userNo);
    Integer existsWish(@Param("userNo") Long userNo, @Param("productNo") String productNo);
    int insertWish(@Param("userNo") Long userNo, @Param("productNo") String productNo);
    int deleteWish(@Param("userNo") Long userNo, @Param("productNo") String productNo);
}
