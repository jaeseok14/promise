package kr.or.ddit.user.coolSms.controller;

import kr.or.ddit.user.coolSms.service.CoolSmsService;
import net.nurigo.sdk.message.exception.NurigoBadRequestException;
import net.nurigo.sdk.message.response.SingleMessageSentResponse;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.security.SecureRandom;
import java.time.Instant;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@RestController
@RequestMapping("/api/react/sms")
@CrossOrigin("*")
public class CoolSmsController {

    private final CoolSmsService smsService;

    public CoolSmsController(CoolSmsService smsService) {
        this.smsService = smsService;
    }

    // ====== 아주 단순한 메모리 저장소 (시도횟수 X) ======
    private static final long TTL_SECONDS = 180; // 3분
    private static class Entry {
        String code;          // 데모용: 평문 저장 (운영에선 해시 권장)
        Instant expireAt;
        boolean verified;
    }
    private final Map<String, Entry> store = new ConcurrentHashMap<>();

    // ====== 발송 API ======
    @PostMapping("/send")
    public ResponseEntity<?> send(@RequestBody Map<String, String> req) throws NurigoBadRequestException {
        String rawTo = req.getOrDefault("to", "");
        String to = onlyDigits(rawTo);
        if (to.length() < 9) return bad("수신번호가 올바르지 않습니다.");

        String code = generateCode(6); // 6자리

        try {
            SingleMessageSentResponse res = smsService.sendVerificationCode(to, code);
            System.out.println("SMS QUEUED :: " + res);

            // 저장 (기존 코드 무효화 후 갱신)
            Entry e = new Entry();
            e.code = code;
            e.expireAt = Instant.now().plusSeconds(TTL_SECONDS);
            e.verified = false;
            store.put(to, e);

            return ok(Map.of("ok", true, "msg", "인증번호 발송 완료"));
        } catch (IllegalArgumentException e) {
            return bad(e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            return bad("문자 발송 중 서버 오류");
        }
    }

    // ====== 검증 API ======
    @PostMapping("/verify")
    public ResponseEntity<?> verify(@RequestBody Map<String, String> req) {
        String to = onlyDigits(req.getOrDefault("to", ""));
        String code = req.getOrDefault("code", "").trim();
        if (to.isBlank() || code.isBlank()) return bad("값이 누락되었습니다.");

        Entry e = store.get(to);
        if (e == null) return bad("코드가 존재하지 않습니다.");
        if (Instant.now().isAfter(e.expireAt)) {
            store.remove(to);
            return bad("인증 시간이 만료되었습니다.");
        }
        if (!e.code.equals(code)) return bad("인증번호가 일치하지 않습니다.");

        e.verified = true;   // 필요 시 회원가입 단계에서 이 값 확인
        store.put(to, e);    // 또는 사용 후 제거: store.remove(to);
        return ok(Map.of("ok", true, "msg", "인증되었습니다."));
    }

    // (선택) 현재 인증 상태 조회
    @GetMapping("/status")
    public ResponseEntity<?> status(@RequestParam String to) {
        String key = onlyDigits(to);
        Entry e = store.get(key);
        boolean alive = e != null && Instant.now().isBefore(e.expireAt);
        return ok(Map.of(
                "exists", e != null,
                "alive", alive,
                "verified", e != null && e.verified
        ));
    }

    // ====== 유틸 ======
    private String onlyDigits(String s) {
        return s == null ? "" : s.replaceAll("\\D", "");
    }

    private String generateCode(int len) {
        SecureRandom r = new SecureRandom();
        int base = (int) Math.pow(10, len - 1);
        return String.valueOf(r.nextInt(9 * base) + base);
    }

    private ResponseEntity<?> ok(Object body) { return ResponseEntity.ok(body); }
    private ResponseEntity<?> bad(String msg) { return ResponseEntity.badRequest().body(Map.of("ok", false, "msg", msg)); }
}
