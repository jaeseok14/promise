package kr.or.ddit.user.userOrder.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.user.userOrder.vo.OrderItemVO;
import kr.or.ddit.user.userOrder.vo.OrderVO;

@Mapper
public interface UserOrderMapper {

    List<OrderVO> selectOrders(@Param("userNo") Long userNo);

    List<OrderItemVO> selectOrderItems(@Param("userNo") Long userNo, @Param("orderNo") Long orderNo);

    void insertReturnMaster(@Param("orderNo") Long orderNo,
                            @Param("reason") String reason,
                            @Param("reasonDetail") String reasonDetail);

    void updateOrderStatusToReturnRequested(@Param("userNo") Long userNo, @Param("orderNo") Long orderNo);
}
