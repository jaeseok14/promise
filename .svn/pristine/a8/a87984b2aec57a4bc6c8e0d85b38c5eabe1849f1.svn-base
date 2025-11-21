// src/main/java/kr/or/ddit/user/userPayment/service/impl/PaymentServiceImpl.java
package kr.or.ddit.user.userPayment.service.impl;

import kr.or.ddit.user.userPayment.external.TossClient;
import kr.or.ddit.user.userPayment.mapper.PaymentMapper;
import kr.or.ddit.user.userPayment.service.PaymentService;
import kr.or.ddit.user.userPayment.service.PendingOrderStore;
import kr.or.ddit.user.userPayment.vo.PaymentItemVO;
import kr.or.ddit.user.userPayment.vo.PaymentPrepareRequest;
import kr.or.ddit.user.userPayment.vo.PaymentVO;
import kr.or.ddit.user.userInfo.vo.UserAdresVO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.UUID;

@Service
@RequiredArgsConstructor
public class PaymentServiceImpl implements PaymentService {

    private final PaymentMapper paymentMapper;
    private final TossClient tossClient;
    private final PendingOrderStore pending;

    @Override
    public String createOrderId() {
        return "ORD-" + UUID.randomUUID().toString().substring(0, 12);
    }

    /** ✅ DB write 없음: 캐시에만 저장 */
    @Override
    public void savePendingOrder(String orderId, Long userNo, PaymentPrepareRequest req) {
        pending.put(orderId, userNo, req);
    }

    /** ✅ 결제 승인 성공시에만 주문/아이템/배송/결제 INSERT + 장바구니 정리 */
    @Override
    @Transactional
    public PaymentVO confirmAndSaveOrder(String paymentKey, String orderId, int amount, Long userNo) throws Exception {
        // 0) 캐시 검증
        PendingOrderStore.PendingOrder po = pending.get(orderId);
        if (po == null) throw new IllegalStateException("PENDING_NOT_FOUND");
        if (!po.getUserNo().equals(userNo)) throw new IllegalStateException("USER_MISMATCH");

        // 1) Toss 승인
        tossClient.confirmPayment(paymentKey, orderId, amount);

        // 2) 주소 보장
        Long effectiveAdresNo = null;
        PaymentPrepareRequest req = po.getReq();

        if (req.getUserAdresNo() != null) {
            Long ownerUserNo = paymentMapper.selectAddressOwnerUserNo(req.getUserAdresNo());
            if (ownerUserNo != null && ownerUserNo.equals(userNo)) {
                effectiveAdresNo = req.getUserAdresNo();
            }
        }
        if (effectiveAdresNo == null) {
            effectiveAdresNo = paymentMapper.selectSelectedUserAdresNo(userNo);
        }
        if (effectiveAdresNo == null) {
            Long anyAdresNo = paymentMapper.selectAnyUserAdresNo(userNo);
            if (anyAdresNo != null) {
                paymentMapper.updateClearSelectedAddresses(userNo);
                paymentMapper.updateSetSelectedAddress(userNo, anyAdresNo);
                effectiveAdresNo = anyAdresNo;
            }
        }
        if (effectiveAdresNo == null) {
            UserAdresVO base = paymentMapper.selectMemberBaseInfo(userNo);
            UserAdresVO vo = new UserAdresVO();
            vo.setUserNo(userNo);
            vo.setUserAdresNm("기본배송지");
            if (base != null) {
                vo.setBassAdres(base.getBassAdres());
                vo.setDetailAdres(base.getDetailAdres());
                vo.setZipNo(base.getZipNo());
                vo.setRecptrNm(base.getRecptrNm());
                vo.setRecptrMbtlnum(base.getRecptrMbtlnum());
                vo.setCommonEntrnPassword(base.getCommonEntrnPassword());
            }
            paymentMapper.updateClearSelectedAddresses(userNo);
            paymentMapper.insertUserAdresFromMember(vo);
            paymentMapper.updateSetSelectedAddress(userNo, vo.getUserAdresNo());
            effectiveAdresNo = vo.getUserAdresNo();
        }

        // 3) 주문/아이템/배송/결제 INSERT
        paymentMapper.insertUserOrder(userNo);
        if (req.getItems() != null) {
            for (PaymentItemVO item : req.getItems()) {
                paymentMapper.insertUserOrderItem(userNo, item);
            }
        }
        paymentMapper.insertUserDlvyInfo(userNo, effectiveAdresNo, req.getDlvyRequestMatter());
        paymentMapper.insertUserSetle(userNo, amount, "토스페이", "주문완료");
        paymentMapper.updateLatestUserOrderStatus(userNo, "주문완료");

        // 3-1) ✅ 장바구니 정리 (productNo 기준 수량 차감 → 0 이하면 삭제)
        if (req.getItems() != null) {
            for (PaymentItemVO it : req.getItems()) {
                if (it.getProductNo() != null && it.getQty() > 0) {
                    paymentMapper.decreaseCartQtyByProduct(userNo, it.getProductNo(), it.getQty());
                    paymentMapper.deleteZeroQtyCartItemByProduct(userNo, it.getProductNo());
                }
            }
        }

        // 4) 캐시 제거
        pending.remove(orderId);

        // 5) 최신 주문 상세 반환
        return paymentMapper.selectLatestOrderDetail(userNo);
    }

    @Override
    public PaymentVO getOrderDetail(Long orderNo) {
        return paymentMapper.selectOrderDetail(orderNo);
    }

    @Override
    @Transactional
    public boolean cancelOrder(Long orderNo, String reason) {
        PaymentVO order = paymentMapper.selectOrderDetail(orderNo);
        if (order == null || !"주문완료".equals(order.getUserOrderSttus())) return false;
        paymentMapper.updateUserOrderStatusByNo(orderNo, "주문취소");
        paymentMapper.insertUserOrderCancel(orderNo, order.getUserNo(), reason);
        return true;
    }
}
