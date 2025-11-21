package kr.or.ddit.admin.adminMember.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.admin.adminMember.service.IAdminMemberService;
import kr.or.ddit.vo.MemberVO;
import lombok.extern.slf4j.Slf4j;

@Controller
@Slf4j
@RequestMapping("/admin")
public class AdminMemberController {

	@Autowired
	private IAdminMemberService memberService;

	// 기존 SSR 엔드포인트 그대로 유지
	@GetMapping("/memberList")
	public String list(@RequestParam(value = "userTy", required = false) String userTy,
			@RequestParam(value = "field", required = false) String field,
			@RequestParam(value = "keyword", required = false) String keyword,
			@RequestParam(value = "status", required = false) String status, Model model) {
		if (userTy == null || userTy.isBlank())
			userTy = "user";
		if (field == null || field.isBlank())
			field = "all";
		if (keyword == null)
			keyword = "";

		Map<String, Object> params = new HashMap<>();
		params.put("userTy", userTy);
		params.put("field", field);
		params.put("keyword", keyword);
		params.put("status", status);

		List<MemberVO> list = memberService.selectMemberList(params);
		model.addAttribute("memberList", list);

		Map<String, Integer> countByTy = memberService.countByUserTy();

		// User
		model.addAttribute("cntUser", countByTy.getOrDefault("user", 0));
		model.addAttribute("cntUserUse", countByTy.getOrDefault("userUse", 0));
		model.addAttribute("cntUserStop", countByTy.getOrDefault("userStop", 0));
		model.addAttribute("cntUserOut", countByTy.getOrDefault("userOut", 0));

		// Pharm
		model.addAttribute("cntPharm", countByTy.getOrDefault("pharm", 0));
		model.addAttribute("cntPharmUse", countByTy.getOrDefault("pharmUse", 0));
		model.addAttribute("cntPharmStop", countByTy.getOrDefault("pharmStop", 0));
		model.addAttribute("cntPharmOut", countByTy.getOrDefault("pharmOut", 0));

		// Admin(=Staff)
		model.addAttribute("cntStaff", countByTy.getOrDefault("admin", 0));
		model.addAttribute("cntStaffUse", countByTy.getOrDefault("adminUse", 0));
		model.addAttribute("cntStaffStop", countByTy.getOrDefault("adminStop", 0));
		model.addAttribute("cntStaffOut", countByTy.getOrDefault("adminOut", 0));

		model.addAttribute("selUserTy", userTy);
		model.addAttribute("selField", field);
		model.addAttribute("selKeyword", keyword);
		
		model.addAttribute("activeMenu","member");
		return "admin/member/member_list";
	}

	// JSON API
	

	@GetMapping("/memberDetail1")
	public String detail1(@RequestParam("userNo") int userNo, Model model) {
		MemberVO m = memberService.selectMemberByNo(userNo);
		model.addAttribute("member", m);
		return "admin/member/member1_detail";

	}

	// 약사
	@GetMapping("/memberDetail2")
	public String detail2(@RequestParam("userNo") int userNo, Model model) {
	    MemberVO m = memberService.getPharmDetailByUserNo(userNo);
	    model.addAttribute("member", m);
	    List<MemberVO> categories = memberService.getCategoriesForBcnc(m.getBcncNo());
	    model.addAttribute("categories", categories);

	    // 영업시간 목록 (MemberVO의 day/beginTime/closTime/ceckYn/hvofYn/rm만 채워진 리스트)
	    model.addAttribute("bsnTimes", memberService.getBsnTimes(m.getBcncNo()));
	    return "admin/member/member2_detail";
	}

	// ===== 관리자 상세
	@GetMapping("/memberDetail3")
	public String detail3(@RequestParam("userNo") int userNo, Model model) {
	    MemberVO m = memberService.getAdminDetailByUserNo(userNo); // EMP_INFO + DEPT 조인 버전
	    model.addAttribute("member", m);
	    model.addAttribute("deptList", memberService.selectDeptAll()); 
	    return "admin/member/member3_detail";
	}


	@PostMapping(value = "/pharm/{userNo}")
	@ResponseBody
	public ResponseEntity<Map<String, Object>> savePharm(@PathVariable int userNo, @RequestBody MemberVO body) {
		body.setUserNo(userNo);
		memberService.savePharm(body);
		return ResponseEntity.ok(Map.of("result", "OK"));
	}
	
	
	@PostMapping(value = "/user/{userNo}")
	@ResponseBody
	public ResponseEntity<Map<String, Object>> saveUser(@PathVariable int userNo, @RequestBody MemberVO body) {
	    body.setUserNo(userNo);
	    memberService.saveUser(body); 
	    return ResponseEntity.ok(Map.of("result", "OK"));
	}
	

