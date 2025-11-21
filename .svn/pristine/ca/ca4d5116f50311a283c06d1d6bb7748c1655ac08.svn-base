package kr.or.ddit.admin.adminDrugManagement.controller;

import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.io.IOUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminDrugManagement.service.IAdminDrugManagementService;
import kr.or.ddit.util.ExcelUtil;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PrductVO;
import lombok.extern.slf4j.Slf4j;

// 의약품 관리 컨트롤러
@Slf4j
@Controller
@RequestMapping("/admin")
public class AdminDrugManagementController {
	
	@Autowired
	private IAdminDrugManagementService service;
	
	// 의약품 관리 페이지 이동 메서드
	@GetMapping("/drugList")
	public String drugList(Model model) {
		model.addAttribute("activeMenu","drug");
		return "admin/drug/drug_list";
	}
	
	// 의약품 데이터 가져오는 메서드
	@ResponseBody
	@GetMapping("/drugListData")
	public PaginationInfoVO drugListData(
			@RequestParam(name = "currentPage", defaultValue = "1") int currentPage,
		    @RequestParam(defaultValue = "약품명") String searchType,
		    @RequestParam(required = false) String searchWord,
		    @RequestParam(defaultValue = "전체") String mdcinTy,
		    @RequestParam(required = false) String sclasNo
			){
		
		log.info("currentPage : "+currentPage);
		log.info("searchType : "+searchType);
		log.info("searchWord : "+searchWord);
		log.info("mdcinTy : "+mdcinTy);
		log.info("sclasNo : "+sclasNo);
		
		PaginationInfoVO<PrductVO> paInfoVO = new PaginationInfoVO<>();
		paInfoVO.setMdcinTy(mdcinTy);
		paInfoVO.setSclasNo(sclasNo);
		
		// 검색 기능 추가(키워드가 null이 아닐때)
		if(StringUtils.isNoneBlank(searchWord)) {
			paInfoVO.setSearchType(searchType);
			paInfoVO.setSearchWord(searchWord);
		}
		
		// 현재 페이지 전달 후, start/endRow, start/endPage 설정
		// 데이터에 맞는 페이징을 구하기 위해서
		paInfoVO.setCurrentPage(currentPage);
		int totalRecord = service.selectDrugListCount(paInfoVO);
		
		// 검색 조건에 맞는 의약품 갯수
		int totalCount = service.selectDrugCount(paInfoVO); // 단순히 갯수 계산을 위한 것
		int mdNomal = service.selectDrugNomalCount(paInfoVO);
		int mdMajor = service.selectDrugMajorCount(paInfoVO);
		
		// 의약품 갯수 저장
		paInfoVO.setTotalCount(totalCount);
		paInfoVO.setMdNomalCount(mdNomal);
		paInfoVO.setMdMajorCount(mdMajor);
		
		log.info( "totalRecord : "+ totalCount);
		
		// 총 게시글 수 설정, 총 페이지 수 결정
		paInfoVO.setTotalRecord(totalRecord);
		
		// 1페이지에 해당하는 screenSize 만큼의 게시글 목록을 가져온다.
		List<PrductVO> drugList = service.selectDrugList(paInfoVO);
		paInfoVO.setDataList(drugList);
				
		
		// 해당하는 의약품의 분류 리스트 가져오기
		List<String> clasList = service.selectDrugClasList(mdcinTy);
		paInfoVO.setClasList(clasList);
		
		List<String> clasNoList = service.selectDrugClasNoList(mdcinTy);
		paInfoVO.setClasNoList(clasNoList);
		
		log.info( "drugList : "+ drugList);
		log.info( "mdNomal : "+ mdNomal);
		log.info( "mdMajor : "+ mdMajor);
		
		
		// 데이터 넘기기
		return paInfoVO;
	}
	
	// 의약품 세부정보 페이지 이동 메서드
	@GetMapping("/drugDetail")
	public String drugDetail(Model model, String mdcinSn) {
		
		model.addAttribute("activeMenu","drug");
		log.info("mdcinSn : "+mdcinSn);
		if(mdcinSn != null && mdcinSn != "") {			
			model.addAttribute("mdcinSn", mdcinSn);
			log.info(mdcinSn);
		}
		return "admin/drug/drug_detail";
	}
	
	// 의약품 분류 데이터 가져오는 메서드
	@ResponseBody
	@GetMapping({"/drugDetailClas/{mlsfcNo}","/drugDetailClas/{mlsfcNo}/{mdcinSnData}"})
	public PrductVO drugDetailClas(@PathVariable("mlsfcNo") String mlsfcNo, @PathVariable(value = "mdcinSnData", required = false) String mdcinSn){
		log.info(mlsfcNo);
		log.info(mdcinSn);
		List<String> clasList = service.selectDrugClasList(mlsfcNo);
		log.info("" + clasList);
		String sclasNm = "";
		
		if(mdcinSn != null && mdcinSn != "") {			
			sclasNm = service.selectSclasNm(mdcinSn);
		}
		
		PrductVO prductVO = new PrductVO();
		prductVO.setClasList(clasList);
		prductVO.setSclasNm(sclasNm);
		return prductVO;
	}
	
