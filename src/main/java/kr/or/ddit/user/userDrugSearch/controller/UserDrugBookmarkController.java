package kr.or.ddit.user.userDrugSearch.controller;

import java.util.Map;

import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.user.userDrugSearch.service.IUserDrugSearchService;
import lombok.extern.slf4j.Slf4j;


@RestController
@RequestMapping("/api/react/drugs")
@Slf4j
public class UserDrugBookmarkController {

 private final IUserDrugSearchService service;
 public UserDrugBookmarkController(IUserDrugSearchService service) { this.service = service; }

 public static class BookmarkReq {
     public String prductNo;
     public String getPrductNo() { return prductNo; }
     public void setPrductNo(String prductNo) { this.prductNo = prductNo; }
 }

 // 북마크 목록 조회
 @GetMapping("/bookmarks")
 public ResponseEntity<?> bookmarks(@AuthenticationPrincipal CustomUser principal){
     if (principal == null) return ResponseEntity.status(401).body(Map.of("message","로그인 필요"));
     int userNo = principal.getMember().getUserNo();
     return ResponseEntity.ok(service.selectUserBookmarks(userNo));
 }

 // 북마크 추가
 @PostMapping("/bookmark")
 public ResponseEntity<?> bookmark(
         @RequestBody BookmarkReq req,
         @AuthenticationPrincipal CustomUser principal) {

     if (principal == null) return ResponseEntity.status(401).body(Map.of("message","로그인 필요"));
     if (req == null || req.prductNo == null) return ResponseEntity.badRequest().body(Map.of("message","prductNo 누락"));

     int userNo = principal.getMember().getUserNo();
     int cnt = service.insertUserSearchHist(userNo, req.prductNo);
     return ResponseEntity.ok(Map.of("ok", true, "count", cnt));
 }

 // 삭제: DELETE with body
 @DeleteMapping("/bookmark")
 public ResponseEntity<?> unbookmark(
         @RequestBody BookmarkReq req,
         @AuthenticationPrincipal CustomUser principal) {

     if (principal == null) return ResponseEntity.status(401).body(Map.of("message","로그인 필요"));
     if (req == null || req.prductNo == null) return ResponseEntity.badRequest().body(Map.of("message","prductNo 누락"));

     int userNo = principal.getMember().getUserNo();
     int cnt = service.deleteUserSearchHist(userNo, req.prductNo);
     return ResponseEntity.ok(Map.of("ok", true, "count", cnt));
 }
	/*
	 * // 일부 프록시 환경에서 DELETE body가 막힐 수 있으므로 PathVariable 버전도 같이 열어두면 안정적
	 * 
	 * @DeleteMapping("/bookmark/{prductNo}") public ResponseEntity<?>
	 * unbookmarkPath(
	 * 
	 * @PathVariable String prductNo,
	 * 
	 * @AuthenticationPrincipal CustomUser principal) {
	 * 
	 * if (principal == null) return
	 * ResponseEntity.status(401).body(Map.of("message","로그인 필요")); int userNo =
	 * principal.getMember().getUserNo(); int cnt =
	 * service.deleteUserSearchHist(userNo, prductNo); return
	 * ResponseEntity.ok(Map.of("ok", true, "count", cnt)); }
	 */
}
