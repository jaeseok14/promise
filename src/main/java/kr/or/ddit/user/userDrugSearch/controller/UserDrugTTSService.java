package kr.or.ddit.user.userDrugSearch.controller;

import java.util.Map;

import org.springframework.core.io.ByteArrayResource;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

@Service
public class UserDrugTTSService {

    private final RestTemplate restTemplate = new RestTemplate();

    public Resource synthesize(String text) {
        String url = "http://192.168.36.120:5002/synthesize";  // Flask 주소

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);

        Map<String, String> requestBody = Map.of("text", text);
        HttpEntity<Map<String, String>> request = new HttpEntity<>(requestBody, headers);

        // ✅ byte[]로 받고
        ResponseEntity<byte[]> response = restTemplate.exchange(
                url,
                HttpMethod.POST,
                request,
                byte[].class
        );

        byte[] body = response.getBody();
        if (body == null) body = new byte[0];

        // ✅ ByteArrayResource로 감싸서 반환
        return new ByteArrayResource(body) {
            @Override
            public String getFilename() { return "tts.wav"; }
        };
    }
}
