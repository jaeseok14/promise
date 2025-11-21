// src/main/java/kr/or/ddit/user/userPayment/mapper/PaymentMapper.java
package kr.or.ddit.user.userPayment.mapper;

import kr.or.ddit.user.userPayment.vo.PaymentItemVO;
import kr.or.ddit.user.userPayment.vo.PaymentVO;
import kr.or.ddit.user.userInfo.vo.UserAdresVO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface PaymentMapper {

    // 주문/결제 관련
    void insertUserOrder(@Param("userNo") Long userNo);
    void insertUserOrderItem(@Param("userNo") Long userNo, @Param("item") PaymentItemVO item);
    void insertUserDlvyInfo(@Param("userNo") Long userNo,
                            @Param("userAdresNo") Long userAdresNo,
                            @Param("dlvyRequestMatter") String dlvyRequestMatter);
    void insertUserSetle(@Param("userNo") Long userNo,
                         @Param("amount") int amount,
                         @Param("method") String method,
                         @Param("status") String status);
    void updateLatestUserOrderStatus(@Param("userNo") Long userNo,
                                     @Param("status") String status);

    PaymentVO selectLatestOrderDetail(@Param("userNo") Long userNo);
    PaymentVO selectOrderDetail(@Param("orderNo") Long orderNo);

    void updateUserOrderStatusByNo(@Param("orderNo") Long orderNo,
                                   @Param("status") String status);
    void insertUserOrderCancel(@Param("orderNo") Long orderNo,
                               @Param("userNo") Long userNo,
                               @Param("reason") String reason);

    // 주소 관련
    Long selectAddressOwnerUserNo(@Param("userAdresNo") Long userAdresNo);
    Long selectSelectedUserAdresNo(@Param("userNo") Long userNo);
    Long selectAnyUserAdresNo(@Param("userNo") Long userNo);
    UserAdresVO selectMemberBaseInfo(@Param("userNo") Long userNo);
    void updateClearSelectedAddresses(@Param("userNo") Long userNo);
    void updateSetSelectedAddress(@Param("userNo") Long userNo, @Param("userAdresNo") Long userAdresNo);
    int insertUserAdresFromMember(UserAdresVO vo);

    // 장바구니 정리
    int decreaseCartQtyByProduct(@Param("userNo") Long userNo,
                                 @Param("productNo") String productNo,
                                 @Param("qty") int qty);
    int deleteZeroQtyCartItemByProduct(@Param("userNo") Long userNo,
                                       @Param("productNo") String productNo);
}
