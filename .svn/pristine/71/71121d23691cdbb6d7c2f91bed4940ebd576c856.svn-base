JSP 파일 규칙

비동기 POST 요청시
headers : {"${_csrf.headerName}" : "${_csrf.token}" }
꼭 넣어서 같이보내기


1. 기본 저장 위치
- 모든 JSP 파일은 views 폴더에 저장
- 역할(약사 / 관리자)에 따라 대분류 폴더로 구분

2. 대분류 폴더
- druger  → 약사 페이지
- admin → 관리자 페이지
  (일반인 페이지는 JSP가 아닌 React로 개발)

3. 중분류 폴더
- 약사(druger)
  - 페이지 수가 적으면 중분류 폴더 없이 JSP 파일 직접 저장
  - 예)
    views/druger/mypage.jsp
    views/druger/order_list.jsp
- 관리자(admin)
  - 관련 JSP가 하나만 있어도 중분류 폴더 필수 생성 (혼동 방지)
  - 예)
    views/admin/member/member_list.jsp
    views/admin/member/member_detail.jsp
    views/admin/order/order_list.jsp

4. 폴더 구조 예시
views/
 ├── druger/        # 약사 페이지
 │    ├── mypage.jsp
 │    └── order_list.jsp
 │
 └── admin/       # 관리자 페이지
      ├── member/
      │     ├── member_list.jsp
      │     └── member_detail.jsp
      └── order/
            ├── order_list.jsp
            └── order_detail.jsp
