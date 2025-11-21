package kr.or.ddit.admin.adminOrdering.service;

import java.sql.Date;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import kr.or.ddit.admin.adminOrdering.mapper.IAdminOrderingMapper;
import kr.or.ddit.exception.NoDataFoundException;
import kr.or.ddit.exception.PartialContentException;
import kr.or.ddit.pharmacist.pharmHome.mapper.IPharmHomeMapper;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.BcncOrderCanclDtlsVO;
import kr.or.ddit.vo.BcncOrderDetailVO;
import kr.or.ddit.vo.BcncOrderVO;
import kr.or.ddit.vo.BcncSetleDetailVO;
import kr.or.ddit.vo.BcncSetleVO;
import kr.or.ddit.vo.BcncVO;
import kr.or.ddit.vo.PaginationInfoVO;

@Transactional(rollbackFor = Exception.class)
@Service
public class AdminOrderingServiceImpl implements IAdminOrderingService {

	@Autowired
	private IAdminOrderingMapper iAdminOrderingMapper;
	
	@Override
	public List<BcncOrderVO> getBcncOrderList(ParamMap param) {
		String noDataExMsg = "조회 조건에 해당하는 발주 요청건이 존재하지 않습니다.";
		String patialConExMsg = "조회 중 일부 목록에 데이터 누락이 존재합니다.";
		// 파라미터 조회
		PaginationInfoVO<BcncOrderVO> pagingVO = new PaginationInfoVO<>();
		String searchWord = param.getString("searchWord");
		String searchType = param.getString("searchType");
		String startDeStr = param.getString("startDe");
		String endDeStr = param.getString("endDe");
		
		// String -> sql.Date 변환
		LocalDate localStartDate =LocalDate.parse(startDeStr, DateTimeFormatter.ofPattern("yyyy-MM-dd")); 
		LocalDate localEndDate =LocalDate.parse(endDeStr, DateTimeFormatter.ofPattern("yyyy-MM-dd")); 
		LocalDate localEndDatePlusOneDay = localEndDate.plusDays(1);
		Date startDe = Date.valueOf(localStartDate);
		Date endDePlusOneDay = Date.valueOf(localEndDatePlusOneDay);
		param.put("startDe", startDe);
		param.put("endDePlusOneDay", endDePlusOneDay);
		
		// 검색 조건에 따른 데이터 개수 조회
		int totalRecord = 0;
		if(!StringUtils.hasText(searchWord)) {
			totalRecord = iAdminOrderingMapper.getTotalCount(param);
		} else if("발주번호".equals(searchType)) {
			totalRecord = iAdminOrderingMapper.getTotalCountSearchByBcncOrderNo(param);
		} else if("거래처명".equals(searchType)) {
			totalRecord = iAdminOrderingMapper.getTotalCountSearchByBcncNm(param);
		} else if("대표자명".equals(searchType)) {
			totalRecord = iAdminOrderingMapper.getTotalCountSearchByBcncParmacstNm(param);
		} else if("주문제품".equals(searchType)) {
			totalRecord = iAdminOrderingMapper.getTotalCountSearchByPrductNm(param);
		} else if("결제방식".equals(searchType)) {
			totalRecord = iAdminOrderingMapper.getTotalCountSearchByBcncSetleMthd(param);
		}
		if(totalRecord == 0) {
			throw new NoDataFoundException(noDataExMsg);
		}
//		pagingVO.setTabName(param.getString("tabName"));
		pagingVO.setCurrentPage(param.getInteger("page"));
//		pagingVO.setSearchType(param.getString("searchType"));
//		pagingVO.setSearchWord(param.getString("searchWord"));
		pagingVO.setTotalRecord(totalRecord);
		// 로직 처리
		// 예외 처리
		param.put("pagination", pagingVO);
		List<BcncOrderVO> dataList = new ArrayList<>();
		if(!StringUtils.hasText(searchWord)) {
			dataList = iAdminOrderingMapper.getBcncOrderList(param);
		} else if("발주번호".equals(searchType)) {
			dataList = iAdminOrderingMapper.getBcncOrderListSearchByBcncOrderNo(param);
		} else if("거래처명".equals(searchType)) {
			dataList = iAdminOrderingMapper.getBcncOrderListSearchByBcncNm(param);
		} else if("대표자명".equals(searchType)) {
			dataList = iAdminOrderingMapper.getBcncOrderListSearchByBcncParmacstNm(param);
		} else if("주문제품".equals(searchType)) {
			dataList = iAdminOrderingMapper.getBcncOrderListSearchByPrductNm(param);
		} else if("결제방식".equals(searchType)) {
			dataList = iAdminOrderingMapper.getBcncOrderListSearchByBcncSetleMthd(param);
		}
		if(dataList == null || dataList.size() == 0) {
			throw new NoDataFoundException(noDataExMsg);
		}
		for(BcncOrderVO bcncOrderVO : dataList) {
			int bcncOrderNo = bcncOrderVO.getBcncOrderNo();
			List<BcncOrderDetailVO> bcncOrderDetailList = iAdminOrderingMapper.getBcncOrderDetailList(bcncOrderNo);
			if(bcncOrderDetailList == null || bcncOrderDetailList.size() == 0) {
				throw new NoDataFoundException(noDataExMsg);
			}
			bcncOrderVO.setBcncOrderDetailList(bcncOrderDetailList);
			BcncSetleVO bcncSetleVO = bcncOrderVO.getBcncSetleVO();
			Integer integerBcncSetleNo = bcncSetleVO.getBcncSetleNo();
			if(integerBcncSetleNo == null || integerBcncSetleNo == 0) {
				throw new PartialContentException(patialConExMsg);
			}
			int bcncSetleNo = integerBcncSetleNo.intValue();
			List<BcncSetleDetailVO> bcncSetleDetailList = iAdminOrderingMapper.getBcncSetleDetailList(bcncSetleNo);
			// 전체 후불결제인 경우 bcncSetleDetailList 내용물이 비어있을 수 있음.
			bcncSetleVO.setBcncSetleDetailList(bcncSetleDetailList);
		}
		String pagingHtml = pagingVO.getPagingHTML();
		param.put("pagingHtml", pagingHtml);
//		param.put("pagingVO", pagingVO);
		// 결과 반환
		return dataList;
	}

