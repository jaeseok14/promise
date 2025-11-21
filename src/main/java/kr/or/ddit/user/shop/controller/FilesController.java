// src/main/java/kr/or/ddit/user/shop/controller/FilesController.java
package kr.or.ddit.user.shop.controller;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import kr.or.ddit.user.shop.service.FilesService;
import kr.or.ddit.user.shop.vo.FileInfoVO;

import java.io.InputStream;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/react/files")
@RequiredArgsConstructor
@CrossOrigin("*")
public class FilesController {

    private final FilesService filesService;

    // 예) /document/attachfile
    @Value("${app.files.public-base-url:}")
    private String publicBaseUrl;

    // 예) D:/team3/document/attachfile
    @Value("${app.files.local-root:}")
    private String localRoot;

    /** 썸네일: 그룹 첫 파일 (상단 리스트/카트에서 사용) */
    @GetMapping("/thumbnail/{fileGroupNo}")
    @ResponseStatus(HttpStatus.OK)
    public void thumbnail(@PathVariable("fileGroupNo") Long fileGroupNo,
                          HttpServletResponse resp) {
        FileInfoVO f = filesService.getFirstFile(fileGroupNo);
        if (f == null || f.getFileNm() == null || f.getFileNm().isBlank()) {
            redirect(resp, "/img/img/default_main.png");
            return;
        }
        // D:/team3/document/attachfile/htfs/{group}/{FILE_NM}
        Path p = toLocalPath("htfs", String.valueOf(fileGroupNo), f.getFileNm());
        if (p != null && Files.isRegularFile(p)) {
            streamFile(resp, p);
            return;
        }
        redirect(resp, buildPublicUrl("htfs", String.valueOf(fileGroupNo), f.getFileNm()));
    }

    /** 상세 화면 상단 갤러리: 폴더 내 파일 목록 반환 → API 스트림 경로 반환 */
    @GetMapping("/images/{fileGroupNo}")
    public List<String> images(@PathVariable("fileGroupNo") Long fileGroupNo) {
        List<FileInfoVO> list = filesService.getFiles(fileGroupNo);
        return list.stream()
                .map(f -> buildApiStreamUrl("htfs", String.valueOf(fileGroupNo), f.getFileNm()))
                .collect(Collectors.toList());
    }

    /** 상세 이미지 단건 스트리밍 (DB의 DETAIL_IMAGE_PATH 전용: 파일명만 받아 처리) */
    @GetMapping("/detail/{fileName}")
    @ResponseStatus(HttpStatus.OK)
    public void detail(@PathVariable("fileName") String fileName,
                       HttpServletResponse resp) {
        if (fileName == null || fileName.isBlank()) {
            redirect(resp, "/img/img/default_detail.png");
            return;
        }
        Path p = toLocalPath("htfs", "detail", fileName);
        if (p != null && Files.isRegularFile(p)) {
            streamFile(resp, p);
            return;
        }
        redirect(resp, buildPublicUrl("htfs", "detail", fileName));
    }

    /** 임의 파일 스트리밍 (정적 매핑 없이도 이미지 제공)
     *   GET /api/react/files/stream/{type}/{group}/{fileName}
     *   예) /api/react/files/stream/htfs/381/a.jpg
     */
    @GetMapping("/stream/{type}/{group}/{fileName}")
    @ResponseStatus(HttpStatus.OK)
    public void stream(@PathVariable("type") String type,
                       @PathVariable("group") String group,
                       @PathVariable("fileName") String fileName,
                       HttpServletResponse resp) {
        if (isBlank(type) || isBlank(group) || isBlank(fileName)) {
            redirect(resp, "/img/img/default_main.png");
            return;
        }
        Path p = toLocalPath(type, group, fileName);
        if (p != null && Files.isRegularFile(p)) {
            streamFile(resp, p);
            return;
        }
        String pub = buildPublicUrl(type, group, fileName);
        if (!isBlank(publicBaseUrl)) {
            redirect(resp, pub);
        } else {
            redirect(resp, "/img/img/default_main.png");
        }
    }

    /* ---------------- helpers ---------------- */

    private boolean isBlank(String s){ return s == null || s.trim().isEmpty(); }

    private void redirect(HttpServletResponse resp, String url) {
        resp.setStatus(302);
        resp.setHeader("Location", encodePath(url));
    }

    private String buildPublicUrl(String... segments) {
        String base = (publicBaseUrl == null) ? "" : publicBaseUrl.trim();
        StringBuilder sb = new StringBuilder();
        if (!base.isEmpty()) {
            for (String s : base.replace("\\", "/").split("/+")) {
                if (s == null || s.isBlank()) continue;
                sb.append('/').append(encodeSeg(s));
            }
        }
        if (segments != null) {
            for (String seg : segments) {
                if (seg == null || seg.isBlank()) continue;
                for (String s : seg.replace("\\", "/").split("/+")) {
                    if (s.isBlank()) continue;
                    sb.append('/').append(encodeSeg(s));
                }
            }
        }
        if (sb.length() == 0) sb.append('/');
        return sb.toString();
    }

    /** API 경로(상대경로) 생성 */
    private String buildApiStreamUrl(String... segments){
        StringBuilder sb = new StringBuilder();
        sb.append("/api/react/files/stream");
        if (segments != null) {
            for (String seg : segments) {
                if (seg == null || seg.isBlank()) continue;
                for (String s : seg.replace("\\", "/").split("/+")) {
                    if (s.isBlank()) continue;
                    sb.append('/').append(encodeSeg(s));
                }
            }
        }
        return sb.toString();
    }

    private String encodeSeg(String v) {
        String enc = URLEncoder.encode(v, StandardCharsets.UTF_8);
        return enc.replace("+", "%20");
    }

    private String encodePath(String raw) {
        String[] parts = raw.replace("\\", "/").split("/+");
        StringBuilder sb = new StringBuilder();
        for (String part : parts) {
            if (part.isBlank()) continue;
            sb.append('/').append(encodeSeg(part));
        }
        return sb.length() == 0 ? "/" : sb.toString();
    }

    private Path toLocalPath(String... segments) {
        if (localRoot == null || localRoot.isBlank()) return null;
        Path p = Paths.get(localRoot);
        for (String s : segments) {
            if (s == null || s.isBlank()) continue;
            for (String sub : s.replace("\\", "/").split("/+")) {
                if (sub.isBlank()) continue;
                p = p.resolve(sub);
            }
        }
        return p.normalize();
    }

    private void streamFile(HttpServletResponse resp, Path file) {
        try {
            String ctype = Files.probeContentType(file);
            if (ctype == null) ctype = "application/octet-stream";
            resp.setStatus(200);
            resp.setContentType(ctype);
            resp.setHeader("Cache-Control", "public, max-age=3600");
            try (InputStream in = Files.newInputStream(file);
                 OutputStream out = resp.getOutputStream()) {
                in.transferTo(out);
            }
        } catch (Exception e) {
            redirect(resp, "/img/img/default_detail.png");
        }
    }
}
