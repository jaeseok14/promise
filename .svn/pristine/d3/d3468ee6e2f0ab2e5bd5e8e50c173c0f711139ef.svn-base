package kr.or.ddit.user.userOrder.service;

import java.security.Principal;
import java.util.List;

import kr.or.ddit.user.userOrder.vo.OrderItemVO;
import kr.or.ddit.user.userOrder.vo.OrderVO;
import kr.or.ddit.user.userOrder.vo.ReturnRequestVO;

public interface UserOrderService {
    Long resolveUserNo(Principal principal);
    List<OrderVO> getOrdersWithItems(Long userNo);
    List<OrderItemVO> getOrderItems(Long userNo, Long orderNo);
    void requestReturn(Long userNo, Long orderNo, ReturnRequestVO req);
}
