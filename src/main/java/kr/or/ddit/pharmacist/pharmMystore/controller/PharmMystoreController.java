package kr.or.ddit.pharmacist.pharmMystore.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import jakarta.servlet.http.HttpSession;
import kr.or.ddit.admin.adminMember.service.IAdminMemberService;
import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.security.vo.CustomUser; // 프로젝트 경로에 맞춤
import kr.or.ddit.vo.BcncVO;
import kr.or.ddit.vo.MemberVO;
import lombok.extern.slf4j.Slf4j;

@Controller
@Slf4j

@RequestMapping("/pharmacist/store")
public class PharmMystoreController {

    @Autowired
    private IAdminMemberService memberService;
    @Autowired
    private IPharmHomeService iPharmHomeService;

    /** SSR 화면: member/categories/bsnTimes 바인딩 */
    @GetMapping({"", "/"})
    public String view(@AuthenticationPrincipal CustomUser principal,
                       HttpSession session,
                       Model model) {
        int userNo = resolveLoginUserNo(principal, session);
        
        BcncVO businessConnectionVO = iPharmHomeService.getBcncVO(userNo);
		
        MemberVO m = memberService.getPharmDetailByUserNo(userNo);
        if (m == null) throw new IllegalStateException("약국 정보를 찾을 수 없습니다. userNo=" + userNo);

        model.addAttribute("activeMenu", "store");
        model.addAttribute("bcncVO", businessConnectionVO);
        model.addAttribute("member", m);
        model.addAttribute("categories", memberService.getCategoriesForBcnc(m.getBcncNo()));
        model.addAttribute("bsnTimes",  memberService.getBsnTimes(m.getBcncNo()));

        log.info("[my-store] view userNo={}, bcncNo={}", m.getUserNo(), m.getBcncNo());
        return "pharmacist/myStore/my_store";
    }

    /** 로그인 기본정보(JSON) — JS 보정용 */
    @GetMapping("/me")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> me(@AuthenticationPrincipal CustomUser principal,
                                                  HttpSession session) {
    	
        int userNo = safeUserNo(principal, session);
        if (userNo == 0) {
            return ResponseEntity.status(401).body(Map.of("error", "NO_LOGIN"));
        }
        MemberVO me = memberService.getPharmDetailByUserNo(userNo);
        int bcncNo = (me != null ? me.getBcncNo() : 0);
        return ResponseEntity.ok(Map.of("userNo", userNo, "bcncNo", bcncNo));
    }

    /** 기본/카테고리 저장 */
    @PostMapping(path = {"", "/"}, consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public ResponseEntity<Map<String, Object>> saveBase(@RequestBody MemberVO vo,
                                                        @AuthenticationPrincipal CustomUser principal,
                                                        HttpSession session) {
        int loginUserNo = resolveLoginUserNo(principal, session);
        if (vo.getUserNo() == 0) vo.setUserNo(loginUserNo);

        if (vo.getBcncNo() == 0) {
            MemberVO me = memberService.getPharmDetailByUserNo(vo.getUserNo());
            if (me == null) throw new IllegalStateException("약국 정보를 찾을 수 없습니다. userNo=" + vo.getUserNo());
            vo.setBcncNo(me.getBcncNo());
        }

        memberService.savePharm(vo);
        log.info("[my-store] saveBase OK userNo={}, bcncNo={}, ctgryNos={}", vo.getUserNo(), vo.getBcncNo(), vo.getCtgryNos());
        return ResponseEntity.ok(Map.of("result", "OK"));
    }

    /** 영업시간 저장(배치) */
    @PostMapping(value = {"/bsn-times", "/bsntimes"}, consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public ResponseEntity<Map<String, Object>> saveTimes(@RequestBody List<MemberVO> times,
                                                         @AuthenticationPrincipal CustomUser principal,
                                                         HttpSession session) {
        int userNo = resolveLoginUserNo(principal, session);
        MemberVO me = memberService.getPharmDetailByUserNo(userNo);
        if (me == null) throw new IllegalStateException("약국 정보를 찾을 수 없습니다. userNo=" + userNo);

        memberService.upsertBsnTimeBatch(me.getBcncNo(), times);
        log.info("[my-store] saveTimes OK userNo={}, bcncNo={}, items={}", userNo, me.getBcncNo(), (times==null?0:times.size()));
        return ResponseEntity.ok(Map.of("result", "OK"));
    }

    /* ===== 내부 유틸 ===== */

    /** Security 우선 → 세션 보조 → 없으면 예외 */
    private int resolveLoginUserNo(CustomUser principal, HttpSession session) {
        int n = safeUserNo(principal, session);
        if (n > 0) return n;
        throw new IllegalStateException("NO_LOGIN");
    }

    /** 실패 시 0 반환 */
    private int safeUserNo(CustomUser principal, HttpSession session) {
        // A) Security(CustomUser) 우선 — 너가 예시에서 쓰던 방식
        if (principal != null && principal.getMember() != null && principal.getMember().getUserNo() > 0) {
            return principal.getMember().getUserNo();
        }
        // B) 세션 보조
        Object login = session.getAttribute("loginMember");
        if (login instanceof MemberVO mv && mv.getUserNo() > 0) {
            return mv.getUserNo();
        }
        return 0;
    }
}
