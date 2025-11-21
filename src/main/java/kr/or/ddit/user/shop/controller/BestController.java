// src/main/java/kr/or/ddit/user/shop/controller/BestController.java
package kr.or.ddit.user.shop.controller;

import java.util.List;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.user.shop.service.BestService;
import kr.or.ddit.user.shop.vo.BestVO;
import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/react/best")
@RequiredArgsConstructor
@CrossOrigin("*")
public class BestController {

    private final BestService bestService;

    @GetMapping("/list")
    public List<BestVO> list() {
        return bestService.getBestProducts();
    }
}
