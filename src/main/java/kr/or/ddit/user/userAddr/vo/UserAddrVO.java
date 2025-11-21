// src/main/java/kr/or/ddit/user/userAddr/vo/UserAddrVO.java
package kr.or.ddit.user.userAddr.vo;

import lombok.Data;

@Data
public class UserAddrVO {
    private Integer userAdresNo;
    private Integer userNo;
    private String userAdresNm;
    private String userBassAdres;
    private String userZipNo;
    private String userDetailAdres;
    private String recptrNm;
    private String recptrMbtlnum;
    private String userAdresSttus; // Y/N
    private String commonEntrAnPassword;
}
