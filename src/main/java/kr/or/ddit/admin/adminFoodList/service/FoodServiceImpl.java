package kr.or.ddit.admin.adminFoodList.service;


import java.io.File;
import java.io.IOException;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminFoodList.mapper.FoodMapper;
import kr.or.ddit.vo.AttachfileVO;
import kr.or.ddit.vo.FileVO;
import kr.or.ddit.vo.FoodDetailVO;
import kr.or.ddit.vo.FoodVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.ProductFileVO;
import kr.or.ddit.vo.SclasVO;

@Service
public class FoodServiceImpl implements FoodService{

	@Value("${kr.or.ddit.upload.path}")
	private String savePath;
	
	@Autowired
	private FoodMapper foodMapper;
	
	//등록
	@Override
	public ServiceResult insertNotice(PrductVO prductVO) {
		
	  
		// 1.파일그룹 및 파일상세(attachfile)
		// 2.제품(prduct)
		// 3.건기식(htfs)
		List<MultipartFile> fileList = prductVO.getFileList();
		if(fileList != null && fileList.size() > 0) {	// 건기식 등록 시, 파일 이미지 여러개 선택 했을 때
			// 다음에 해당하는 fileGroupNo를 가져온다.
			// 하나의 상품에 여러 이미지가 있을때 한 번에 가져오게끔 fileGroupNo를 묶어둠
			int fileGroupNo = foodMapper.selectFileGroupNo();
			
			
			 // 파일 복사를 진행 하면서 데이터베이스에 데이터 저장
			for(MultipartFile multi : fileList) {
				//따로 파일을 생성하는 VO 를 만든거임 
				ProductFileVO attch = new ProductFileVO(multi);
				// 파일 복사
				String fileSavePath = productFileUpload(attch);
				
				attch.setFileGroupNo(fileGroupNo);
				attch.setFileSavepath(fileSavePath);
				
				
				foodMapper.insertAttachfile(attch);
				
				//detailImagePath 설정
//				prductVO.setDetailImagePath(fileSavePath);		
				
			}
			prductVO.setFileGroupNo(fileGroupNo);
		}
		foodMapper.insertFood(prductVO);
	
		foodMapper.insertHtfs(prductVO);
			
		String[] kwrd = prductVO.getKwrdCn().split(",");
		for(String keyword : kwrd) {
			prductVO.setKwrdCn(keyword);
			foodMapper.insertKeyword(prductVO);
		}
		
		return ServiceResult.OK;
	}

				
		
		// 파일 복사 후 파일이 복사된 경로를 반환한다.
		private String productFileUpload(ProductFileVO attch) {
		String fileSavePath = savePath + "/food";

		File file = new File(fileSavePath);
		if(!file.exists()) {
			file.mkdirs();
		}
		
		String fileName = UUID.randomUUID().toString() + "_" +  attch.getFileName();
		fileSavePath += "/" + fileName;
		File nFile = new File(fileSavePath);
		// 파일 복사
		try {
			attch.getItem().transferTo(nFile);
		} catch (IllegalStateException e) {
			e.printStackTrace();
		} catch (IOException e) {
			e.printStackTrace();
		}
		
		
		
		return fileSavePath;
		
		
	}
	


	@Override
	public FoodDetailVO getHtfsDetail() {
		
		return foodMapper.getHtfsDetail();
	}


	@Override
	public List<FoodDetailVO> getFoodList() {
		
		
		
		return foodMapper.getFoodList();
	}

	@Override
	public FoodDetailVO getHtfsDetail(String htfsSttemntNo) {
		
		return foodMapper.getHtfsDetail(htfsSttemntNo);
	}


	@Override
	public void registerHtfs(FoodVO food) {
		 foodMapper.registerHtfs(food);
		
	}

	@Override
	public FoodDetailVO getPrductByNo(String prductNo) {
	    FoodDetailVO detailVO = foodMapper.getPrductByNo(prductNo);
	    
	    if (detailVO != null) {
	        // 소분류 코드 세팅
	        List<String> sclasCodeList = foodMapper.getSclasCodesByPrductNo(prductNo);
	        detailVO.setSclasCodesSet(new HashSet<>(Optional.ofNullable(sclasCodeList).orElse(Collections.emptyList())));

	        // 파일 리스트 세팅 (fileGroupNo 이용)
	        if (detailVO.getFileGroupNo() != null) {
	        	//fileGroupNo에 파일이 3개이고 그 3개를 attachFiles에 담음
	            List<AttachfileVO> attachFiles = foodMapper.getAttachFilesByGroupNo(detailVO.getFileGroupNo());
	            //3개를 뿌리는 과정
	            detailVO.setAttachFiles(attachFiles);
	        }
	    }

	    return detailVO;
	}


	
	@Override
	public ServiceResult updatePrduct(FoodDetailVO foodDetailVO) {
		
	    int cnt1 = foodMapper.updatePrduct(foodDetailVO);
	    int cnt2 = foodMapper.updateHtfs(foodDetailVO);

	    if (cnt1 > 0 && cnt2 > 0) {
	        return ServiceResult.OK;
	    } else {
	        return ServiceResult.FAILED;
	    }
	}

	@Override
	public ServiceResult deleteProduct(String prductNo) {
		
		//자식테이블(건강기능식품) 먼저 삭제
	    foodMapper.deleteHtfs(prductNo); 

	    //제품 삭제
	    int result = foodMapper.deleteProduct(prductNo);

	    if (result > 0) {
	        return ServiceResult.OK; // ✅ 삭제 성공
	    } else {
	        return ServiceResult.FAILED; // ❌ 삭제 실패
	    }
	}



	@Override
	public List<AttachfileVO> getAttachFilesByGroupNo(int fileGroupNo) {
		
		return foodMapper.getAttachFilesByGroupNo(fileGroupNo);
	}


	

	@Override
	public FileVO noticeDownload(int fileNo) {
		FileVO fileVO = foodMapper.noticeDownload(fileNo);
		if(fileVO ==null) {
			throw new RuntimeException();
		}
			//파일 다운로드 횟수 증가
		return fileVO;
	}



	@Override
	public FoodDetailVO selectNotice(String prductNo) {

		return foodMapper.selectNotice(prductNo);
	}


	// -------------------------------------------------------------------------------------------------------

	@Override
	public List<SclasVO> selectSclasByThree() {
		
		
		
		return foodMapper.selectSclasByThree();
	}



	@Override
	public int selectHtfsCount(PaginationInfoVO<FoodDetailVO> paginationInfoVO) {
		return foodMapper.selectHtfsCount(paginationInfoVO);
	}



	@Override
	public List<FoodDetailVO> selectHtfsList(PaginationInfoVO<FoodDetailVO> paginationInfoVO) {
		return foodMapper.selectHtfsList(paginationInfoVO);
	}



}

