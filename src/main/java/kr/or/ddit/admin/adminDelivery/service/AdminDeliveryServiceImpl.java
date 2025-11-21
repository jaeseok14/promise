package kr.or.ddit.admin.adminDelivery.service;

import java.sql.Date;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import com.fasterxml.jackson.databind.ObjectMapper;

import kr.or.ddit.admin.adminDelivery.mapper.IAdminDeliveryMapper;
import kr.or.ddit.exception.NoDataFoundException;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.BcncOrderDetailVO;
import kr.or.ddit.vo.DlivyDetailVO;
import kr.or.ddit.vo.DlivyVO;
import kr.or.ddit.vo.InvntryVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.WrhousVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
@Transactional(rollbackFor = Exception.class)
public class AdminDeliveryServiceImpl implements IAdminDeliveryService {
	
	@Autowired
	private IAdminDeliveryMapper iAdminDeliveryMapper;
	
	private final ObjectMapper objectMapper = new ObjectMapper();
	
	@Override
	public List<DlivyVO> getDlivyList(ParamMap param) {
		String noDataExMsg = "조회 조건에 해당하는 발주 요청건이 존재하지 않습니다.";
		String patialConExMsg = "조회 중 일부 목록에 데이터 누락이 존재합니다.";
		// 파라미터 조회
		PaginationInfoVO<DlivyVO> pagingVO = new PaginationInfoVO<>();
		String searchWord = param.getString("searchWord");
		String searchType = param.getString("searchType");
		String startDeStr = param.getString("startDe");
		String endDeStr = param.getString("endDe");

		// String -> sql.Date 변환
		LocalDate localStartDate = LocalDate.parse(startDeStr, DateTimeFormatter.ofPattern("yyyy-MM-dd"));
		LocalDate localEndDate = LocalDate.parse(endDeStr, DateTimeFormatter.ofPattern("yyyy-MM-dd"));
		LocalDate localEndDatePlusOneDay = localEndDate.plusDays(1);
		Date startDe = Date.valueOf(localStartDate);
		Date endDePlusOneDay = Date.valueOf(localEndDatePlusOneDay);
		param.put("startDe", startDe);
		param.put("endDePlusOneDay", endDePlusOneDay);

		// 검색 조건에 따른 데이터 개수 조회
		int totalRecord = 0;
		if (!StringUtils.hasText(searchWord)) {
			totalRecord = iAdminDeliveryMapper.getTotalCount(param);
		} else if ("출고번호".equals(searchType)) {
			totalRecord = iAdminDeliveryMapper.getTotalCountSearchByDlivyNo(param);
		} else if ("거래처명".equals(searchType)) {
			totalRecord = iAdminDeliveryMapper.getTotalCountSearchByBcncNm(param);
		} else if ("대표자명".equals(searchType)) {
			totalRecord = iAdminDeliveryMapper.getTotalCountSearchByBcncParmacstNm(param);
		} else if ("배송주소".equals(searchType)) {
			totalRecord = iAdminDeliveryMapper.getTotalCountSearchByBcncAdres(param);
		} 
		if (totalRecord == 0) {
			throw new NoDataFoundException(noDataExMsg);
		}
		pagingVO.setCurrentPage(param.getInteger("page"));
		pagingVO.setTotalRecord(totalRecord);
		// 로직 처리
		// 예외 처리
		param.put("pagination", pagingVO);
		List<DlivyVO> dataList = new ArrayList<>();
		if (!StringUtils.hasText(searchWord)) {
			dataList = iAdminDeliveryMapper.getDlivyList(param);
		} else if ("출고번호".equals(searchType)) {
			dataList = iAdminDeliveryMapper.getDlivyListSearchByDlivyNo(param);
		} else if ("거래처명".equals(searchType)) {
			dataList = iAdminDeliveryMapper.getDlivyListSearchByBcncNm(param);
		} else if ("대표자명".equals(searchType)) {
			dataList = iAdminDeliveryMapper.getDlivyListSearchByBcncParmacstNm(param);
		} else if ("배송주소".equals(searchType)) {
			dataList = iAdminDeliveryMapper.getDlivyListSearchByBcncAdres(param);
		}
		if (dataList == null || dataList.size() == 0) {
			throw new NoDataFoundException(noDataExMsg);
		}
		String pagingHtml = pagingVO.getPagingHTML();
		param.put("pagingHtml", pagingHtml);
//	param.put("pagingVO", pagingVO);
		// 결과 반환
		return dataList;
	}

