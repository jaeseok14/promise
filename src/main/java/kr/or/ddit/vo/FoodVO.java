package kr.or.ddit.vo;

import lombok.Data;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.springframework.web.multipart.MultipartFile;

@Data
public class FoodVO {
	private int prductNo;       // 제품번호 (필수)
    private int htfsSttemntNo;   // 제조신고번호
    private int sclasNo;         // 소분류번호
    private int htfsInvntryQy;  // 재고수량

    // 화면 표시용 (JOIN 컬럼들)
    private String prductNm;       // 제품명
    private String prductMakr;     // 제조사
    private Integer prductSelPc;   // 판매가
    private String prductSttus;    // 판매여부
    private Date prductRegistDt;   // 등록일
    
    private MultipartFile[] foFile;
    private List<FoodFileVO> foodFileList;
    //게시글 입력시, 추가된 파일들을 수정할 때 담아올 파일 번호 그룹
    private int fileCount;
    
    
    public void setBoFile(MultipartFile[] foFile) {
		 this.foFile = foFile;
		 
		 if(foFile !=null) {
			 List<FoodFileVO> foodFileList = new ArrayList<>();
			 for(MultipartFile item : foFile) {
				 if(StringUtils.isBlank(item.getOriginalFilename())) {
					 continue;
				 }
				 FoodFileVO foodFileVO = new FoodFileVO(item);
				 foodFileList.add(foodFileVO);
			 }
			 this.foodFileList = foodFileList;
		 }
	 }
    
    
}