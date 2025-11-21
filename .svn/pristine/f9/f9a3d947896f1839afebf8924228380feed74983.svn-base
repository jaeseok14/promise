package kr.or.ddit.user.userMap.controller;

import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import kr.or.ddit.security.util.TokenProvider;
import kr.or.ddit.user.userMap.service.MapDetailService;
import kr.or.ddit.user.userMap.service.MapReportService;
import kr.or.ddit.vo.MapDetailVO;
import kr.or.ddit.vo.SingoVO;

@RestController
@RequestMapping("/api/react/map")
@RequiredArgsConstructor
@CrossOrigin("*")
public class MapDetailController {

    private final MapDetailService detailService;
    private final MapReportService reportService;
    private final TokenProvider provider;

    // 공개 상세
    @GetMapping("/detail")
    public ResponseEntity<MapDetailVO> detail(@RequestParam("bcncNo") Integer bcncNo){
        MapDetailVO vo = detailService.getDetail(bcncNo);
        if (vo == null) return ResponseEntity.notFound().build();
        return ResponseEntity.ok(vo);
    }

    // 신고 (컨트롤러에서 직접 인증)
    @PostMapping("/report")
    public ResponseEntity<?> report(@RequestBody SingoVO body, HttpServletRequest request){
        String auth = request.getHeader("Authorization");
        if (auth == null || !auth.startsWith("Bearer ")) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
        }
        Integer userNo;
        try {
            userNo = provider.getUserNo(auth.substring(7));
            if (userNo == null) return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
        }

        // 신고자/기본값
        body.setUserNo(userNo);
        if (body.getCnfirmYn() == null) body.setCnfirmYn(0);

        int cnt = reportService.saveReport(body);
        return (cnt > 0) ? ResponseEntity.ok().build()
                         : ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("insert failed");
    }
}
