package kr.or.ddit.admin.adminFoodList.service;

import java.util.List;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.AttachfileVO;
import kr.or.ddit.vo.FileVO;
import kr.or.ddit.vo.FoodDetailVO;
import kr.or.ddit.vo.FoodVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.SclasVO;



public interface FoodService {
	FoodDetailVO getHtfsDetail();
	List<FoodDetailVO> getFoodList();
	FoodDetailVO getHtfsDetail(String htfsSttemntNo);
	void registerHtfs(FoodVO food);
	FoodDetailVO getPrductByNo(String prductNo);
	ServiceResult updatePrduct(FoodDetailVO foodDetailVO);
	ServiceResult deleteProduct(String prductNo);
	// 제품 및 건기식 등록 이벤트
	ServiceResult insertNotice(PrductVO prductVO);
	List<AttachfileVO> getAttachFilesByGroupNo(int fileGroupNo);
	FileVO noticeDownload(int fileNo);
	FoodDetailVO selectNotice(String prductNo);
	
	// 분류코드 3번에 해당하는 건강기능식품 분류 목록 가져오기
	List<SclasVO> selectSclasByThree();
	// 건강기능식품 분류 코드에 따라 총 게시글 수 가져오기
	int selectHtfsCount(PaginationInfoVO<FoodDetailVO> paginationInfoVO);
	// 건강기능식품 분류 코드에 따라 1페이지 당 ScreenSize 갯수 만큼 목록 가져오기
	List<FoodDetailVO> selectHtfsList(PaginationInfoVO<FoodDetailVO> paginationInfoVO);

}