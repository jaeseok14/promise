package kr.or.ddit.pharmacist.pharmPoint.service;

import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import kr.or.ddit.pharmacist.pharmPoint.mapper.IPharmPointMapper;
import kr.or.ddit.vo.PharmPointVO;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.codec.binary.Base64;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.client.RestTemplate;

import java.nio.charset.StandardCharsets;

@Service
@Slf4j
public class PharmPointServiceImpl implements IPharmPointService {

	@Autowired
	private IPharmPointMapper mapper;

	private final RestTemplate restTemplate = new RestTemplate();

	@Autowired
	private ObjectMapper objectMapper;
	
	@Value("${toss.secret-key:test_gsk_docs_OaPz8L5KdmQXkzRz3y47BMw6}")
	private String tossSecretKey;

    @Transactional
    @Override
    public PharmPointVO confirmAndSave(PharmPointVO req, int userNo) {

    	int bcncNo = mapper.findBcncNoByUserNo(userNo);
    	 if (bcncNo == 0) {
    		 throw new IllegalStateException("약국정보가 없습니다. 약국을 등록해 주세요");
    	 }

        PharmPointVO toss = callTossConfirm(req);

        if (!"DONE".equalsIgnoreCase(toss.getStatus()))
            throw new IllegalStateException("토스 승인 실패: " + toss.getStatus());

        if (toss.getTotalAmount() == null || !toss.getTotalAmount().equals(req.getAmount()))
            throw new IllegalStateException("승인 금액 불일치");

        String remark = (req.getRemark() != null ? req.getRemark() + " | " : "")
                + "orderId=" + toss.getOrderId() + ", paymentKey=" + req.getPaymentKey();

        // ★ 중복 방지: paymentKey로 기존 이력 있는지 체크 권장 (예: EXISTS SELECT)
        // if (mapper.existsPaymentKey(req.getPaymentKey()) > 0) return toss;

        mapper.insertPointHistoryCharge(
                bcncNo,
                toss.getTotalAmount(),
                remark,
                null,
                null
        );
        mapper.increaseBcncPoint(bcncNo, toss.getTotalAmount());

        return toss;
    }

    @Override
    public PharmPointVO callTossConfirm(PharmPointVO vo) {
        String url = "https://api.tosspayments.com/v1/payments/confirm";

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        String basicAuth = java.util.Base64.getEncoder()
                .encodeToString((tossSecretKey + ":").getBytes(StandardCharsets.UTF_8));
        headers.set(HttpHeaders.AUTHORIZATION, "Basic " + basicAuth);

        HttpEntity<PharmPointVO> entity = new HttpEntity<>(vo, headers);
        ResponseEntity<String> res = restTemplate.postForEntity(url, entity, String.class);

        if (!res.getStatusCode().is2xxSuccessful()) {
            throw new IllegalStateException("토스 confirm 실패: " + res.getStatusCode());
        }

        try {
            return objectMapper.readValue(res.getBody(), PharmPointVO.class);
        } catch (Exception e) {
            throw new RuntimeException("토스 응답 파싱 실패", e);
        }
    }
    
    
    @Override
    public int getCurrentPoint(int userNo) {
        return mapper.selectCurrentPoint(userNo);
    }
}
