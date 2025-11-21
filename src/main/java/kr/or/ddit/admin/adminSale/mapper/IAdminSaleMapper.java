package kr.or.ddit.admin.adminSale.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.vo.AdminSaleDetailVO;
import kr.or.ddit.vo.AdminSaleVO;

@Mapper
public interface IAdminSaleMapper {

  List<AdminSaleVO> selectSalesByDay(
      @Param("start") String start,
      @Param("end")   String end,
      @Param("userType") String userType
  );

  List<AdminSaleVO> selectSalesByMonth(
      @Param("start") String start,
      @Param("end")   String end,
      @Param("userType") String userType
  );

  List<AdminSaleVO> selectSalesByYear(
      @Param("start") String start,
      @Param("end")   String end,
      @Param("userType") String userType
  );
  
  
  
List<AdminSaleDetailVO> selectOrderDetailsByDay(
   @Param("date") String date,
   @Param("userType") String userType // 필요없으면 호출 시 null로
);

}