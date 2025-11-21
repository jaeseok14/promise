package kr.or.ddit.vo;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Set;

import org.apache.commons.lang3.StringUtils;
import org.springframework.web.multipart.MultipartFile;

import lombok.Data;

@Data
public class FoodDetailVO {
	//제품
	private String prductNo; 
    private String prductNm;
    private String prductStndrd;
    private String prductUnit;
    private String prductMakr;
    
    
    private Integer prductSlePc;
    private String prductSttus;
    private Date prductRegistDt;
    private String prductUntpc;
    private String detailImagePath;
    private String takngMth;
    private String prductEfcyCn;
    private String prductSdfctAtpnCn;
    private Integer fileGroupNo;
    private String newSttus;
    
    

    //건강기능식품
    private String htfsSttemntNo;
    private String sclasNo;
    private List<String> sclasCodes;
    private int htfsInvntryQy;
    private String htfsDc;
    private Integer cnt; 
    private Set<String> sclasCodesSet;
    private List<MultipartFile> fileList;
	private List<AttachfileVO> attachFiles;
	
	//첨부파일
	private String fileSavePath;
	
	// 키워드 컬럼
	private int kwrdNo;
	private String kwrdCn;
	private List<PrdlstKwrdVO> prdlstKwrdList;

	public void setFileList(List<MultipartFile> fileList) {
		 this.fileList = fileList;
		 
		 if(fileList !=null) {
			 List<AttachfileVO> htfsFileList = new ArrayList<>();
			 for(MultipartFile item : fileList) {
				 if(StringUtils.isBlank(item.getOriginalFilename())) {
					 continue;
				 }
				 AttachfileVO attachFileVO = new AttachfileVO(item);
				 htfsFileList.add(attachFileVO);
			 }
			 this.attachFiles = htfsFileList;
		 }
	}
	
}