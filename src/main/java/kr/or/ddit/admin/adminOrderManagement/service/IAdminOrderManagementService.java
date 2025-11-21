package kr.or.ddit.admin.adminOrderManagement.service;

import java.util.List;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.AdminOrderVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.RtngudVO;

public interface IAdminOrderManagementService {
	
	// 검색 조건에 맞는 전체 주문갯수 구하기
	public int selectTotalCount(PaginationInfoVO<AdminOrderVO> paInfoVO);
	
	// 검색 조건에 맞는 주문완료 갯수 구하기
	public int selectOrderCheck(PaginationInfoVO<AdminOrderVO> paInfoVO);
	
	// 검색 조건에 맞는 주문취소 갯수 구하기
	public int selectOrderCancle(PaginationInfoVO<AdminOrderVO> paInfoVO);
	
	// 검색 조건에 맞는 주문환불 갯수 구하기
	public int selectOrderBack(PaginationInfoVO<AdminOrderVO> paInfoVO);

	// 검색 조건에 맞는 배송중 갯수 구하기
	public int selectOrderGoing(PaginationInfoVO<AdminOrderVO> paInfoVO);

	// 검색 조건에 맞는 배송완료 갯수 구하기
	public int selectOrderComplete(PaginationInfoVO<AdminOrderVO> paInfoVO);
	
	// 검색 조건에 맞는 주문리스트 데이터 구하기
	public List<AdminOrderVO> selectOrderList(PaginationInfoVO<AdminOrderVO> paInfoVO);
	
	// 주문 상세정보 데이터 가져오기
	public AdminOrderVO selectOrderDataList(String userOrderNo);

	// 주문 상세정보 데이터 수정하기
	public ServiceResult updateOrderData(AdminOrderVO adminOrderVO);

	// 해당 주문의 반품정보 수정하기
	public ServiceResult updateRtngud(RtngudVO rtngudVO);



}
