// src/main/java/kr/or/ddit/vo/SingoVO.java
package kr.or.ddit.vo;

import com.fasterxml.jackson.annotation.JsonAlias;
import lombok.Data;

@Data
public class SingoVO {
    @JsonAlias("STTEMNT_BBS_NO")
    private Long sttemntBbsNo;

    @JsonAlias("USER_NO")
    private Integer userNo;               // 토큰으로 세팅

    // DB: NUMBER(1,0) → 정수 코드로 받음
    @JsonAlias({ "STTEMNT_TY", "sttemntTy" })
    private String sttemntTy;

    @JsonAlias({ "STTEMNT_RESN", "sttemntResn" })
    private String sttemntResn;           // 간단 사유(라벨)

    @JsonAlias({ "STTEMNT_CN", "sttemntCn" })
    private String sttemntCn;             // 상세 내용

    @JsonAlias({ "STTEMNT_TRGET_NO", "sttemntTrgetNo" })
    private String sttemntTrgetNo;        // 신고 대상 PK (약국 BCNC_NO)

    @JsonAlias({ "CNFIRM_YN", "cnfirmYn" })
    private Integer cnfirmYn;             // 0/1

    @JsonAlias({ "STTEMNT_DE", "sttemntDe" })
    private String sttemntDe;             // YYYYMMDD (DB에서 SYSDATE 사용)
    
   
    
    //각 신고합계(김소희)
    private Integer singoCnt;
}
