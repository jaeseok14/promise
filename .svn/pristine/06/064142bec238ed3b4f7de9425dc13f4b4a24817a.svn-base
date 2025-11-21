
package kr.or.ddit.user.userDrugSearch.controller;

import lombok.Data;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

// DeepLService 는 네가 만든 서비스(bean) 위치에 맞게 import

@RestController
@RequestMapping("/api/react")
@CrossOrigin("*")
@RequiredArgsConstructor
@Slf4j
public class UserDrugTranslateController {

    private final DeepLService deepLService;

    @PostMapping("/translate")
    public ResponseEntity<TranslateRes> translate(@RequestBody TranslateReq req) {
        String text = req.text == null ? "" : req.text.trim();
        if (text.isEmpty()) {
            return ResponseEntity.badRequest().body(new TranslateRes(""));
        }
        String src = (req.source == null || req.source.isBlank()) ? "KO" : req.source.toUpperCase();
        String tgt = (req.target == null || req.target.isBlank()) ? "EN" : req.target.toUpperCase();

        String out = deepLService.translate(text, src, tgt);
        return ResponseEntity.ok(new TranslateRes(out));
    }

    @Data
    public static class TranslateReq {
        private String text;    // 원문
        private String source;  // 예: "KO"
        private String target;  // 예: "EN"
    }

    @Data
    public static class TranslateRes {
        public TranslateRes(String text) { this.text = text; }
        private String text;    // 번역 결과
    }
}
