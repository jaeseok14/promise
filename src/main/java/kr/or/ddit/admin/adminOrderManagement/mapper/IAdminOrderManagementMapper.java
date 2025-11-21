package kr.or.ddit.admin.adminOrderManagement.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.AdminOrderVO;
import kr.or.ddit.vo.OrderDataVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.RtngudVO;
import kr.or.ddit.vo.UserOrderCanclDtlsVO;

@Mapper
public interface IAdminOrderManagementMapper {

	public int selectTotalCount(PaginationInfoVO<AdminOrderVO> paInfoVO);

	public int selectOrderCheck(PaginationInfoVO<AdminOrderVO> paInfoVO);

	public int selectOrderCancle(PaginationInfoVO<AdminOrderVO> paInfoVO);

	public int selectOrderBack(PaginationInfoVO<AdminOrderVO> paInfoVO);

	public List<AdminOrderVO> selectOrderList(PaginationInfoVO<AdminOrderVO> paInfoVO);

	public int selectOrderGoing(PaginationInfoVO<AdminOrderVO> paInfoVO);

	public int selectOrderComplete(PaginationInfoVO<AdminOrderVO> paInfoVO);

	public AdminOrderVO selectAdminOrderData(String userOrderNo);

	public RtngudVO selectRtngudData(String userOrderNo);

	public UserOrderCanclDtlsVO selectUserOrderCanclDtls(String userOrderNo);

	public List<OrderDataVO> selectOrderData(String userOrderNo);

	public int updateOrderData(AdminOrderVO adminOrderVO);

	public int updateDlvyData(AdminOrderVO adminOrderVO);

	public int updateRtngud(RtngudVO rtngudVO);

}
