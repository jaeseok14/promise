package kr.or.ddit.admin.adminFoodList.mapper;


import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.AttachfileVO;
import kr.or.ddit.vo.FileVO;
import kr.or.ddit.vo.FoodDetailVO;
import kr.or.ddit.vo.FoodVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.ProductFileVO;
import kr.or.ddit.vo.SclasVO;

@Mapper
public interface FoodMapper {
	FoodDetailVO getHtfsDetail();
	List<FoodDetailVO> getFoodList();
	FoodDetailVO getHtfsDetail(String htfsSttemntNo);
	void registerHtfs(FoodVO food);
	List<String> getSclasCodesByPrductNo(String prductNo);
	FoodDetailVO getPrductByNo(String prductNo);
	int updatePrduct(FoodDetailVO foodDetailVO);
	int updateHtfs(FoodDetailVO foodDetailVO);      // HTFS 업데이트용
	int deleteProduct(String prductNo);
	// FileGroupNo를 가져온다(파일 등록 시, 하나의 그룹번호를 활용하기 위함)
	int selectFileGroupNo();
	void insertAttachfile(ProductFileVO attch);
	void insertFood(PrductVO prductVO);
	void insertHtfs(PrductVO prductVO);
	void deleteHtfs(String prductNo);
	List<AttachfileVO> getAttachFilesByGroupNo(int fileGroupNo);
	FileVO noticeDownload(int fileNo);
	FoodDetailVO selectNotice(String prductNo);
	
	// 븐류코드 3번에 해당하는 건강기능식품 분류 목록 가져오기
	List<SclasVO> selectSclasByThree();
	int selectHtfsCount(PaginationInfoVO<FoodDetailVO> paginationInfoVO);
	List<FoodDetailVO> selectHtfsList(PaginationInfoVO<FoodDetailVO> paginationInfoVO);
	void insertKeyword(PrductVO prductVO);

	
}