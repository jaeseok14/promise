package kr.or.ddit.util;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.lang.reflect.Field;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import lombok.extern.slf4j.Slf4j;

@Slf4j
public class ExcelUtil {
	
	public static<T> boolean excelDownload(List<T> list, String[] headerArr, String[] fieldArr, String excelType) {
		
		if(list == null || list.isEmpty()) {
			log.info("List is empty, no data to download");
			return false;
		}
		if(headerArr == null || headerArr.length == 0) {
			log.info("header is empty");
			return false;
		}
		if(fieldArr == null || fieldArr.length == 0) {
			log.info("fieldArr is empty");
			return false;
		}
		// 헤더와 필드배열의 길이가 일치하는지 확인 
		if(headerArr.length != fieldArr.length){
			log.info("Error: headerArr and fieldArr must have the same number of elements");
		}
		
		// 워크북 생성 
		Workbook workbook = new XSSFWorkbook();
		
		Sheet sheet = workbook.createSheet("list");
		
		try {
			// 1. 헤더 로우 생성 
			Row headerRow = sheet.createRow(0); // 첫 번째 로우(0번 인덱스)에 헤더 생성
			for(int i = 0; i < headerArr.length; i++) {
				Cell cell = headerRow.createCell(i);
				cell.setCellValue(headerArr[i]);
			}
			
			// 2. 데이터 로우 채우기 
			int rowNum = 1; // 데이터는 두번째의 로우(1번 인덱스)부터 시작
			Class<?> clazz = list.get(0).getClass(); // 리스트의 첫 번째 요소로 VO 클래스 정보 얻기 
			
			
			for(T item : list) { // 리스트의 각 VO 객체를 순회
				Row dataRow = sheet.createRow(rowNum++); // 새 로우 생성 및 다음 로우로 인덱스 증가
				
				for(int i = 0; i < fieldArr.length; i++) {
					String fieldName = fieldArr[i];
					Cell cell = dataRow.createCell(i);
					
					try {
					// Reflection을 사용하여 VO 객체의 해당 필드 값 가져오기
					Field field = clazz.getDeclaredField(fieldName);
					field.setAccessible(true); // private 필드에 접근 허용
					Object value = field.get(item); // vo 객체에서 필드 값 추출
					
					// 셀의 값 설정 (null 체크 및 toString() 변환)
					cell.setCellValue(value != null ? value.toString() : "");
					} catch (NoSuchFieldException e) {
						log.error("Warning: Field '" + fieldName + "' not found in VO class " + clazz.getName() + ". Skipping this cell.");
						// 해당 필드를 찾을 수 없을 경우 빈 셀로 처리 
						cell.setCellValue("");
					}
				}
			}
			// 3. 파일로 쓰기
			try {
				String dirPath = "D://team3/document/excelfile/"+excelType;
				File file = new File(dirPath);
				
			if(!file.exists()) {
				file.mkdirs();
			}
			
			LocalDateTime now = LocalDateTime.now();

	        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMMddHHmmss");
	        String formattedTimestamp = now.format(formatter);
			
			
			String fileName = "sample_data_" + formattedTimestamp + ".xlsx";
			String fullPath = dirPath + File.separator + fileName;
				FileOutputStream outputStream = new FileOutputStream(fullPath);
				workbook.write(outputStream);
				
				log.info("Excel file downloaded successfully: " + fullPath);
				return true;
				
			} catch (IOException e) {
				log.error("Error during Excel download : " + e.getMessage());
				e.printStackTrace();
				return false;
			} finally {
				// 워크북 자원 해제
				try {
					workbook.close();
				} catch (IOException e) {
					log.error("Error closing workbook : " + e.getMessage());
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return false;
	}

}
