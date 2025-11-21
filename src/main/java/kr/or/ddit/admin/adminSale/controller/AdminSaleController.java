package kr.or.ddit.admin.adminSale.controller;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import kr.or.ddit.admin.adminSale.service.IAdminSaleService;
import kr.or.ddit.vo.AdminSaleDetailVO;
import kr.or.ddit.vo.AdminSaleVO;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;

@Controller
@RequestMapping("/admin/sales")
public class AdminSaleController {

	
	@Autowired
    private IAdminSaleService service;

    /** 일별: /admin/sales/day?start=2025-08-01&end=2025-08-31 */
	@GetMapping("/day")
	public ResponseEntity<List<AdminSaleVO>> byDay(
	        @RequestParam(required = false) String start,
	        @RequestParam(required = false) String end,
	        @RequestParam(required = false) String userType
	) {
	    String s = (start != null && !start.isBlank())
	            ? start
	            : LocalDate.now().withDayOfMonth(1).toString();
	    String e = (end != null && !end.isBlank())
	            ? end
	            : LocalDate.now().toString();
	    String ut = (userType == null || userType.isBlank()) ? "약사" : userType;

	    return ResponseEntity.ok(service.getSalesByDay(s, e, ut));
	}

	@GetMapping("/month")
	public ResponseEntity<List<AdminSaleVO>> byMonth(
	        @RequestParam String start,
	        @RequestParam String end,
	        @RequestParam(required = false) String userType
	) {
	    String ut = (userType == null || userType.isBlank()) ? "약사" : userType;
	    return ResponseEntity.ok(service.getSalesByMonth(start, end, ut));
	}

	@GetMapping("/year")
	public ResponseEntity<List<AdminSaleVO>> byYear(
	        @RequestParam String start,
	        @RequestParam String end,
	        @RequestParam(required = false) String userType
	) {
	    String ut = (userType == null || userType.isBlank()) ? "약사" : userType;
	    return ResponseEntity.ok(service.getSalesByYear(start, end, ut));
	}
	
	
	@GetMapping("/day/detail")
	public ResponseEntity<List<AdminSaleDetailVO>> dayDetail(
	        @RequestParam String date,
	        @RequestParam(required = false) String userType) {
	    String ut = (userType == null || userType.isBlank()) ? "약사" : userType;
	    return ResponseEntity.ok(service.getOrderDetailsByDay(date, ut));
	}
	
	@GetMapping("/day/orders")
	public ResponseEntity<List<AdminSaleDetailVO>> dayOrders(
	        @RequestParam String date,
	        @RequestParam(required=false) String userType
	){
	    String ut = (userType == null || userType.isBlank()) ? "약사" : userType;
	    return ResponseEntity.ok(service.getOrderDetailsByDay(date, ut));
	}

	
	// excel
	@GetMapping("/day/export")
	public ResponseEntity<byte[]> exportDayExcel(
	        @RequestParam String start,
	        @RequestParam String end,
	        @RequestParam(required = false) String userType
	){
	    String ut = (userType == null || userType.isBlank()) ? "약사" : userType;
	    List<AdminSaleVO> rows = service.getSalesByDay(start, end, ut);

	    String[] heads = {"주문일","주문수","금액","결제수단","포인트 사용","주문취소"};
	    List<String[]> data = new ArrayList<>();
	    for (AdminSaleVO r : rows){
	        data.add(new String[]{
	                s(r.getDateKey()),
	                s(r.getOrderCnt()),
	                s(r.getPayAmt()),
	                s(r.getPayMethod()),
	                s(r.getPointAmt()),
	                s(r.getCancelAmt())
	        });
	    }
	    byte[] file = buildXlsx("일별 매출", heads, data);
	    String fname = "sales_day_" + start + "_" + end + "_" + ut + ".xlsx";
	    return xlsxResponse(file, fname);
	}

	/** 월별 매출 엑셀 */
	@GetMapping("/month/export")
	public ResponseEntity<byte[]> exportMonthExcel(
	        @RequestParam String start,
	        @RequestParam String end,
	        @RequestParam(required = false) String userType
	){
	    String ut = (userType == null || userType.isBlank()) ? "약사" : userType;
	    List<AdminSaleVO> rows = service.getSalesByMonth(start, end, ut);

	    String[] heads = {"주문월","주문수","금액","결제수단","포인트 사용","주문취소"};
	    List<String[]> data = new ArrayList<>();
	    for (AdminSaleVO r : rows){
	        data.add(new String[]{
	                s(r.getDateKey()),
	                s(r.getOrderCnt()),
	                s(r.getPayAmt()),
	                s(r.getPayMethod()),
	                s(r.getPointAmt()),
	                s(r.getCancelAmt())
	        });
	    }
	    byte[] file = buildXlsx("월별 매출", heads, data);
	    String ym = start.substring(0,7); // YYYY-MM
	    String fname = "sales_month_" + ym + "_" + ut + ".xlsx";
	    return xlsxResponse(file, fname);
	}

