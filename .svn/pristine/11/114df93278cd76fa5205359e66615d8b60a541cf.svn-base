package kr.or.ddit.admin.adminOrderManagement.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminOrderManagement.mapper.IAdminOrderManagementMapper;
import kr.or.ddit.vo.AdminOrderVO;
import kr.or.ddit.vo.OrderDataVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.RtngudVO;
import kr.or.ddit.vo.UserOrderCanclDtlsVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
@Transactional
public class AdminOrderManagementServiceImpl implements IAdminOrderManagementService{
	
	@Autowired
	private IAdminOrderManagementMapper mapper;
	
	//검색 조건에 맞는 전체 주문갯수 구하기
	@Override
	public int selectTotalCount(PaginationInfoVO<AdminOrderVO> paInfoVO) {
		
		return mapper.selectTotalCount(paInfoVO);
	}

	// 검색 조건에 맞는 주문완료 갯수 구하기
	@Override
	public int selectOrderCheck(PaginationInfoVO<AdminOrderVO> paInfoVO) {
		
		return mapper.selectOrderCheck(paInfoVO);
	}

	// 검색 조건에 맞는 배송중 갯수 구하기
	@Override
	public int selectOrderGoing(PaginationInfoVO<AdminOrderVO> paInfoVO) {
		
		return mapper.selectOrderGoing(paInfoVO);
	}

	// 검색 조건에 맞는 배송완료 갯수 구하기
	@Override
	public int selectOrderComplete(PaginationInfoVO<AdminOrderVO> paInfoVO) {
		
		return mapper.selectOrderComplete(paInfoVO);
	}
	
	// 검색 조건에 맞는 주문취소 갯수 구하기
	@Override
	public int selectOrderCancle(PaginationInfoVO<AdminOrderVO> paInfoVO) {
		
		return mapper.selectOrderCancle(paInfoVO);
	}

	// 검색 조건에 맞는 주문환불 갯수 구하기
	@Override
	public int selectOrderBack(PaginationInfoVO<AdminOrderVO> paInfoVO) {
		
		return mapper.selectOrderBack(paInfoVO);
	}

	// 검색 조건에 맞는 주문리스트 데이터 구하기
	@Override
	public List<AdminOrderVO> selectOrderList(PaginationInfoVO<AdminOrderVO> paInfoVO) {
		
		return mapper.selectOrderList(paInfoVO);
	}

	@Override
	public AdminOrderVO selectOrderDataList(String userOrderNo) {
		
		AdminOrderVO adminOrderVO = mapper.selectAdminOrderData(userOrderNo);
		
		log.info( "adminOrderVO : " + adminOrderVO);
		
		RtngudVO rtngudVO = mapper.selectRtngudData(userOrderNo);
		
		UserOrderCanclDtlsVO userOrderCanclDtlsVO = mapper.selectUserOrderCanclDtls(userOrderNo);
		log.info( "userOrderCanclDtlsVO : " + userOrderCanclDtlsVO);
		
		List<OrderDataVO> orderDataVOList = mapper.selectOrderData(userOrderNo);
		
		adminOrderVO.setRtngudVO(rtngudVO);
		adminOrderVO.setUserOrderCanclDtlsVO(userOrderCanclDtlsVO);
		adminOrderVO.setOrderDataVOList(orderDataVOList);
		
		return adminOrderVO;
	}

	// 주문 상세정보 데이터 수정하기
	@Override
	public ServiceResult updateOrderData(AdminOrderVO adminOrderVO) {
		ServiceResult result = null;
		
		int cnt = mapper.updateOrderData(adminOrderVO);
		int cnt2 = mapper.updateDlvyData(adminOrderVO);
		
		if((cnt+cnt2) > 1) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	// 해당 주문의 반품정보 수정하기
	@Override
	public ServiceResult updateRtngud(RtngudVO rtngudVO) {
		ServiceResult result = null;
		
		int cnt = mapper.updateRtngud(rtngudVO);
		
		if(cnt > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	

}
