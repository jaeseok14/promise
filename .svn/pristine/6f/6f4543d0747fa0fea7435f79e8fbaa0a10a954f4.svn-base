package kr.or.ddit.admin.adminDrugManagement.service;


import java.util.List;

import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PrductVO;

public interface IAdminDrugManagementService {
	
	// 검색에 맞는 의약품 갯수 구하는 메서드 추가로 분류까지 포함
	public int selectDrugListCount(PaginationInfoVO<PrductVO> paInfoVO);
	
	// 검색에 맞는 의약품 데이터 구하는 메서드
	public List<PrductVO> selectDrugList(PaginationInfoVO<PrductVO> paInfoVO);
	
	// 검색 조건에 맞는 일반의약품 갯수 구하는 메서드
	public int selectDrugNomalCount(PaginationInfoVO<PrductVO> paInfoVO);
	
	// 검색조건만 해당하는 의약품 갯수 조회
	public int selectDrugCount(PaginationInfoVO<PrductVO> paInfoVO);
	
	// 검색 조건에 맞는 전문의약품 갯수 구하는 메서드
	public int selectDrugMajorCount(PaginationInfoVO<PrductVO> paInfoVO);
	
	// 의약품 분류 데이터 가져오는 메서드
	public List<String> selectDrugClasList(String clas);
	
	// 의약품 이미지 파일 저장 메서드
	public ServiceResult insertDrugFile(List<MultipartFile> files) throws Exception;

	// 새로운 의약품 데이터 저장 메서드
	public int insertDrug(PrductVO prductVO);
	
	// 의약품 세부정보 가져오기 파일 포함
	public PrductVO selectDrugDetail(String mdcinSn);
	
	// 해당하는 소분류 데이터명 가져오기
	public String selectSclasNm(String mdcinSn);
	
	// 의약품 이미지 파일 삭제 메서드
	public int deleteDrugImg(String fileNo);
	
	// 의약품 이미지 파일 수정 메서드
	public int updateDrugFile(List<MultipartFile> files, PrductVO prductVO) throws Exception;

	// 의약품 데이터 수정
	public int updateDrugData(PrductVO prductVO);
	
	// 해당 의약품의 제품번호 가져오기
	public String selectPrductNo(String mdcinSn);

	// 의약품의 중분류에 해당하는 소분류 번호리스트 가져오기
	public List<String> selectDrugClasNoList(String mdcinTy);

	// 의약품 삭제여부 설정
	public ServiceResult drugDelete(String mdcinSn);
	
	
	
	


}
