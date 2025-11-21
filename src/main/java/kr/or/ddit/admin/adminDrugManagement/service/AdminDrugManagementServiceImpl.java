package kr.or.ddit.admin.adminDrugManagement.service;

import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminDrugManagement.mapper.IAdminDrugManagementMapper;
import kr.or.ddit.security.vo.CustomUser;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.ProductFileVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class AdminDrugManagementServiceImpl implements IAdminDrugManagementService {
	
	@Autowired
	private IAdminDrugManagementMapper mapper;
	
	// 검색에 맞는 의약품 갯수 구하는 메서드 추가로 분류까지 포함
	public int selectDrugListCount(PaginationInfoVO<PrductVO> paInfoVO) {
		int cnt = mapper.selectDrugListCount(paInfoVO);
		return cnt;
	}

	//검색에 맞는 의약품 데이터 구하는 메서드
	@Override
	public List<PrductVO> selectDrugList(PaginationInfoVO<PrductVO> paInfoVO) {
		
		return mapper.selectDrugList(paInfoVO);
	}

	// 검색 조건에 맞는 일반의약품 갯수 구하는 메서드
	@Override
	public int selectDrugNomalCount(PaginationInfoVO<PrductVO> paInfoVO) {
		int cnt = mapper.selectDrugNomalCount(paInfoVO);

		return cnt;
	}
	
	// 검색 조건에 맞는 전문의약품 갯수 구하는 메서드
	@Override
	public int selectDrugMajorCount(PaginationInfoVO<PrductVO> paInfoVO) {
		int cnt = mapper.selectDrugMajorCount(paInfoVO);
		return cnt;
	}

	// 검색조건만 해당하는 의약품 갯수 조회
	@Override
	public int selectDrugCount(PaginationInfoVO<PrductVO> paInfoVO) {
		int cnt = mapper.selectDrugCount(paInfoVO);
		return cnt;
	}

	// 의약품 분류 데이터 가져오는 메서드
	@Override
	public List<String> selectDrugClasList(String clas) {
		List<String> clasList = new ArrayList<>();
		
		if(clas.equals("일반의약품")) {
			clas = "1";
		}
		if(clas.equals("전문의약품")) {
			clas = "2";
		}
		
		clasList =  mapper.selectDrugClasList(clas);
		return clasList;
	}
	
	// 의약품 이미지 파일 저장 메서드
	@Override
	@Transactional
	public ServiceResult insertDrugFile(List<MultipartFile> files) throws Exception {
		
		int groupNo = mapper.selectNewGroupNo();
		
		ServiceResult result = ServiceResult.OK;
		uploadFiles(files, groupNo);
		
		return result;
	}
	
	// 파일 업로드 메소드
		private void uploadFiles(List<MultipartFile> files, int groupNo) throws Exception {
			String saveLocate = "D:/team3" + "/document/attachfile/mdcin/" + groupNo;
			
			File sFile = new File(saveLocate);
			if(!sFile.exists()) {
				sFile.mkdirs();
			}
			
			if(files != null && files.size() > 0) {
				for(MultipartFile fileVo : files) {
					String saveName = UUID.randomUUID().toString();
					saveName += "_" + fileVo.getOriginalFilename().replaceAll(" ", "_");
					String path = saveLocate + "/" + saveName;
					String fileName = "/document/attachfile/mdcin/" + groupNo +"/"+ saveName;
					
					ProductFileVO productFileVO = new ProductFileVO();
					productFileVO.setGroupNo(groupNo);
					productFileVO.setFileSavepath(path);
					productFileVO.setFileName(fileName);
					
					mapper.insertDrugFileData(productFileVO);
					
					File destFile = new File(path);
					fileVo.transferTo(destFile);
				}
			}
			
			
		}
		
	// 새로운 의약품 데이터 저장 메서드
	@Override
	@Transactional
	public int insertDrug(PrductVO prductVO) {
		
		
		
		// 파일 그룹번호 시퀀스로 가져오기
		int groupNo = mapper.selectGroupNo();
		prductVO.setFileGroupNo(groupNo);
		
		// 제품번호 시퀀스로 가져오기
		String prductNo = mapper.selectPrductNo();
		prductVO.setPrductNo(prductNo);
		
		// 소분류 번호 가져오기
		String sclasNo = mapper.selectSclasNo(prductVO);
		prductVO.setSclasNo(sclasNo);
		
		// 임시로 분류관리기능 없는 상황에서 의약품 타입 넣기
		if(prductVO.getClas().equals("1")) {
			prductVO.setClasNm("일반의약품");
		}else {
			prductVO.setClasNm("전문의약품");
		}
		
		int userNo = ((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
		Map<String, Object> param = new HashMap<>();
		param.put("userNo", userNo);
		param.put("prductNo", prductNo);
		
		int cnt  = mapper.insertNewDrug(prductVO);
		int cnt2 = mapper.insertNewMdcin(prductVO);
		int cnt3 = mapper.insertNewKeyword(prductVO);
		int cnt4 = mapper.insertWrhousng(param);
		
		cnt = cnt + cnt2 + cnt3 + cnt4;
		
		return cnt;
	}
	
	// 의약품 세부정보 가져오는 메서드
	@Override
	public PrductVO selectDrugDetail(String mdcinSn) {
		PrductVO prductVO = mapper.selectDrugDetail(mdcinSn);
		log.info("prductVO : " + prductVO);
		List<String> fileNm = mapper.selectDrugFile(mdcinSn);
		prductVO.setFileNm(fileNm);
		log.debug("fileNm : {}", prductVO.getFileNm());
		
		List<String> fileNoList = mapper.selectDrugFileNo(mdcinSn);
		prductVO.setFileNoList(fileNoList);
		return prductVO;
	}

	@Override
	public String selectSclasNm(String mdcinSn) {
		return mapper.selectSclasNm(mdcinSn);
	}
	
	// 의약품 이미지 삭제 메서드
	@Override
	@Transactional
	public int deleteDrugImg(String fileNo) {
		
		int cnt = mapper.deleteDrugImg(fileNo);
		
		return cnt;
	}
	
	// 의약품 이미지 파일 데이터 수정
	@Override
	@Transactional
	public int updateDrugFile(List<MultipartFile> files, PrductVO prductVO) throws Exception {
		int groupNo = mapper.selectMdGroupNo(prductVO.getMdcinSn());
		
		if(groupNo == 0) {
			groupNo = mapper.selectNewGroupNo();
		}
		
		uploadFiles(files, groupNo);
		
		return groupNo;
	}
	
	// 의약품 데이터 수정 메서드
	@Override
	@Transactional
	public int updateDrugData(PrductVO prductVO) {
		int cnt1 = mapper.updateDrugData(prductVO);
		int cnt2 = mapper.updateKwData(prductVO);
		int cnt3 = mapper.updateMdcin(prductVO);
		return (cnt1 + cnt2 + cnt3);
	}
	
	// 해당하는 의약품의 제품번호 가져오는 메서드
	@Override
	public String selectPrductNo(String mdcinSn) {
		String prductNo = mapper.selectMdPrductNo(mdcinSn);
		return prductNo;
	}
	
	// 의약품의 중분류에 해당하는 소분류 번호리스트 가져오기 
	@Override
	public List<String> selectDrugClasNoList(String mdcinTy) {
		List<String> clasNoList = new ArrayList<>();
		
		if(mdcinTy.equals("일반의약품")) {
			mdcinTy = "1";
		}
		if(mdcinTy.equals("전문의약품")) {
			mdcinTy = "2";
		}
		
		clasNoList =  mapper.selectDrugClasNoList(mdcinTy);
		return clasNoList;
	}

	@Override
	@Transactional
	public ServiceResult drugDelete(String mdcinSn) {
		
		ServiceResult result = null;
		
		int cnt = mapper.drugDelete(mdcinSn);
		
		if(cnt > 0) {
			result = ServiceResult.OK;
		}
		
		return result;
	}
	
	
				
				
	

}