	/** 년별 매출 엑셀 */
	@GetMapping("/year/export")
	public ResponseEntity<byte[]> exportYearExcel(
	        @RequestParam String start,
	        @RequestParam String end,
	        @RequestParam(required = false) String userType
	){
	    String ut = (userType == null || userType.isBlank()) ? "약사" : userType;
	    List<AdminSaleVO> rows = service.getSalesByYear(start, end, ut);

	    String[] heads = {"주문년도","주문수","금액","결제수단","포인트 사용","주문취소"};
	    List<String[]> data = new ArrayList<>();
	    for (AdminSaleVO r : rows){
	        data.add(new String[]{
	                s(r.getDateKey()),
	                s(r.getOrderCnt()),
	                s(r.getPayAmt()),
	                s(r.getPayMethod()),
	                s(r.getPointAmt()),
	                s(r.getCancelAmt())
	        });
	    }
	    byte[] file = buildXlsx("년별 매출", heads, data);
	    String fname = "sales_year_" + start.substring(0,4) + "-" + end.substring(0,4) + "_" + ut + ".xlsx";
	    return xlsxResponse(file, fname);
	}

	/** (옵션) 일자 상세 주문별 엑셀 — /admin/sales/day/detail/export?date=YYYY-MM-DD&userType=약사 */
	@GetMapping("/day/detail/export")
	public ResponseEntity<byte[]> exportDayDetailExcel(
	        @RequestParam String date,
	        @RequestParam(required = false) String userType
	){
	    String ut = (userType == null || userType.isBlank()) ? "약사" : userType;
	    List<AdminSaleDetailVO> rows = service.getOrderDetailsByDay(date, ut);

	    String[] heads = {"주문번호","구매자","주문합계","카카오","토스","포인트","기타(비포인트)","취소금액","결제내역"};
	    List<String[]> data = new ArrayList<>();
	    for (AdminSaleDetailVO r : rows){
	        // VO 필드명 프로젝트에 맞게 확인(없으면 빈값 처리)
	        data.add(new String[]{
	                s(r.getOrderNo()),
	                s(r.getBuyerNm()),
	                s(nvlFirst(r.getOrderSum(), r.getPayAmt())), // 둘 중 하나 사용
	                s(r.getKakaoAmt()),
	                s(r.getTossAmt()),
	                s(r.getPointAmt()),
	                s(r.getEtcAmt() != null ? r.getEtcAmt() : (r.getNonPointAmt()!=null && r.getKakaoAmt()!=null && r.getTossAmt()!=null
	                        ? Math.max(0, r.getNonPointAmt() - r.getKakaoAmt() - r.getTossAmt()) : null)),
	                s(r.getCancelAmt()),
	                s(r.getPayBreakdown())
	        });
	    }
	    byte[] file = buildXlsx(date + " 주문상세", heads, data);
	    String fname = "sales_day_detail_" + date + "_" + ut + ".xlsx";
	    return xlsxResponse(file, fname);
	}

	// ====== 헬퍼 ======
	private static String s(Object v){ return v==null ? "" : String.valueOf(v); }
	private static Object nvlFirst(Object a, Object b){ return a!=null?a:b; }

	private ResponseEntity<byte[]> xlsxResponse(byte[] bytes, String filename){
	    String enc = URLEncoder.encode(filename, StandardCharsets.UTF_8).replace("+", "%20");
	    return ResponseEntity.ok()
	            .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename*=UTF-8''" + enc)
	            .contentType(MediaType.parseMediaType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"))
	            .body(bytes);
	}

	private byte[] buildXlsx(String sheetName, String[] headers, List<String[]> rows){
	    try (Workbook wb = new XSSFWorkbook()) {
	        Sheet sh = wb.createSheet(sheetName);
	        // header
	        Row hr = sh.createRow(0);
	        for (int i=0;i<headers.length;i++) hr.createCell(i).setCellValue(headers[i]);
	        // body
	        for (int r=0;r<rows.size();r++){
	            Row row = sh.createRow(r+1);
	            String[] cols = rows.get(r);
	            for (int c=0;c<headers.length;c++){
	                row.createCell(c).setCellValue(c < cols.length && cols[c]!=null ? cols[c] : "");
	            }
	        }
	        for (int i=0;i<headers.length;i++) sh.autoSizeColumn(i);
	        try (java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream()){
	            wb.write(bos);
	            return bos.toByteArray();
	        }
	    } catch (Exception e){
	        throw new RuntimeException("엑셀 생성 실패", e);
	    }
	}
	
	

}
