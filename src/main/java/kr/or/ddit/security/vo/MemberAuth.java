package kr.or.ddit.security.vo;

import lombok.Data;

@Data
public class MemberAuth {
    private int userNo;   // 회원 번호 (외래키로 회원 테이블과 연결됨) PK,FK
    private String author;  // 권한 이름 (예: ROLE_USER, ROLE_ADMIN 등) 
}
