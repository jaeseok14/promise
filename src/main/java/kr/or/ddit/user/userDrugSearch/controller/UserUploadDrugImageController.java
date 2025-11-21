// src/main/java/kr/or/ddit/user/userDrugSearch/controller/UserUploadDrugImageController.java
package kr.or.ddit.user.userDrugSearch.controller;

import java.io.IOException;
import java.util.Map;

import org.springframework.http.*;
import org.springframework.util.*;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.user.userDrugSearch.controller.MultipartInputStreamFileResource;
import lombok.extern.slf4j.Slf4j;

@RestController
@RequestMapping("/api/react/drugs")
@CrossOrigin("*")
@Slf4j
public class UserUploadDrugImageController {

    private static final String FLASK_URL = "http://192.168.36.120:5000/predict";

    // 번호 → 제품명 매핑
    private static final Map<String,String> NO_TO_NAME = Map.of(
        "29002","오피큐탄연질캡슐",
        "34342","웰러드연질캡슐",
        "37990","멀티큐텐플러스정",
        "39916","유니테리드정",
        "40792","디아셀캡슐",
        "40837","듀오스타정"
    );

    @PostMapping(value="/upload",
                 consumes=MediaType.MULTIPART_FORM_DATA_VALUE,//보낼타입 파일업로드
                 produces=MediaType.APPLICATION_JSON_VALUE)// 받을 타입 json
    public ResponseEntity<Map<String,String>> photoName(@RequestParam("file") MultipartFile file) throws IOException {
        // Flask로 파일 전달
        HttpHeaders headers = new HttpHeaders(); //Flask 서버에 보낼 요청 헤더 생성 //Flask는 Python의 마이크로 웹 프레임워크
        headers.setContentType(MediaType.MULTIPART_FORM_DATA);
        MultiValueMap<String,Object> body = new LinkedMultiValueMap<>();
        body.add("file", new MultipartInputStreamFileResource(file.getInputStream(), file.getOriginalFilename()));
        HttpEntity<MultiValueMap<String,Object>> req = new HttpEntity<>(body, headers);
        
        //JSON으로 받는다
        RestTemplate rt = new RestTemplate();
        ResponseEntity<Map> resp = rt.postForEntity(FLASK_URL, req, Map.class);

        //넘버만 뽑기
        String no = resp.getBody() != null ? String.valueOf(resp.getBody().get("prediction")) : "";
        

        String name = NO_TO_NAME.getOrDefault(no, "");
        log.info("flask no={}, mapped name={}", no, name);
        return ResponseEntity.ok(Map.of(
            "raw", no,         // 번호
            "name", name       // 이름(매핑 성공 시)
        ));
    }
}
