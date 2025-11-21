package kr.or.ddit.user.userOrder.controller;

import java.security.Principal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.user.userOrder.service.UserOrderService;
import kr.or.ddit.user.userOrder.vo.OrderItemVO;
import kr.or.ddit.user.userOrder.vo.OrderVO;
import kr.or.ddit.user.userOrder.vo.ReturnRequestVO;

@RestController
@CrossOrigin("*")
public class UserOrderController {

    @Autowired
    private UserOrderService userOrderService;

    @GetMapping("/api/react/orders")
    public List<OrderVO> list(Principal principal){
        Long userNo = userOrderService.resolveUserNo(principal);
        return userOrderService.getOrdersWithItems(userNo);
    }

    @GetMapping("/api/react/orders/{orderNo}/items")
    public List<OrderItemVO> items(@PathVariable("orderNo") Long orderNo, Principal principal){
        Long userNo = userOrderService.resolveUserNo(principal);
        return userOrderService.getOrderItems(userNo, orderNo);
    }

    @PostMapping("/api/react/orders/{orderNo}/return")
    public Object requestReturn(@PathVariable("orderNo") Long orderNo,
                                @RequestBody ReturnRequestVO req,
                                Principal principal){
        Long userNo = userOrderService.resolveUserNo(principal);
        userOrderService.requestReturn(userNo, orderNo, req);
        return java.util.Collections.singletonMap("ok", Boolean.TRUE);
    }
}
