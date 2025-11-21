// 게시글 VO
package kr.or.ddit.pharmacist.pharmacistinquiry.vo;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.security.vo.CustomUser;
import lombok.Data;

@Data
public class PharmacistinquiryVO {
	
	private String  bbsNo;       
    private String  bbsYn;       
    private String  bbsSj;
    private String  bbsCn;
    private int  bbsWrter=((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
    private String  bbsWritngDt;
    private Integer bbsRdcnt;
    private String  bbsSttus;

    // 파일
    private int fileGroupNo;
    private String  fileSavePath;
    private String fileNm;
    private MultipartFile upload; 
    
	private String answerWrter;
    private String answerWritngDt;
    private String answerCn;
    
    private String userNm;
    
}