	@Override
	public Map<String, Object> getDlivyTabCount(Map<String, Object> param) {
		ParamMap result = ParamMap.init();
		String searchType = param.get("stype").toString();
		String searchWord = param.get("sword").toString();
		String startDeStr = param.get("startDe").toString();
		String endDeStr = param.get("endDe").toString();
		
		// String -> sql.Date 변환
		LocalDate localStartDate =LocalDate.parse(startDeStr, DateTimeFormatter.ofPattern("yyyy-MM-dd")); 
		LocalDate localEndDate =LocalDate.parse(endDeStr, DateTimeFormatter.ofPattern("yyyy-MM-dd")); 
		LocalDate localEndDatePlusOneDay = localEndDate.plusDays(1);
		Date startDe = Date.valueOf(localStartDate);
		Date endDePlusOneDay = Date.valueOf(localEndDatePlusOneDay);
		param.put("startDe", startDe);
		param.put("endDePlusOneDay", endDePlusOneDay);

		param.put("searchWord", searchWord);
		
		if(!StringUtils.hasText(searchWord)) {
			result = iAdminDeliveryMapper.getDlivyCounts(param);
		} else if("출고번호".equals(searchType)) {
			result = iAdminDeliveryMapper.getDlivyCountsSearchByDlivyNo(param);
		} else if("거래처명".equals(searchType)) {
			result = iAdminDeliveryMapper.getDlivyCountsSearchByBcncNm(param);
		} else if("대표자명".equals(searchType)) {
			result = iAdminDeliveryMapper.getDlivyCountsSearchByBcncParmacstNm(param);
		} else if("배송주소".equals(searchType)) {
			result = iAdminDeliveryMapper.getDlivyCountsSearchByBcncAdres(param);
		} 
		return result;
	}

	@Override
	public ParamMap getDlivyVO(int dlivyNo) {
		ParamMap param = ParamMap.init();
		DlivyVO dlivyVO = iAdminDeliveryMapper.getDlivyVO(dlivyNo);
		int bcncOrderNo = dlivyVO.getDlivyRequstNo();
		List<BcncOrderDetailVO> bcncOrderDetailList = iAdminDeliveryMapper.getBcncOrderDetailList(bcncOrderNo);
		List<DlivyDetailVO> dlivyDetailList = iAdminDeliveryMapper.getDlivyDetailList(dlivyNo);
		
		param.put("dlivyVO", dlivyVO);
		if(dlivyDetailList != null && !dlivyDetailList.isEmpty()) {
			param.put("dlivyDetailList",dlivyDetailList);
			for(BcncOrderDetailVO bcncOrderDetailVO : bcncOrderDetailList) {
				String prductNo = bcncOrderDetailVO.getPrductNo();
				for(DlivyDetailVO dlivyDetailVO : dlivyDetailList) {
					if(dlivyDetailVO.getPrductNo().equals(prductNo)) {
						int dlivyQy = dlivyDetailVO.getDlivyQy();
						bcncOrderDetailVO.setDlivyQy(dlivyQy);
						break;
					}
				}
			}
		}
		param.put("bcncOrderDetailList", bcncOrderDetailList);
//		log.debug("getDlivyVO() 반환값"+param.toString());
		
		return param;
	}

	@Override
	public List<WrhousVO> getWrhousListByPrductNo(Map<String, Object> param) {
		return iAdminDeliveryMapper.getWrhousListByPrductNo(param);
	}

	@Override
	public List<InvntryVO> getInvntryListByWrhousNo(Map<String, Object> param) {
		return iAdminDeliveryMapper.getInvntryListByWrhousNo(param);
	}

	@Override
	public List<InvntryVO> getInvntryListByDlivyQyForEarliestExpiry(Map<String, Object> param) {
		return iAdminDeliveryMapper.getInvntryListByDlivyQyForEarliestExpiry(param);
	}