	// 수정
	@PutMapping("/admins/{userNo}")
	@ResponseBody
	public Map<String, Object> updateAdmin(
	        @PathVariable int userNo,
	        @RequestBody MemberVO payload // 부분 업데이트용
	){
	    payload.setUserNo(userNo);
	    memberService.updateAdmin(payload); // MBER + (선택) EMP_INFO
	    return Map.of("ok", true);
	}
	
	// 퇴사수정
	@PutMapping("/admins/{userNo}/retire")
	@ResponseBody
	public Map<String,Object> retire(
	        @PathVariable int userNo,
	        @RequestBody Map<String,String> body
	){
	    String retireDe = body.get("retireDe"); // yyyyMMdd
	    log.info(retireDe+"-----------------------------------------");
	    memberService.retireAdmin(userNo, retireDe); // EMP_INFO만
	    return Map.of("ok", true);
	}

	
	@PostMapping(value = "/pharm/{bcncNo}/bsn-times")
	@ResponseBody
	public ResponseEntity<Map<String, Object>> saveBsnTimes(@PathVariable int bcncNo,
	                                                        @RequestBody List<MemberVO> times) {
	    memberService.upsertBsnTimeBatch(bcncNo, times);
	    return ResponseEntity.ok(Map.of("result", "OK"));
	}

	
	@ResponseBody
	@PostMapping(value = "/admin", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
	public Map<String, Object> createAdminRest(@RequestBody MemberVO vo){
	    memberService.createAdmin(vo);
	    return Map.of("result", "OK");
	}

	
	@ResponseBody
	@GetMapping(value = "/dept/all", produces = MediaType.APPLICATION_JSON_VALUE)
	public List<Map<String, Object>> deptAll() {
	    return memberService.selectDeptAll();  // ← Mapper의 selectDeptAll() 그대로 사용
	}

	
	
	
	//포인트---------
	@GetMapping("/pharm/{bcncNo}/points")
	@ResponseBody
	public Map<String,Object> pointList(
	        @PathVariable int bcncNo,
	        @RequestParam(defaultValue="1") int page,
	        @RequestParam(defaultValue="10") int size){

	    List<MemberVO.PointDtl> list = memberService.getPointDtls(bcncNo, page, size);
	    int total = memberService.countPointDtls(bcncNo);

	    return Map.of("list", list, "total", total, "page", page, "size", size);
	}
	
	
	@GetMapping("/memberListApi")
	@ResponseBody
	public Map<String, Object> memberListApi(
	        @RequestParam(value = "userTy", required = false) String userTy, // "user"|"pharm"|"admin"
	        @RequestParam(value = "field", required = false) String field,   // "all"|"id"|"name"
	        @RequestParam(value = "keyword", required = false) String keyword,
	        @RequestParam(value = "status", required = false) String status,
	        @RequestParam(value = "page", defaultValue = "1") int page,
	        @RequestParam(value = "size", defaultValue = "20") int size
	) {
	    if (field == null) field = "all";
	    if (keyword == null) keyword = "";

	    Map<String, Object> params = new HashMap<>();
	    params.put("userTy", userTy); // null이면 전체이지만, 아래 로직에서 탭별 쿼리 사용
	    params.put("field", field);
	    params.put("keyword", keyword);
	    params.put("status", status);

	    int offset = (Math.max(page,1) - 1) * Math.max(size,1);
	    params.put("offset", offset);
	    params.put("limit",  Math.max(size,1));

	    // 목록 + 총건수
	    List<MemberVO> list = memberService.selectMemberList(params);
	    int total = memberService.countMemberList(params);

	    Map<String, Integer> countByTy = memberService.countByUserTy();

	    Map<String, Object> body = new HashMap<>();
	    body.put("memberList", list);
	    body.put("total", total);
	    body.put("page", page);
	    body.put("size", size);
	    body.put("counts", Map.of(
	            "user",  countByTy.getOrDefault("user", 0),
	            "pharm", countByTy.getOrDefault("pharm", 0),
	            "admin", countByTy.getOrDefault("admin", 0)
	    ));
	    body.put("subCounts", Map.of(
	            "userUse",  countByTy.getOrDefault("userUse", 0),
	            "userStop", countByTy.getOrDefault("userStop", 0),
	            "userOut",  countByTy.getOrDefault("userOut", 0),

	            "pharmUse",  countByTy.getOrDefault("pharmUse", 0),
	            "pharmStop", countByTy.getOrDefault("pharmStop", 0),
	            "pharmOut",  countByTy.getOrDefault("pharmOut", 0),

	            "adminUse",  countByTy.getOrDefault("adminUse", 0),
	            "adminStop", countByTy.getOrDefault("adminStop", 0),
	            "adminOut",  countByTy.getOrDefault("adminOut", 0)
	    ));
	    return body;
	}


}