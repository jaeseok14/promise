package kr.or.ddit.user.shop.service;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import lombok.RequiredArgsConstructor;
import kr.or.ddit.user.shop.mapper.CartMapper;

@Service
@RequiredArgsConstructor
public class CartService implements CartServiceImpl {

    private final CartMapper cartMapper;

    @Override
    @Transactional
    public void addToCart(Long userNo, String prductNo, Integer qty) {
        if (qty == null || qty < 1) qty = 1;
        Long cartNo = cartMapper.selectUserCartNo(userNo);
        if (cartNo == null) {
            cartMapper.insertUserCart(userNo);
            cartNo = cartMapper.selectUserCartNo(userNo);
        }
        cartMapper.mergeCartItem(cartNo, prductNo, qty);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Map<String, Object>> getMyCart(Long userNo) {
        if (userNo == null) return List.of();
        return cartMapper.selectCartItemsByUser(userNo);
    }

    @Override
    @Transactional
    public void setCartItemQty(Long userNo, Long userCartItemNo, Integer qty) {
        if (qty == null || qty < 1) qty = 1;
        cartMapper.updateCartItemQty(userNo, userCartItemNo, qty);
    }

    @Override
    @Transactional
    public void deleteCartItem(Long userNo, Long userCartItemNo) {
        cartMapper.deleteCartItem(userNo, userCartItemNo);
    }

    @Override
    @Transactional
    public void deleteCartItems(Long userNo, List<Object> userCartItemNos) {
        if (userCartItemNos == null || userCartItemNos.isEmpty()) return;
        List<Long> ids = new ArrayList<>();
        for (Object o : userCartItemNos) {
            try { ids.add(Long.valueOf(String.valueOf(o))); } catch(Exception ignore){}
        }
        if (!ids.isEmpty()) cartMapper.deleteCartItems(userNo, ids);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Map<String, Object>> getRecentOrderedProducts(Long userNo, int months, int limit) {
        if (months <= 0) months = 3;
        if (limit <= 0) limit = 7;
        return cartMapper.selectRecentOrderedProducts(userNo, months, limit);
    }

    @Override
    @Transactional(readOnly = true)
    public int getCartCount(Long userNo) {
        Integer v = cartMapper.selectCartCount(userNo);
        return v == null ? 0 : v.intValue();
    }
}
