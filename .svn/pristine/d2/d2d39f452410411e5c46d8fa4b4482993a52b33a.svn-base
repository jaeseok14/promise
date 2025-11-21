package kr.or.ddit.admin.adminCalendar.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Param;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import kr.or.ddit.admin.adminCalendar.service.IScheduleService;
import kr.or.ddit.vo.ScheduleVO;
import lombok.extern.slf4j.Slf4j;
import kr.or.ddit.security.vo.CustomUser;

@Slf4j
@Controller
public class AdminScheduleController {

	@Autowired
	private IScheduleService service;

	@GetMapping("/schedule.do")
	public String schedulePage(@AuthenticationPrincipal CustomUser user) {
		System.out.println(user + "00000022200");
		return "schedule";
	}

	@ResponseBody
	@GetMapping("/scheduleList.do")
	public ResponseEntity<List<ScheduleVO>> scheduleList(@RequestParam String userNo ) {
		System.out.println(userNo + "00000000");
			
		Long _userNo = Long.parseLong(userNo);
		
		List<ScheduleVO> list = service.selectScheduleList(_userNo); 
		
		return ResponseEntity.ok(list);
	}

	
	@ResponseBody
	@PostMapping("/admin/calendar/events")
	public ResponseEntity<Map<String, Object>> create(@RequestBody Map<String, Object> payload,
		@AuthenticationPrincipal CustomUser user) {

		Long userNo = (long) user.getMember().getUserNo();
	    payload.put("userNo", userNo);
	    
	    String schdulTy = (String) payload.get("schdulTy");
	    payload.put("schdulTy", schdulTy);
	    
		Long id = service.insertEvent(payload);
		System.out.println("payload = " + payload);
		// 다시 읽어서 Map 변환 후 응답
		ScheduleVO vo = service.selectById(id);
		System.out.println(vo + "---------------------");
		return new ResponseEntity<>(toCalendarMap(vo), HttpStatus.OK);
	}

	@ResponseBody
	@PutMapping("/admin/calendar/events/{id}")
	public ResponseEntity<Map<String, Object>> update(@PathVariable("id") Long id,
			@RequestBody Map<String, Object> payload) {
		service.updateEvent(id, payload);
		ScheduleVO vo = service.selectById(id);
		return new ResponseEntity<>(toCalendarMap(vo), HttpStatus.OK);
	}

	@ResponseBody
	@DeleteMapping("/admin/calendar/events/{id}")
	public ResponseEntity<Void> delete(@PathVariable("id") Long id) {
		service.deleteEvent(id);
		return new ResponseEntity<>(HttpStatus.NO_CONTENT);
	}

	/** 공통 변환 메서드 (월뷰에서 바(막대)로 보이도록 allDay + 날짜만 내려줌) */
	private Map<String, Object> toCalendarMap(ScheduleVO vo) {
	    Map<String, Object> e = new HashMap<>();
	    e.put("id", vo.getSchdulSn());
	    e.put("title", vo.getSchdulNm());

	    // ★ 날짜만 (YYYY-MM-DD)으로 잘라서 내려주기
	    if (vo.getBeginDt() != null) {
	        String startDate = vo.getBeginDt().toString().substring(0, 10); // 2025-09-12
	        e.put("start", startDate);
	    }
	    if (vo.getClosDt() != null) {
	        String endDate = vo.getClosDt().toString().substring(0, 10);     // 2025-09-14
	        e.put("end", endDate);
	    }

	    // ★ 종일 이벤트로 표시 (도트 → 막대)
	    e.put("allDay", true);

	    e.put("backgroundColor", vo.getSchdulColor());
	    e.put("content", vo.getSchdulCn());
	    e.put("schdulTy", vo.getSchdulTy());
	    return e;
	}

	
	  @GetMapping("/admin/schedule")
	  public String schedulePage(org.springframework.ui.Model model) {
	    model.addAttribute("activeMenu", "schedule"); // 좌측 메뉴 하이라이트 용
	    return "admin/home/schedule";                   
	  }

	  @ResponseBody
	  @GetMapping("/admin/schedule/list")
	  public ResponseEntity<List<ScheduleVO>> myScheduleList(
	      @AuthenticationPrincipal CustomUser user) {

	    long userNo = user.getMember().getUserNo();
	    List<ScheduleVO> list = service.selectScheduleList(userNo);
	    return ResponseEntity.ok(list);
	  }

}