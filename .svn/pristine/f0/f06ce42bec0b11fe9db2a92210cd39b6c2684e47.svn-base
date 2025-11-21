package kr.or.ddit.pharmacist.pharmacistPayMiss.service;

import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.client.RestTemplate;

import com.fasterxml.jackson.databind.ObjectMapper;

import kr.or.ddit.pharmacist.pharmacistPayMiss.mapper.IPharmacistPayMissMapper;
import kr.or.ddit.pharmacist.pharmacistPayMiss.vo.PharmMissVO;
import kr.or.ddit.pharmacist.pharmacistPayMiss.vo.PharmacistPayMissVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
@Transactional
public class PharmacistPayMissServiceImpl implements IPharmacistPayMissService {
	
	@Autowired
	private IPharmacistPayMissMapper iPharmacistPayMissMapper;
	
	private final RestTemplate restTemplate = new RestTemplate();

	@Autowired
	private ObjectMapper objectMapper;
	
	@Value("${toss.secret-key:test_gsk_docs_OaPz8L5KdmQXkzRz3y47BMw6}")
	private String tossSecretKey;
	
	// 미수금 데이터 가져오기
	@Override
	public List<PharmacistPayMissVO> selectPayMissData(int userNo) {
		
		return iPharmacistPayMissMapper.selectPayMissData(userNo);
	}
	
	// 결제 처리
	@Override
	public PharmMissVO confirmAndSave(PharmMissVO param, int userNo) {
//		int bcncNo = iPharmacistPayMissMapper.findBcncNoByUserNo(userNo);
//   	 if (bcncNo == 0) {
//   		 throw new IllegalStateException("약국정보가 없습니다. 약국을 등록해 주세요");
//   	 }

		log.debug("param : {}", param);
		
		PharmMissVO toss = callTossConfirm(param);

       if (!"DONE".equalsIgnoreCase(toss.getStatus()))
           throw new IllegalStateException("토스 승인 실패: " + toss.getStatus());

       if (toss.getTotalAmount() == null || !toss.getTotalAmount().equals(param.getAmount()))
           throw new IllegalStateException("승인 금액 불일치");

       String remark = (param.getRemark() != null ? param.getRemark() + " | " : "")
               + "orderId=" + toss.getOrderId() + ", paymentKey=" + param.getPaymentKey();

       // ★ 중복 방지: paymentKey로 기존 이력 있는지 체크 권장 (예: EXISTS SELECT)
       // if (mapper.existsPaymentKey(req.getPaymentKey()) > 0) return toss;
       
       String method = null;
       log.debug("toss : {}", toss);
       if("카카오페이".equals(toss.getEasyPay().get("provider"))){
    	   method = "kakao";
       }else if("토스페이".equals(toss.getEasyPay().get("provider"))) {
    	   method = "tose";
       }
       log.debug("method : {}", method);
		/* log.debug("methodPay : {}", toss.getEasyPay().get("provider")); */
       
       Map<String, Object> data = new HashMap<>();
       data.put("userNo", userNo);
       log.debug("method : {}", toss.getEasyPay().get("provider"));
       data.put("amount", (param.getAmount()));
       iPharmacistPayMissMapper.updateBcncMiss(data);
       for(int i=0; i<param.getBcncSetleDetailNo().size(); i++) { 
    		data.put("bcncSetleDetailNo", (param.getBcncSetleDetailNo()).get(i));
       		data.put("method", method);
       		data.put("bcncOrderNo", (param.getBcncOrderNo().get(i)));
       		data.put("setlePc", (param.getSetlePc().get(i)));
       		iPharmacistPayMissMapper.updateBcncSetleDetail(data);
       		iPharmacistPayMissMapper.updateBcncSetle(data);
       		iPharmacistPayMissMapper.updateBcncOrder(data);
       		iPharmacistPayMissMapper.insertUnclamtHist(data);
       		
       }
       
		/*
		 * iPharmacistPayMissMapper.insertPointHistoryCharge( bcncNo,
		 * toss.getTotalAmount(), remark, null, null );
		 * iPharmacistPayMissMapper.increaseBcncPoint(bcncNo, toss.getTotalAmount());
		 */

       return toss;
	}

	
	@Override
    public PharmMissVO callTossConfirm(PharmMissVO param) {
        String url = "https://api.tosspayments.com/v1/payments/confirm";

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        String basicAuth = java.util.Base64.getEncoder()
                .encodeToString((tossSecretKey + ":").getBytes(StandardCharsets.UTF_8));
        headers.set(HttpHeaders.AUTHORIZATION, "Basic " + basicAuth);

        HttpEntity<PharmMissVO> entity = new HttpEntity<>(param, headers);
        ResponseEntity<byte[]> res = restTemplate.exchange(url, org.springframework.http.HttpMethod.POST ,entity, byte[].class);

        if (!res.getStatusCode().is2xxSuccessful()) {
            throw new IllegalStateException("토스 confirm 실패: " + res.getStatusCode());
        }

        try {
            return objectMapper.readValue(res.getBody(), PharmMissVO.class);
        } catch (Exception e) {
            throw new RuntimeException("토스 응답 파싱 실패", e);
        }
    }

}
