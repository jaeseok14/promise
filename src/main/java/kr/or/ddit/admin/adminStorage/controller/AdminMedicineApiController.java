package kr.or.ddit.admin.adminStorage.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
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
import kr.or.ddit.admin.adminStorage.service.IAdminMedicineService;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.InvntryVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.StorageMdcinVO;
import kr.or.ddit.vo.WrhousngVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@RequestMapping("/admin/storage/api")
public class AdminMedicineApiController {
	
	@Autowired
	private IAdminMedicineService medicineService;
	
	@GetMapping("/medicines")
	public ResponseEntity<PaginationInfoVO<StorageMdcinVO>> adminGetMedicineList(
			@RequestParam(required = false, defaultValue = "") String sword
			, @RequestParam(required = false, defaultValue = "약품명") String stype
			, @RequestParam(required = false, defaultValue = "1") int page
			, @RequestParam int sectorSn
			){
		log.info("sectorSn : {}, stype : {}, sword : {}, page : {}",sectorSn, stype, sword, page);
		ParamMap paramMap = ParamMap.init();
		paramMap.put("stype", stype);
		paramMap.put("sword", sword);
		paramMap.put("page", page);
		paramMap.put("sectorSn", sectorSn);
		
		PaginationInfoVO<StorageMdcinVO> pagingVO = medicineService.getMedicinePagingVO(paramMap);
		log.info("pagingVO : "+pagingVO.toString());
		List<StorageMdcinVO> dataList = pagingVO.getDataList();
		log.info("조회된 StorageMdcinVO 수 : "+dataList.toString());
		
		if(dataList != null && dataList.size() > 0) {
			return ResponseEntity.ok(pagingVO);
		} else {
			return ResponseEntity.noContent().build();
		}
	}
	
	@GetMapping("/wrhousng")
	public ResponseEntity<List<WrhousngVO>> adminGetWrhousNgMdcinList(
			@RequestParam String prductNm
			){
		List<WrhousngVO> dataList = medicineService.getWrhousngMdcinList(prductNm);
		if(dataList != null && !dataList.isEmpty()) {
			return ResponseEntity.ok(dataList);
		} else {
			return ResponseEntity.noContent().build();
		}
	}
	@PostMapping("/stock")
	public ResponseEntity<ServiceResult> adminAddInvntry(
			@RequestBody InvntryVO invntryVO
			){
		ServiceResult result = medicineService.addInvntry(invntryVO);
		
		if(result.equals(ServiceResult.OK)) {
			return ResponseEntity.ok(result);
		} else {
			return ResponseEntity.badRequest().build();
		}
	}
	@GetMapping("/wrhousngVOs")
	public ResponseEntity<List<WrhousngVO>> adminGetWrhousngVOList(
			@RequestParam String prductNo
			, @RequestParam int sectorSn
			){
		ParamMap paramMap = ParamMap.init();
		paramMap.put("prductNo", prductNo);
		paramMap.put("sectorSn", sectorSn);
		
		List<WrhousngVO> dataList = medicineService.getWrhousngVOList(paramMap);
		log.info("prductNo : "+prductNo);
		if(dataList != null && !dataList.isEmpty()) {
			return ResponseEntity.ok(dataList);
		} else {
			return ResponseEntity.noContent().build();
		}
	}
	
	@GetMapping("/invntries")
	public ResponseEntity<List<InvntryVO>> adminGetInvntryList(
			@RequestParam String prductNo
			,@RequestParam int sectorSn
			){
		ParamMap paramMap = ParamMap.init();
		paramMap.put("prductNo", prductNo);
		paramMap.put("sectorSn", sectorSn);
		List<InvntryVO> dataList = medicineService.getInvntryList(paramMap);
		log.info("dataList : "+dataList.toString());
		if(dataList != null && !dataList.isEmpty()) {
			return ResponseEntity.ok(dataList);
		} else {
			return ResponseEntity.noContent().build();
		}
	}
	@DeleteMapping("/invntry")
	public ResponseEntity<ServiceResult> adminDelInvntry(
			@RequestBody InvntryVO invntryVO
			){
		
		ServiceResult result = medicineService.delInvntry(invntryVO);
		
		if(result.equals(ServiceResult.OK)) {
			return ResponseEntity.ok(result);
		} else {
			return ResponseEntity.badRequest().build();
		}
	}
	@PutMapping("/invntry")
	public ResponseEntity<ServiceResult> adminUpdInvntry(
			@RequestBody InvntryVO invntryVO
			){
		ServiceResult result = medicineService.updInvntry(invntryVO);
		
		if(result.equals(ServiceResult.OK)) {
			return ResponseEntity.ok(result);
		} else {
			return ResponseEntity.badRequest().build();
		}
	}
	
//	@PostMapping("/medicine")
//	@PUtMapping("/medicine")
//	@DELETEtMapping("/medicine")
	
	
	
}
