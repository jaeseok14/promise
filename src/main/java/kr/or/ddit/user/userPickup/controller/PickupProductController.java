package kr.or.ddit.user.userPickup.controller;

import java.util.List;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.user.userPickup.service.PickupProductService;
import kr.or.ddit.vo.PickupProductVO;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/react")              // ← 클래스레벨은 /api/react
@RequiredArgsConstructor
@CrossOrigin("*")
public class PickupProductController {

    private final PickupProductService pickupProductService;

    // 최종 엔드포인트: GET /api/react/products?q=...&limit=20
    @GetMapping("/products")
    public List<PickupProductVO> autocomplete(
            @RequestParam("q") String keyword,
            @RequestParam(value = "limit", required = false, defaultValue = "20") int limit) {
        return pickupProductService.autocomplete(keyword);
    }
}