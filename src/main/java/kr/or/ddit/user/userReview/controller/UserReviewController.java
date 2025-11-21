package kr.or.ddit.user.userReview.controller;

import java.security.Principal;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import kr.or.ddit.user.userReview.service.UserReviewService;
import kr.or.ddit.user.userReview.vo.UserReviewListRowVO;
import kr.or.ddit.user.userReview.vo.UserReviewWriteVO;

@RestController
@CrossOrigin("*")
@RequestMapping("/api/react/reviews")
public class UserReviewController {

    @Autowired
    private UserReviewService service;

    @PostMapping
    public Object write(@RequestBody UserReviewWriteVO vo, Principal principal){
        Long userNo = service.resolveUserNo(principal);
        vo.setUserNo(userNo);
        service.write(vo);
        return Map.of("ok", Boolean.TRUE);
    }

    @GetMapping
    public List<UserReviewListRowVO> list(Principal principal){
        Long userNo = service.resolveUserNo(principal);
        return service.list(userNo);
    }

    @DeleteMapping("/{reviewNo}")
    public Object delete(@PathVariable("reviewNo") Long reviewNo, Principal principal){
        Long userNo = service.resolveUserNo(principal);
        service.delete(userNo, reviewNo);
        return Map.of("ok", Boolean.TRUE);
    }
}
