// PharmPickupController.java
package kr.or.ddit.pharmacist.pharmacistPickup.controller;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.websocket.Session;
import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.pharmacist.pharmacistPickup.service.IPharmPickupService;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.vo.BcncVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PickupVO;

@Controller
@RequestMapping("/pharmacist")
public class PharmPickupController {

    @Autowired private IPharmHomeService pharmHomeService;
    @Autowired private IPharmPickupService service;

    @GetMapping("/pickup")
    public String pickupPage(
            @RequestParam(value="mode", defaultValue="NEW") String mode,
            @RequestParam(value="from", required=false) String from,
            @RequestParam(value="to",   required=false) String to,
            @RequestParam(value="page", defaultValue="1") int page,
            Model model) {

    	BcncVO bcncVO = pharmHomeService.getBcncVO(
    			((kr.or.ddit.security.vo.CustomUser)
    					org.springframework.security.core.context.SecurityContextHolder
    					.getContext().getAuthentication().getPrincipal())
    			.getMember().getUserNo()
    			);
    	
        // 상단 배지
        Map<String,Object> badgeP = new HashMap<>();
        badgeP.put("mode","NEW");
        badgeP.put("bcncNo", bcncVO.getBcncNo());
//        badgeP.put("bcncNo",null);
        int badgeNew = service.selectPickupPageCount(badgeP);
        badgeP.put("mode","FINISH");
        badgeP.put("from", from);
        badgeP.put("to",   to);
        badgeP.put("bcncNo", bcncVO.getBcncNo());
//        badgeP.put("bcncNo", null);

        int badgeFinish = service.selectPickupPageCount(badgeP);

        // 페이징
        PaginationInfoVO<PickupVO> paging = new PaginationInfoVO<>(4, 4);
        paging.setCurrentPage(page);

        Map<String,Object> p = new HashMap<>();
        p.put("mode", mode);
        p.put("from", from);
        p.put("to",   to);
        p.put("startRow", paging.getStartRow());
        p.put("endRow",   paging.getEndRow());
        p.put("bcncNo", bcncVO.getBcncNo());
//        p.put("bcncNo", null);
        
        int total = service.selectPickupPageCount(p);
        paging.setTotalRecord(total);

        List<PickupVO> list = service.selectPickupPageList(p);
        paging.setDataList(list);


        paging.setScreenSize(4);
        paging.setBlockSize(4);

        // activeRange 계산
        String activeRange = "";
        if ("FINISH".equalsIgnoreCase(mode)) {
            LocalDate today = LocalDate.now();
            if (from == null || to == null || from.isBlank() || to.isBlank()) {
                activeRange = "today";
            } else {
                LocalDate f = LocalDate.parse(from);
                LocalDate t = LocalDate.parse(to);
                if (f.equals(today) && t.equals(today)) activeRange = "today";
                else if (f.equals(today.minusMonths(1)) && t.equals(today)) activeRange = "1m";
                else if (f.equals(today.minusMonths(3)) && t.equals(today)) activeRange = "3m";
                else if (f.equals(today.minusMonths(6)) && t.equals(today)) activeRange = "6m";
                else activeRange = "direct";
            }
        }

        model.addAttribute("pickupList", list);
        model.addAttribute("paging", paging);
        model.addAttribute("pagingHTML", paging.getPagingHTML());
        model.addAttribute("badgeNew", badgeNew);
        model.addAttribute("badgeFinish", badgeFinish);
        model.addAttribute("bcncVO", bcncVO);

        model.addAttribute("mode", mode);
        model.addAttribute("from", from);
        model.addAttribute("to", to);
        model.addAttribute("page", page);
        model.addAttribute("activeRange", activeRange);

        model.addAttribute("activeMenu", "pickup");
        return "pharmacist/pickup/pickup_management";
    }

    @PostMapping("/updatePickupItemSttus")
    @ResponseBody
    public ResponseEntity<Map<String,Object>> updatePickupItemSttus(
            @RequestParam("pickupItemNo") int pickupItemNo,
            @RequestParam("pickupItemSttus") String pickupItemSttus) {

        if (!("준비중".equals(pickupItemSttus) || "준비완료".equals(pickupItemSttus))) {
            Map<String,Object> bad = new HashMap<>();
            bad.put("ok", false);
            bad.put("error", "invalid status");
            return ResponseEntity.badRequest().body(bad);
        }
        Map<String,Object> p = new HashMap<>();
        p.put("pickupItemNo", pickupItemNo);
        p.put("pickupItemSttus", pickupItemSttus);
        int updated = service.updatePickupItemSttus(p);

        Map<String,Object> body = new HashMap<>();
        body.put("ok", updated > 0);
        body.put("updated", updated);
        return updated > 0 ? ResponseEntity.ok(body) : ResponseEntity.status(404).body(body);
    }

    /**
     * ✅ 취소 사유(pickupCanclResn)까지 함께 처리.
     */
    @PostMapping("/updatePickupSttus")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> updatePickupSttus(
            @RequestParam("pickupNo") int pickupNo,
            @RequestParam("pickupSttus") String pickupSttus,
            @RequestParam(value="pickupCanclResn", required=false) String pickupCanclResn,
            @AuthenticationPrincipal CustomUser user){

        Map<String,Object> p = new HashMap<>();
        p.put("pickupNo", pickupNo);
        p.put("pickupSttus", pickupSttus);

        // 취소면 사유/취소자 번호 포함
        if ("픽업취소".equals(pickupSttus)) {
            p.put("userNo", (user != null && user.getMember() != null) ? user.getMember().getUserNo() : 0);
            p.put("reason", pickupCanclResn);
        }

        int updated = service.updatePickupSttus(p);

        Map<String,Object> body = new HashMap<>();
        body.put("ok", updated > 0);
        body.put("updated", updated);
        return updated > 0 ? ResponseEntity.ok(body) : ResponseEntity.status(404).body(body);
    }

    @GetMapping("/pickup/{pickupNo}/items")
    @ResponseBody
    public ResponseEntity<?> pickupItems(@PathVariable int pickupNo){
    	BcncVO bcncVO = pharmHomeService.getBcncVO(
    			((kr.or.ddit.security.vo.CustomUser)
    					org.springframework.security.core.context.SecurityContextHolder
    					.getContext().getAuthentication().getPrincipal())
    			.getMember().getUserNo()
    			);
    	
    	Map<String, Object> p=new HashMap<>();
    	p.put("pickupNo",pickupNo);
    	p.put("bcncNo",bcncVO.getBcncNo());    	
//    	p.put("bcncNo",null);    	
        return ResponseEntity.ok(service.getPickupItems(p));
    }
}
