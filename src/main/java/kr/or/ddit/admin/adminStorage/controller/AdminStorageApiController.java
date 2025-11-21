package kr.or.ddit.admin.adminStorage.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminStorage.service.IAdminStorageService;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.SectorTyVO;
import kr.or.ddit.vo.SectorVO;
import kr.or.ddit.vo.WrhousVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@RequestMapping("/admin/storage/api")
public class AdminStorageApiController {

	@Autowired
	private IAdminStorageService storageService;

	@GetMapping("/storages")
	public ResponseEntity<PaginationInfoVO<WrhousVO>> adminGetStorageList(
			@RequestParam String stype
			, @RequestParam String sword
			, @RequestParam int page
			, @RequestParam String tabName
//			, @RequestBody ParamMap paramMap
	) {
		log.debug("adminGetStorageList()실행!");

		ParamMap paramMap = ParamMap.init();
		paramMap.put("stype", stype);
		paramMap.put("sword", sword);
		paramMap.put("page", page);
		paramMap.put("tabName", tabName);

		// 주어진 조건으로 DB조회
		PaginationInfoVO<WrhousVO> pagingVO = storageService.getStoragePagingVO(paramMap); //
		List<WrhousVO> storagePagingList = pagingVO.getDataList();
		log.info("조회된 데이터 수 : " + storagePagingList.size());

		// 반환 분기
		if (storagePagingList != null && !storagePagingList.isEmpty()) {
			return ResponseEntity.status(HttpStatus.OK).body(pagingVO);
		} else {
			return ResponseEntity.status(HttpStatus.NO_CONTENT).build();
		}
	}
	@GetMapping("/admins")
	public ResponseEntity<List<Member>> adminGetAdminList(){
		
		List<Member> dataList = storageService.getAdminList();
		
		log.info("dataList : "+dataList.toString());
		if(dataList != null && !dataList.isEmpty()) {
			return ResponseEntity.ok(dataList);
		} else {
			return ResponseEntity.noContent().build();
		}
	}

	@PostMapping("/storage")
	public ResponseEntity<ServiceResult> adminAddStorage(@RequestBody WrhousVO storage) {
		log.info("adminAddStorage()실행!");
		ResponseEntity<ServiceResult> entity = null;
		ServiceResult result = ServiceResult.FAILED;
		log.info(storage.toString());
		result = storageService.addStorage(storage);
		if (result.equals(ServiceResult.OK)) {
			entity = new ResponseEntity<ServiceResult>(result, HttpStatus.OK);
		} else {
			entity = new ResponseEntity<ServiceResult>(result, HttpStatus.BAD_REQUEST);
		}

		return entity;
	}

	@PutMapping("/storage")
	public ResponseEntity<ServiceResult> adminUpdStorage(
			@RequestBody WrhousVO storage) {
		log.info("adminUpdStorage()실행!");
		ResponseEntity<ServiceResult> entity = null;
		ServiceResult result = ServiceResult.FAILED;
		log.info(storage.toString());
		result = storageService.updStorage(storage);
		if (result.equals(ServiceResult.OK)) {
			entity = new ResponseEntity<ServiceResult>(result, HttpStatus.OK);
		} else {
			entity = new ResponseEntity<ServiceResult>(result, HttpStatus.BAD_REQUEST);
		}

		return entity;
	}

	@DeleteMapping("/storage")
	public ResponseEntity<ServiceResult> adminDelStorage(
			@RequestBody Map<String, Integer> paramMap) {
		log.info("adminDelStorage()실행!");
		ResponseEntity<ServiceResult> entity = null;
		ServiceResult result = ServiceResult.FAILED;
		int wrhousNo = paramMap.get("wrhousNo");
		log.info("wrhousNo : " + wrhousNo);
		result = storageService.delStorage(wrhousNo);
		if (result.equals(ServiceResult.OK)) {
			entity = new ResponseEntity<ServiceResult>(result, HttpStatus.OK);
		} else {
			entity = new ResponseEntity<ServiceResult>(result, HttpStatus.BAD_REQUEST);
		}

		return entity;
	}

	@GetMapping("/sectors")
	public ResponseEntity<List<SectorVO>> adminGetSectorList(
			@RequestParam int wrhousNo
//			, @RequestBody ParamMap paramMap
	) {
		log.info("adminGetSectorList()실행!");

//		ParamMap paramMap = ParamMap.init();

		// 주어진 조건으로 DB조회
		List<SectorVO> dataList = storageService.getSectorList(wrhousNo); //
		log.info("조회된 SectorVO 수 : " + dataList.size());

		// 반환 분기
		if (dataList != null && !dataList.isEmpty()) {
			return ResponseEntity.status(HttpStatus.OK).body(dataList);
		} else {
			return ResponseEntity.status(HttpStatus.NO_CONTENT).build();
		}
	}

	@GetMapping("/sectorTys")
	public ResponseEntity<List<SectorTyVO>> adminGetSectorTyList() {
		log.info("adminGetSectorTyList()실행!");

		// DB조회
		List<SectorTyVO> dataList = storageService.getSectorTyList();
		log.info("조회된 SectorTyVO 수 : " + dataList.size());

		// 반환 분기
		if (dataList != null && !dataList.isEmpty()) {
			return ResponseEntity.ok(dataList);
		} else {
			return ResponseEntity.noContent().build();
		}
	}
	@PutMapping("/sector")
	public ResponseEntity<ServiceResult> adminUpdSector(
			@RequestBody SectorVO sectorVO
			){
		
		ServiceResult result = storageService.updSector(sectorVO); 
		
		if(result.equals(ServiceResult.OK)) {
			return ResponseEntity.ok(result);
		} else {
			return ResponseEntity.badRequest().build();
		}
	}
	
	@PostMapping("/sector")
	public ResponseEntity<Integer> adminAddSector(
			@RequestBody SectorVO sectorVO
			){
		int sectorSn = storageService.addSector(sectorVO);
		if(sectorSn == 0) { // 추가가 되지 않으면
			return ResponseEntity.badRequest().build();
		} else { // 추가 성공하면
			return ResponseEntity.ok(sectorSn);
		}
	}
	@DeleteMapping("/sector")
	public ResponseEntity<ServiceResult> adminDelSector(
			@RequestBody ParamMap paramMap
			){
		ServiceResult result = storageService.adminDelSector(paramMap);
		if(result.equals(ServiceResult.OK)) {
			return ResponseEntity.ok(result);
		} else {
			return ResponseEntity.badRequest().build();
		}
	}
}
