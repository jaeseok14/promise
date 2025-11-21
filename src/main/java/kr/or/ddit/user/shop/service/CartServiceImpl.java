package kr.or.ddit.user.shop.service;

import java.util.List;
import java.util.Map;

public interface CartServiceImpl {

    // 담기(기존)
    void addToCart(Long userNo, String prductNo, Integer qty);

    // 조회/수정/삭제
    List<Map<String,Object>> getMyCart(Long userNo);
    void setCartItemQty(Long userNo, Long userCartItemNo, Integer qty);
    void deleteCartItem(Long userNo, Long userCartItemNo);
    void deleteCartItems(Long userNo, List<Object> userCartItemNos);

    // 최근 주문 상품
    List<Map<String,Object>> getRecentOrderedProducts(Long userNo, int months, int limit);

    // 배지용 총 수량
    int getCartCount(Long userNo);
}