	@Override
	public Map<String, Object> updateDlivy(Map<String, Object> param) {
		ParamMap paramMap = ParamMap.init(param);
		Map<String, Object> result = new HashMap<>();
		result.put("status", "failed");
		Integer dlivyNoObj = paramMap.getInteger("dlivyNo");
		int dlivyNo = dlivyNoObj != null ? dlivyNoObj.intValue() : 0;
		
		Object rawList = paramMap.get("dlivyDetailList") != null ? paramMap.get("dlivyDetailList") : null ;
		List<DlivyDetailVO> dlivyDetailList = null;
		if (rawList != null) {
	        // LinkedHashMap 리스트 -> VO 리스트 변환
	        dlivyDetailList = objectMapper.convertValue(rawList,
	        		objectMapper.getTypeFactory().constructCollectionType(List.class, DlivyDetailVO.class));
	        
	        if(dlivyDetailList != null && !dlivyDetailList.isEmpty()) {
	        	for(DlivyDetailVO dlivyDetailVO : dlivyDetailList) {
	        		Integer lotNoObj = dlivyDetailVO.getLotNo();
	        		int lotNo = lotNoObj != null ? lotNoObj.intValue() : 0;
	        		
	        		Integer wrhousngNoObj = iAdminDeliveryMapper.getWrhousngNoByLotNo(lotNo);
	        		int wrhousngNo = wrhousngNoObj != null ? wrhousngNoObj.intValue() : 0;
	        		
	        		Integer dlivyQyObj = dlivyDetailVO.getDlivyQy();
	        		int dlivyQy = dlivyQyObj != null ? dlivyQyObj.intValue() : 0;
	        		
	        		Integer bcncOrderNoObj = dlivyDetailVO.getBcncOrderNo();
	        		int bcncOrderNo = bcncOrderNoObj != null ? bcncOrderNoObj.intValue() : 0;
	        		
	        		Map<String, Integer> queryMap = new HashMap<>();
	        		queryMap.put("lotNo", lotNo);
	        		queryMap.put("wrhousngNo", wrhousngNo);
	        		queryMap.put("dlivyNo", dlivyNo);
	        		queryMap.put("dlivyQy", dlivyQy);
	        		queryMap.put("bcncOrderNo", bcncOrderNo);
	        		// 출고 상세 삽입
	        		int insertDlivyDetailStatus = iAdminDeliveryMapper.insertDlivyDetail(queryMap);
	        		if(insertDlivyDetailStatus <= 0 ) {
	        			result.put("status", "failed");
	        			result.put("error", "InsertFailedException");
	        			result.put("message", "출고 상세 삽입 실패");
	        			return result;
	        		}
	        		// 재고수량 출고수량만큼 수정
	        		int updateInvntryStatus = iAdminDeliveryMapper.updateInvntry(queryMap);
	        		if(updateInvntryStatus <= 0) {
	        			result.put("status", "failed");
	        			result.put("error", "NoDataFoundException");
	        			result.put("message", "재고 수정 실패");
	        			return result;
	        		}
	        	}
	        	int status = iAdminDeliveryMapper.updateDlivy(dlivyNo);
	        	if(status > 0) {
	        		result.put("status", "success");
	        	} else {
	        		result.put("error", "NoDataFoundException");
	        		result.put("message", "출고신청 실패");
	        	}
	        } else {
	        	result.put("error", "BadRequest");
	        	result.put("message", "클라이언트로부터 전달받은 데이터가 없습니다.");
	        }
	    } else {
	    	result.put("error", "BadRequest");
        	result.put("message", "클라이언트로부터 전달받은 데이터가 없습니다.");
	    }
		
		return result;
	}

	@Override
	public Map<String, Object> updateDlvySttus(Map<String, Object> param) {
		Map<String, Object> result = new HashMap<>();
		ParamMap paramMap = ParamMap.init(param);

		result.put("status", "failed");
		String dlvySttus = paramMap.getString("dlvySttus");
		String dlivySttus = null;
		if("배송완료".equals(dlvySttus)) {
			dlivySttus = "배송완료";
		} else {
			dlivySttus = "출고완료";
		}
		
		param.put("dlivySttus", dlivySttus);
		int status = iAdminDeliveryMapper.updateDlvySttus(param);
		
		if (status>0) {
			result.put("status", "success");
		} else {
			result.put("status", "failed");
			result.put("error", "NoDataFoundException");
    		result.put("message", "배송상태 수정 실패");
		}
		
		return result;
	}

}
