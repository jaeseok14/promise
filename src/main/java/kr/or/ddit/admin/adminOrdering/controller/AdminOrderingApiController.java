package kr.or.ddit.admin.adminOrdering.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.admin.adminOrdering.service.IAdminOrderingService;
import kr.or.ddit.exception.NoDataFoundException;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.BcncOrderVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@RequestMapping("/admin/ordering/api")
public class AdminOrderingApiController {

	@Autowired
	private IAdminOrderingService iAdminOrderingService;
	
	@GetMapping("/bcncorders")
	public Map<String,Object> adminGetBcncOrderList(
			@RequestParam(defaultValue = "전체",required = false) String tabName
			,@RequestParam(defaultValue = "거래처명",required = false) String stype
			,@RequestParam(defaultValue = "",required = false) String sword
			,@RequestParam(defaultValue = "1",required = false) int page
			,@RequestParam(defaultValue = "",required = false) String startDe
			,@RequestParam(defaultValue = "",required = false) String endDe
			
			){
		ParamMap param = ParamMap.init();
		param.put("tabName",tabName );
		param.put("searchType", stype);
		param.put("searchWord", sword);
		param.put("page", page);
		param.put("startDe", startDe);
		param.put("endDe", endDe);
		try {
			List<BcncOrderVO> dataList = iAdminOrderingService.getBcncOrderList(param);
			param.put("status", "success");
			param.put("dataList", dataList);
			
		} catch(NoDataFoundException ex)  {
			log.error(ex.getMessage());
			param.put("status", "failed");
		}
//		log.debug("dataList : "+dataList.toString());
		
		
		return param;
	}
	
	@GetMapping("/tabcounts")
	public Map<String, Object> getBcncTabCount(
		@RequestParam Map<String,Object> param	
			){
		Map<String, Object> result = new HashMap<>();
		Map<String, Object> countMap = iAdminOrderingService.getBcncTabCount(param);
		if(countMap != null && !countMap.isEmpty()) {
			result.put("countMap", countMap);
			result.put("status", "success");
		} else {
			result.put("status", "failed");
			result.put("error", "NoFoundException");
			result.put("message", "발주 목록 조회 실패");
		}
		return result;
	}
	
	@PutMapping("/bcncorder")
	public Map<String, Object> updateBcncOrder(@AuthenticationPrincipal CustomUser user, @RequestBody ParamMap param){
		Map<String, Object> result = new HashMap<>();
		String bcncOrderNoStr = param.getString("bcncOrderNo");
		Member member = user.getMember();
		int userNo = member.getUserNo();
		param.put("userNo",userNo);
		if(StringUtils.hasText(bcncOrderNoStr)) {
			int bcncOrderNo = Integer.parseInt(bcncOrderNoStr);
			param.put("bcncOrderNo", bcncOrderNo);
			int status = iAdminOrderingService.updateBcncOrder(param);
			if( status > 0 ) {
				result.put("status", "success");
				
			} else {
				result.put("status", "failed");
				
			}
		} else {
			result.put("status", "failed");
		}
		return result;
	}
	
}
