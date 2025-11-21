package kr.or.ddit.admin.adminDrugManagement.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.ProductFileVO;

@Mapper
public interface IAdminDrugManagementMapper {

	public int selectDrugListCount(PaginationInfoVO<PrductVO> paInfoVO);

	public List<PrductVO> selectDrugList(PaginationInfoVO<PrductVO> paInfoVO);

	public int selectDrugNomalCount(PaginationInfoVO<PrductVO> paInfoVO);

	public List<String> selectDrugClasList(String clas);

	public int selectNewGroupNo();

	public int selectGroupNo();

	public void insertDrugFileData(ProductFileVO productFileVO);

	public int insertNewDrug(PrductVO prductVO);

	public String selectPrductNo();

	public int insertNewMdcin(PrductVO prductVO);

	public String selectSclasNo(PrductVO prductVO);

	public int insertNewKeyword(PrductVO prductVO);

	public int selectDrugCount(PaginationInfoVO<PrductVO> paInfoVO);

	public int selectDrugMajorCount(PaginationInfoVO<PrductVO> paInfoVO);

	public PrductVO selectDrugDetail(String mdcinSn);

	public List<String> selectDrugFile(String mdcinSn);

	public String selectSclasNm(String mdcinSn);

	public int deleteDrugImg(String fileNo);

	public int selectDrugFileGroupNo(PrductVO prductVO);

	public int selectNewFileNo();

	public List<String> selectDrugFileNo(String mdcinSn);

	public int selectMdGroupNo(String mdcinSn);

	public int updateDrugData(PrductVO prductVO);

	public String selectMdPrductNo(String mdcinSn);

	public int updateKwData(PrductVO prductVO);

	public int updateMdcin(PrductVO prductVO);

	public List<String> selectDrugClasNoList(String mdcinTy);

	public int drugDelete(String mdcinSn);

	public int insertWrhousng(Map<String, Object> param);



}
