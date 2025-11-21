package kr.or.ddit.admin.adminSale.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.vo.AdminSaleDetailVO;
import kr.or.ddit.vo.AdminSaleVO;

public interface IAdminSaleService {
    List<AdminSaleVO> getSalesByDay(String start, String end, String userType);
    List<AdminSaleVO> getSalesByMonth(String start, String end, String userType);
    List<AdminSaleVO> getSalesByYear(String start, String end, String userType);

    Map<String, Object> summarize(List<AdminSaleVO> rows);
    
    
    List<AdminSaleDetailVO> getOrderDetailsByDay(String date, String userType);
    
    
}
