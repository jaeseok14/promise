package kr.or.ddit.user.shop.controller;

import kr.or.ddit.user.shop.service.ShopService;
import kr.or.ddit.user.shop.vo.ItemSummaryVO;
import kr.or.ddit.user.shop.vo.ReviewBriefVO;
import kr.or.ddit.security.vo.CustomUser;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/react/shop")
@CrossOrigin("*")
public class ShopController {

    private final ShopService shopService;

    public ShopController(ShopService shopService) {
        this.shopService = shopService;
    }

    @GetMapping("/items")
    public List<ItemSummaryVO> items(@RequestParam(name = "cate", defaultValue = "") String cate,
                                     @RequestParam(name = "q", defaultValue = "") String q,
                                     @RequestParam(name = "page", defaultValue = "1") int page,
                                     @RequestParam(name = "size", defaultValue = "10") int size,
                                     Authentication authentication) {
        Long userNo = null;
        if (authentication != null && authentication.isAuthenticated()
                && authentication.getPrincipal() instanceof CustomUser cu) {
            userNo = Long.valueOf(cu.getMember().getUserNo());
        }

        int offset = Math.max(0, (page - 1) * size);

        Map<String, Object> param = new HashMap<>();
        param.put("cate", cate);
        param.put("q", q);
        param.put("offset", offset);
        param.put("size", size);
        param.put("userNo", userNo); // null 허용

        return shopService.searchItems(param);
    }

    @GetMapping("/item")
    public ItemSummaryVO item(@RequestParam("no") String prductNo,  // VARCHAR2(50) → String
                              Authentication authentication) {
        Long userNo = null;
        if (authentication != null && authentication.isAuthenticated()
                && authentication.getPrincipal() instanceof CustomUser cu) {
            userNo = Long.valueOf(cu.getMember().getUserNo());
        }

        Map<String, Object> param = new HashMap<>();
        // 매퍼에서는 #{prductNo} 를 사용하므로 키 이름을 prductNo 로 맞춘다
        param.put("prductNo", prductNo);
        param.put("userNo", userNo); // null이면 비로그인

        return shopService.getItem(param);
    }
    @GetMapping("/item/reviews")
    public List<ReviewBriefVO> itemReviews(@RequestParam("no") String prductNo) {
        Map<String, Object> param = new HashMap<>();
        param.put("prductNo", prductNo); // XML 키와 일치
        return shopService.getItemReviews(param);
    }
    
    @PostMapping("/item/review/report")
    public Map<String, String> reportReview(@RequestBody Map<String, Object> reportData, Authentication authentication) {
        if (authentication == null || !authentication.isAuthenticated() || !(authentication.getPrincipal() instanceof CustomUser)) {
            throw new IllegalStateException("로그인이 필요합니다.");
        }

        CustomUser cu = (CustomUser) authentication.getPrincipal();
        Long userNo = Long.valueOf(cu.getMember().getUserNo());

        reportData.put("userNo", userNo); // 신고자 번호 추가

        shopService.reportReview(reportData);

        Map<String, String> result = new HashMap<>();
        result.put("message", "success");
        return result;
    }
}
