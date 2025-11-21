package kr.or.ddit.user.userDrugSearch.controller;

import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.Resource;
import org.springframework.http.CacheControl;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import lombok.extern.slf4j.Slf4j;

@RestController
@RequestMapping("/api/react/tts")
@CrossOrigin("*")
@Slf4j
public class UserDrugTTSController {

    @Autowired
    private UserDrugTTSService ttsService;

    @PostMapping(
        value = "/speak",
        consumes = {
            MediaType.APPLICATION_FORM_URLENCODED_VALUE,
            MediaType.MULTIPART_FORM_DATA_VALUE,
            MediaType.APPLICATION_JSON_VALUE
        },
        produces = "audio/wav"
    )
    public ResponseEntity<Resource> synthesize(
            @RequestParam(value = "text", required = false) String text,
            @RequestBody(required = false) Map<String, Object> body 
    ) {
    	log.info("text" + text);
        if ((text == null || text.isBlank()) && body != null) {
            Object t = body.get("text");
            if (t != null) text = String.valueOf(t);
        }
        if (text == null || text.isBlank()) {
            return ResponseEntity.badRequest().build();
        }

        Resource audio = ttsService.synthesize(text.trim());

        return ResponseEntity.ok()
                .contentType(MediaType.parseMediaType("audio/wav"))
                .header(HttpHeaders.CONTENT_DISPOSITION, "inline; filename=\"tts.wav\"")
                .cacheControl(CacheControl.noStore())
                .body(audio);
    }
}
