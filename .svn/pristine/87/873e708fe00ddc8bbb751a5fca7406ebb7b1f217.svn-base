package kr.or.ddit.admin.adminSale.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.admin.adminSale.mapper.IAdminSaleMapper;
import kr.or.ddit.vo.AdminSaleDetailVO;
import kr.or.ddit.vo.AdminSaleVO;

@Service
public class AdminSaleServiceImpl implements IAdminSaleService {

    @Autowired
    private IAdminSaleMapper mapper;

    @Override
    public List<AdminSaleVO> getSalesByDay(String start, String end, String userType) {
        return mapper.selectSalesByDay(start, end, userType);
    }

    @Override
    public List<AdminSaleVO> getSalesByMonth(String start, String end, String userType) {
        return mapper.selectSalesByMonth(start, end, userType);
    }

    @Override
    public List<AdminSaleVO> getSalesByYear(String start, String end, String userType) {
        return mapper.selectSalesByYear(start, end, userType);
    }

    @Override
    public Map<String, Object> summarize(List<AdminSaleVO> rows) {
        long orderSum = 0L, payAmtSum = 0L, cancelSum = 0L;
        int orderCntSum = 0;

        for (AdminSaleVO r : rows) {
            orderCntSum += (r.getOrderCnt() == null ? 0 : r.getOrderCnt());
            orderSum    += (r.getOrderSum() == null ? 0 : r.getOrderSum()); // 있으면 집계, 없으면 0
            payAmtSum   += (r.getPayAmt()  == null ? 0 : r.getPayAmt());
            cancelSum   += (r.getCancelAmt()== null ? 0 : r.getCancelAmt());
        }
        Map<String, Object> s = new HashMap<>();
        s.put("orderCnt",  orderCntSum);
        s.put("orderSum",  orderSum);
        s.put("payAmt",    payAmtSum);
        s.put("cancelAmt", cancelSum);
        return s;
    }
    
    @Override
    public List<AdminSaleDetailVO> getOrderDetailsByDay(String date, String userType) {
        return mapper.selectOrderDetailsByDay(date, userType);
    }
}
