package kr.or.ddit.user.userPickup.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.vo.PickupProductVO;

@Mapper
public interface PickupProductMapper {
    List<PickupProductVO> searchProducts(@Param("keyword") String keyword);
}

