// src/main/java/kr/or/ddit/user/userOrder/service/impl/UserOrderServiceImpl.java
package kr.or.ddit.user.userOrder.service.impl;

import java.security.Principal;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Service;

import kr.or.ddit.user.userOrder.mapper.UserOrderMapper;
import kr.or.ddit.user.userOrder.service.UserOrderService;
import kr.or.ddit.user.userOrder.vo.OrderItemVO;
import kr.or.ddit.user.userOrder.vo.OrderVO;
import kr.or.ddit.user.userOrder.vo.ReturnRequestVO;

@Service
public class UserOrderServiceImpl implements UserOrderService {

    @Autowired
    private UserOrderMapper mapper;

    @Override
    public Long resolveUserNo(Principal principal) {
        if (principal instanceof Authentication) {
            Object p = ((Authentication) principal).getPrincipal();
            try {
                java.lang.reflect.Method m = p.getClass().getMethod("getMember");
                Object member = m.invoke(p);
                java.lang.reflect.Method m2 = member.getClass().getMethod("getUserNo");
                Object no = m2.invoke(member);
                if (no != null) return Long.valueOf(no.toString());
            } catch (Exception e) { }
        }
        throw new RuntimeException("USER_NO 확인 실패");
    }

    @Override
    public List<OrderVO> getOrdersWithItems(Long userNo) {
        List<OrderVO> list = mapper.selectOrders(userNo);

        // ✅ 기존 로직 유지: 아이템 주입
        if (list != null) {
            for (OrderVO o : list) {
                List<OrderItemVO> items = mapper.selectOrderItems(userNo, o.getUserOrderNo());
                o.setItems(items);
            }
        }

        // ✅ 추가 로직: 마이페이지/주문내역 공통 규칙 필터
        // - 주문완료 / 배송중: 항상 노출
        // - 그 외 상태: 상태 변경일(없으면 주문일자)로부터 7일 이내만 노출
        List<OrderVO> filtered = new ArrayList<>();
        if (list != null) {
            final long now = System.currentTimeMillis();
            for (OrderVO o : list) {
                String st = safe(o.getUserOrderSttus());
                if ("주문완료".equals(st) || "배송중".equals(st)) {
                    filtered.add(o);
                    continue;
                }
                Date base = (o.getUserOrderSttusDt() != null) ? o.getUserOrderSttusDt() : o.getUserOrderDt();
                if (base == null) {
                    // 기준일이 없으면 숨기지 않음(보수적 허용)
                    filtered.add(o);
                    continue;
                }
                long diffMs = now - base.getTime();
                if (diffMs < 0) diffMs = 0; // 미래값 방지
                long diffDays = diffMs / (1000L * 60 * 60 * 24);
                if (diffDays <= 7) {
                    filtered.add(o);
                }
            }
        }
        return filtered;
    }

    private static String safe(Object v) {
        return v == null ? "" : v.toString();
    }

    @Override
    public List<OrderItemVO> getOrderItems(Long userNo, Long orderNo) {
        return mapper.selectOrderItems(userNo, orderNo);
    }

    @Override
    public void requestReturn(Long userNo, Long orderNo, ReturnRequestVO req) {
        mapper.insertReturnMaster(orderNo, req.getReason(), req.getReasonDetail());
        mapper.updateOrderStatusToReturnRequested(userNo, orderNo);
    }
}
