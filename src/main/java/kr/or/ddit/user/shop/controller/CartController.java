// src/main/java/kr/or/ddit/user/shop/controller/CartController.java
package kr.or.ddit.user.shop.controller;

import java.util.List;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import kr.or.ddit.user.shop.mapper.AuthMapper;
import kr.or.ddit.user.shop.service.CartService;

@RestController
@RequestMapping("/api/react/cart")
@RequiredArgsConstructor
@CrossOrigin("*")
public class CartController {

    private final CartService cartService;
    private final AuthMapper authMapper;

    /* =========================
     * 장바구니 추가
     *  - body 키: prductNo | productNo 둘 다 허용
     * ========================= */
    @PostMapping
    @PreAuthorize("isAuthenticated()")
    @ResponseStatus(HttpStatus.OK)
    public void add(@RequestBody Map<String,Object> body, Authentication auth, HttpServletRequest req) {
        Long userNo = requireUserNo(auth);
        Object pn = body.containsKey("prductNo") ? body.get("prductNo") : body.get("productNo");
        String prductNo = String.valueOf(pn);
        Integer qty = asInt(body.getOrDefault("qty", 1));
        cartService.addToCart(userNo, prductNo, qty);
    }

    /* =========================
     * 내 장바구니 목록
     * ========================= */
    @GetMapping
    @PreAuthorize("isAuthenticated()")
    public List<Map<String,Object>> myCart(Authentication auth) {
        Long userNo = requireUserNo(auth);
        return cartService.getMyCart(userNo);
    }

    /* =========================
     * 배지용: 장바구니 총 개수
     * ========================= */
    @GetMapping("/count")
    @PreAuthorize("isAuthenticated()")
    public int cartCount(Authentication auth) {
        Long userNo = requireUserNo(auth);
        return cartService.getCartCount(userNo);
    }

    /* =========================
     * 수량(절대값) 변경
     *  - PATCH를 허용 못하는 CORS 환경을 위해 POST도 제공
     * ========================= */
    @PatchMapping("/qty")
    @PreAuthorize("isAuthenticated()")
    @ResponseStatus(HttpStatus.OK)
    public void setQtyPatch(@RequestBody Map<String,Object> body, Authentication auth) {
        setQtyCommon(body, auth);
    }

    @PostMapping("/qty")
    @PreAuthorize("isAuthenticated()")
    @ResponseStatus(HttpStatus.OK)
    public void setQtyPost(@RequestBody Map<String,Object> body, Authentication auth) {
        setQtyCommon(body, auth);
    }

    private void setQtyCommon(Map<String,Object> body, Authentication auth) {
        Long userNo = requireUserNo(auth);
        Long userCartItemNo = asLong(body.get("userCartItemNo"));
        Integer qty = asInt(body.get("qty"));
        cartService.setCartItemQty(userNo, userCartItemNo, qty);
    }

    /* =========================
     * 장바구니 단건 삭제
     *  - 기본 DELETE + POST 폴백
     * ========================= */
    @DeleteMapping("/item")
    @PreAuthorize("isAuthenticated()")
    @ResponseStatus(HttpStatus.OK)
    public void deleteOne(@RequestBody Map<String,Object> body, Authentication auth) {
        deleteOneCommon(body, auth);
    }

    @PostMapping("/item-delete")
    @PreAuthorize("isAuthenticated()")
    @ResponseStatus(HttpStatus.OK)
    public void deleteOneByPost(@RequestBody Map<String,Object> body, Authentication auth) {
        deleteOneCommon(body, auth);
    }

    private void deleteOneCommon(Map<String,Object> body, Authentication auth) {
        Long userNo = requireUserNo(auth);
        Long userCartItemNo = asLong(body.get("userCartItemNo"));
        cartService.deleteCartItem(userNo, userCartItemNo);
    }

    /* =========================
     * 장바구니 다건 삭제
     *  - 기본 DELETE + POST 폴백
     * ========================= */
    @DeleteMapping("/items")
    @PreAuthorize("isAuthenticated()")
    @ResponseStatus(HttpStatus.OK)
    public void deleteMany(@RequestBody Map<String,Object> body, Authentication auth) {
        deleteManyCommon(body, auth);
    }

    @PostMapping("/items-delete")
    @PreAuthorize("isAuthenticated()")
    @ResponseStatus(HttpStatus.OK)
    public void deleteManyByPost(@RequestBody Map<String,Object> body, Authentication auth) {
        deleteManyCommon(body, auth);
    }

    @SuppressWarnings("unchecked")
    private void deleteManyCommon(Map<String,Object> body, Authentication auth) {
        Long userNo = requireUserNo(auth);
        List<Object> raw = (List<Object>) body.get("userCartItemNos");
        cartService.deleteCartItems(userNo, raw);
    }

    /* =========================
     * 최근 주문 상품 (최근 N개월, 최대 limit)
     * ========================= */
    @GetMapping("/recent")
    @PreAuthorize("isAuthenticated()")
    public List<Map<String,Object>> recentProducts(@RequestParam(name="months", defaultValue="3") int months,
                                                   @RequestParam(name="limit", defaultValue="7") int limit,
                                                   Authentication auth) {
        Long userNo = requireUserNo(auth);
        return cartService.getRecentOrderedProducts(userNo, months, limit);
    }

    /* ------------------ helpers ------------------ */
    private Long requireUserNo(Authentication auth){
        if (auth == null) throw new RuntimeException("UNAUTHORIZED");
        String loginId = auth.getName();
        if (loginId == null || loginId.isBlank()) throw new RuntimeException("UNAUTHORIZED");
        Long userNo = authMapper.selectUserNoByLoginId(loginId);
        if (userNo == null) throw new RuntimeException("UNAUTHORIZED");
        return userNo;
    }
    private Long asLong(Object v){ return Long.valueOf(String.valueOf(v)); }
    private Integer asInt(Object v){
        try { return Integer.valueOf(String.valueOf(v)); }
        catch(Exception e){ return 1; }
    }
}
