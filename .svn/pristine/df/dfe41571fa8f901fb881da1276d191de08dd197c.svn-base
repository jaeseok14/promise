package kr.or.ddit.user.coolSms.service;

import net.nurigo.sdk.NurigoApp;
import net.nurigo.sdk.message.model.Message;
import net.nurigo.sdk.message.request.SingleMessageSendingRequest;
import net.nurigo.sdk.message.response.SingleMessageSentResponse;
import net.nurigo.sdk.message.service.DefaultMessageService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

@Service
public class CoolSmsService {

    private final DefaultMessageService messageService;
    private final String fromNumber; // ✅ 숫자만(하이픈X)으로 주입

    public CoolSmsService(
            @Value("${solapi.api-key}") String apiKey,
            @Value("${solapi.api-secret}") String apiSecret,
            @Value("${solapi.from-number}") String fromNumber // properties에서 숫자만으로 관리
    ) {
        this.messageService = NurigoApp.INSTANCE.initialize(apiKey, apiSecret, "https://api.solapi.com");
        this.fromNumber = onlyDigits(fromNumber); // 혹시 하이픈이 있어도 정리
    }

    public SingleMessageSentResponse sendVerificationCode(String to, String code) {
        String toDigits = onlyDigits(to);

        if (!fromNumber.matches("^0\\d{9,10}$")) {
            throw new IllegalArgumentException("발신번호 형식 오류(숫자만 10~11자리). properties 확인 요망");
        }
        if (!toDigits.matches("^0\\d{9,10}$")) {
            throw new IllegalArgumentException("수신번호 형식 오류(숫자만 10~11자리).");
        }

        Message message = new Message();
        message.setFrom(fromNumber);   // ✅ 콘솔에 승인된 번호와 숫자만으로 일치
        message.setTo(toDigits);
        message.setText("[Promise] 인증번호는 " + code + " 입니다. (3분 내 입력)");

        SingleMessageSentResponse res =
                this.messageService.sendOne(new SingleMessageSendingRequest(message));

        // 디버깅 로그
        System.out.println("SOLAPI SEND RESULT :: " + res);

        return res;
    }

    private String onlyDigits(String s) {
        return s == null ? "" : s.replaceAll("\\D", "");
    }
    
    public SingleMessageSentResponse sendTemporaryPassword(String to, String tempPw) {
        String toDigits = onlyDigits(to);

        if (!fromNumber.matches("^0\\d{9,10}$")) {
            throw new IllegalArgumentException("발신번호 형식 오류(숫자만 10~11자리). properties 확인 요망");
        }
        if (!toDigits.matches("^0\\d{9,10}$")) {
            throw new IllegalArgumentException("수신번호 형식 오류(숫자만 10~11자리).");
        }

        Message message = new Message();
        message.setFrom(fromNumber);
        message.setTo(toDigits);
        message.setText("[Promise] 임시비밀번호: " + tempPw + "\n로그인 후 반드시 변경해주세요.");

        SingleMessageSentResponse res =
                this.messageService.sendOne(new SingleMessageSendingRequest(message));

        System.out.println("SOLAPI SEND RESULT :: " + res);
        return res;
    }

}