	@Override
	public Map<String, Object> getBcncTabCount(Map<String,Object> param) {
		ParamMap count = ParamMap.init();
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
			count = iAdminOrderingMapper.getBcncOrderCounts(param);
		} else if("발주번호".equals(searchType)) {
			count = iAdminOrderingMapper.getBcncOrderCountsSearchByBcncOrderNo(param);
		} else if("거래처명".equals(searchType)) {
			count = iAdminOrderingMapper.getBcncOrderCountsSearchByBcncNm(param);
		} else if("대표자명".equals(searchType)) {
			count = iAdminOrderingMapper.getBcncOrderCountsSearchByBcncParmacstNm(param);
		} else if("주문제품".equals(searchType)) {
			count = iAdminOrderingMapper.getBcncOrderCountsSearchByPrductNm(param);
		} else if("결제방식".equals(searchType)) {
			count = iAdminOrderingMapper.getBcncOrderCountsSearchByBcncSetleMthd(param);
		}
//		count.put("totalCount", iAdminOrderingMapper.getBcncOrderTotalCount(param));
//		count.put("requestCount",iAdminOrderingMapper.getBcncOrderRequestCount(param));
//		count.put("approveCount", iAdminOrderingMapper.getBcncOrderApproveCount(param));
//		count.put("rejectCount", iAdminOrderingMapper.getBcncOrderRejectCount(param));
//		count.put("cancleCount", iAdminOrderingMapper.getBcncOrderCancleCount(param));
		
		return count;
	}

	@Override
	public BcncOrderVO getBcncOrderVO(int bcncOrderNo) {
		// 발주 정보 가져오기
		BcncOrderVO bcncOrderVO = iAdminOrderingMapper.getBcncOrderVO(bcncOrderNo);
		// 거래처 정보 가져오기(거래처+사용자)
		int bcncNo = bcncOrderVO.getBcncNo();
		BcncVO bcncVO = iAdminOrderingMapper.getBcncVO(bcncNo);
		// 발주 상세 정보 가져오기
		List<BcncOrderDetailVO> bcncOrderDetailList = iAdminOrderingMapper.getBcncOrderDetailList(bcncOrderNo);
		// 결제 정보 가져오기
		BcncSetleVO bcncSetleVO = iAdminOrderingMapper.getBcncSetleVO(bcncOrderNo);
		// 결제 상세 정보 가져오기
		int bcncSetleNo = bcncSetleVO.getBcncSetleNo();
		List<BcncSetleDetailVO> bcncSetleDetailList = iAdminOrderingMapper.getBcncSetleDetailList(bcncSetleNo);
		// 발주 취소 정보 가져오기
		BcncOrderCanclDtlsVO bcncOrderCanclDtlsVO = iAdminOrderingMapper.getBcncOrderCanclDtlsVO(bcncOrderNo);
		
		// 데이터 정리
		bcncOrderVO.setBcncVO(bcncVO);
		bcncOrderVO.setBcncOrderDetailList(bcncOrderDetailList);
		bcncOrderVO.setBcncSetleVO(bcncSetleVO);
		if(bcncSetleDetailList != null && !bcncSetleDetailList.isEmpty()) {
			bcncSetleVO.setBcncSetleDetailList(bcncSetleDetailList);
		}
		if(bcncOrderCanclDtlsVO != null) {
			bcncOrderVO.setBcncOrderCanclDtlsVO(bcncOrderCanclDtlsVO);
		}
		
		return bcncOrderVO;
	}

	@Override
	public int updateBcncOrder(ParamMap param) {
		int status = 0;
		String bcncOrderRm = param.getString("bcncOrderRm");
		String bcncOrderSttus = param.getString("bcncOrderSttus");
		if(StringUtils.hasText(bcncOrderRm) && "반려".equals(bcncOrderSttus)) {
			status = iAdminOrderingMapper.rejectBcncOrder(param);
		} else {
			status = iAdminOrderingMapper.approveBcncOrder(param);
			int dlivyNo =iAdminOrderingMapper.insertDlivyVO(param);
			
		}
		return status;
	}
}