	// 새로운 의약품 추가 메서드 파일 포함
	@ResponseBody
	@PostMapping("/drugInsert")
	public ResponseEntity<Map<String, Object>> drugInsert(PrductVO prductVO,
			@RequestParam(value = "file1", required = false) MultipartFile file1,
			@RequestParam(value = "file2", required = false) MultipartFile file2,
			@RequestParam(value = "file3", required = false) MultipartFile file3
			) throws Exception{
		
		log.info("prductVO : "+prductVO);
		
		List<MultipartFile> files = new ArrayList<>();
		if(file1 != null && !file1.isEmpty()) {
			System.out.println("file1 : " + file1.getOriginalFilename());
			files.add(file1);
		}
		if(file2 != null && !file2.isEmpty()) {
			System.out.println("file2 : " + file1.getOriginalFilename());
			files.add(file2);
		}
		if(file3 != null && !file3.isEmpty()) {
			System.out.println("file3 : " + file1.getOriginalFilename());
			files.add(file3);
		}
		
		ServiceResult result = service.insertDrugFile(files);
		int cnt = service.insertDrug(prductVO);
		
		if(result.equals(ServiceResult.OK) && cnt > 3) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
	
	// 의약품 세부정보 가져오기 파일 포함
	@ResponseBody
	@GetMapping("/drugDetail/{mdcinSn}")
	public PrductVO drugDetailData(@PathVariable("mdcinSn") String mdcinSn) {
		log.info("mdcinSn : " + mdcinSn);
		return service.selectDrugDetail(mdcinSn);
	}
	
	// 썸네일 파일로 가져오기 위한 메서드
	@ResponseBody
	@GetMapping("/displayFile")
	public ResponseEntity<byte[]> displayFile(String fileName){
		
		log.debug("fileName : {}", fileName);
		
		InputStream in = null;
		ResponseEntity<byte[]> entity = null;
		
		try {
			
			String formatName = fileName.substring(fileName.lastIndexOf(".") + 1);
			MediaType mType = MediaUtils.getMediaType(formatName);
			HttpHeaders headers = new HttpHeaders();
			in = new FileInputStream("D:/team3" + "/" + fileName);
			
			if(mType != null) {	// 이미지 파일
				headers.setContentType(mType);
			}else {				// 일반적인 파일
				fileName = fileName.substring(fileName.indexOf("_") + 1);
				headers.setContentType(MediaType.APPLICATION_OCTET_STREAM);
				headers.add("Content-Disposition", "attachment;filename=\""+
				new String(fileName.getBytes("UTF-8"), "ISO-8859-1") + "\"");
			}
			
			entity = new ResponseEntity<byte[]>(IOUtils.toByteArray(in), headers, HttpStatus.CREATED);
			
		} catch (Exception e) {
			e.printStackTrace();
			entity = new ResponseEntity<byte[]>(HttpStatus.BAD_REQUEST);
		}finally {
			if(in != null) {
				try {
					in.close();
				} catch (IOException e) {
					e.printStackTrace();
				}
			}
		}
		return entity;
	}
	
	@ResponseBody
	@PostMapping("/drugUpdate")
	public ResponseEntity<Map<String, Object>> drugUpdate(PrductVO prductVO,
			@RequestParam(value = "file1", required = false) MultipartFile file1,
			@RequestParam(value = "file2", required = false) MultipartFile file2,
			@RequestParam(value = "file3", required = false) MultipartFile file3,
			@RequestParam(value = "fileDelNo1", required = false) String fileDelNo1,
			@RequestParam(value = "fileDelNo2", required = false) String fileDelNo2,
			@RequestParam(value = "fileDelNo3", required = false) String fileDelNo3
			) throws Exception{
		ServiceResult result = ServiceResult.FAILED;
		
		
		log.info("prductVO : " + prductVO);
		log.info("file1 : " + file1);
		log.info("file2 : " + file2);
		log.info("file3 : " + file3);
		log.info("fileDelNo1 : " + fileDelNo1);
		log.info("fileDelNo2 : " + fileDelNo2);
		log.info("fileDelNo3 : " + fileDelNo3);
		
		List<MultipartFile> files = new ArrayList<>();
		if(file1 != null && !file1.isEmpty()) {
			System.out.println("file1 : " + file1.getOriginalFilename());
			files.add(file1);
		}
		if(file2 != null && !file2.isEmpty()) {
			System.out.println("file2 : " + file2.getOriginalFilename());
			files.add(file2);
		}
		if(file3 != null && !file3.isEmpty()) {
			System.out.println("file3 : " + file3.getOriginalFilename());
			files.add(file3);
		}
		
		int groupNo = service.updateDrugFile(files, prductVO);
		
		List<String> fileDelNoList = new ArrayList<>();
		fileDelNoList.add(fileDelNo1);
		fileDelNoList.add(fileDelNo2);
		fileDelNoList.add(fileDelNo3);
			
		for(int i=0; i<3; i++) {
			if(fileDelNoList.get(i) != null &&  !fileDelNoList.get(i).isBlank() && !fileDelNoList.get(i).equals("undefined")) {
				log.info("삭제 파일 번호" + (i + 1) +" : "  + fileDelNoList.get(i));
				service.deleteDrugImg(fileDelNoList.get(i));
			}
		}
		
		String prductNo = service.selectPrductNo(prductVO.getMdcinSn()); 
		prductVO.setPrductNo(prductNo);
		prductVO.setFileGroupNo(groupNo);
		
		int cnt = service.updateDrugData(prductVO);
		
		if(cnt > 2) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
	
	@ResponseBody
	@PostMapping("/drugDelete/{mdcinSn}")
	public ResponseEntity<Map<String, Object>> drugDelete(@PathVariable("mdcinSn") String mdcinSn){
		ServiceResult result = null;
		
		log.info("mdcinSn : " + mdcinSn);
		result = service.drugDelete(mdcinSn);
		
		Map<String, Object> param = new HashMap<>();
		param.put("status", result);
		
		return new ResponseEntity<Map<String,Object>>(param, HttpStatus.OK);
	}
	
	// 의약품 리스트 조건별 엑셀 다운로드
	// 조회하는 검색조건에 대한걸 똑같이 다 가져온다 페이징 기능이 있는 페이지면 페이지 조건까지
	@ResponseBody
	@PostMapping("/drugExcelDownload")
	public ResponseEntity<Map<String, Object>> drugExcelDownload(
			@RequestBody PaginationInfoVO<PrductVO> paInfo
			){
		
		log.info("currentPage : "+paInfo.getCurrentPage());
		log.info("searchType : "+paInfo.getSearchType());
		log.info("searchWord : "+paInfo.getSearchWord());
		log.info("mdcinTy : "+paInfo.getMdcinTy());
		log.info("sclasNo : "+paInfo.getSclasNo());
		
		ServiceResult result = null;
		
		PaginationInfoVO<PrductVO> paInfoVO = new PaginationInfoVO<>();
//		paInfoVO.setMdcinTy(mdcinTy);
//		paInfoVO.setSclasNo(sclasNo);
		paInfoVO.setMdcinTy(paInfo.getMdcinTy());
		paInfoVO.setSclasNo(paInfo.getSclasNo());
	
		// 검색 기능 추가(키워드가 null이 아닐때)
		if(StringUtils.isNoneBlank(paInfo.getSearchWord())) {
			paInfoVO.setSearchType(paInfo.getSearchType());
			paInfoVO.setSearchWord(paInfo.getSearchWord());
		}
		
		// 현재 페이지 전달 후, start/endRow, start/endPage 설정
		// 데이터에 맞는 페이징을 구하기 위해서
		paInfoVO.setCurrentPage(paInfo.getCurrentPage());
		int totalRecord = service.selectDrugListCount(paInfoVO);
		
		// 총 게시글 수 설정, 총 페이지 수 결정
		paInfoVO.setTotalRecord(totalRecord);
		
		// 엑셀 다운로드에 사용할 데이터들을 구성해준다. **********************
		// 1페이지에 해당하는 screenSize 만큼의 게시글 목록을 가져온다.
		List<PrductVO> drugList = service.selectDrugList(paInfoVO);
		log.info("drugList : " + drugList);
		
		String[] headArr = {"약품번호", "제조사", "분류", "타입", "약품명", "판매가", "도매가", "판매여부", "등록일"};
		String[] fieldarr = {"mdcinSn", "prductMakr", "mdcinTy", "sclasNm", "prductNm", "prductSlePc", "prductUntpc", "prductSttus", "prductRegistDt"};
		String excelType = "drug";
		//********************************************************
		
		// 엑셀 다운로드 시작
		boolean excelDownloadSuccess = ExcelUtil.excelDownload(drugList, headArr, fieldarr, excelType);
		if(excelDownloadSuccess) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		Map<String, Object> params = new HashMap<>();
		params.put("status", result.toString());
		
		return new ResponseEntity<Map<String,Object>>(params, HttpStatus.OK);
	}
}
