package kr.or.ddit.vo;

import java.util.List;

import org.springframework.security.core.context.SecurityContextHolder;

import kr.or.ddit.security.vo.CustomUser;
import lombok.Data;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;
import lombok.extern.slf4j.Slf4j;

/*
 	PaginationVO 사용법
 	1. PaginationInfoVO인스턴스 생성
 		PaginationInfoVO<VO타입> pagingVO = new PaginationInfoVO<>(스크린 사이즈, 블록 사이즈);
 	2. 현재 페이지 값 VO세팅
 		pagingVO.setCurrentPage(페이지);
	3. 테이블 전체 레코드(예시: 게시글) 수 조회
		int totalRecord = 테이블Service.select테이블Count(pagingVO);
	4. 테이블 전체 레코드 수 VO세팅
		pagingVO.setTotalRecord(totalRecord);
	5. 검색 범위에 맞는 VO리스트 조회
		List<VO타입> dataList = 테이블Service.select테이블List(pagingVO);
	6. VO리스트 VO세팅
		pagingVO.setDataList(dataList);
	7. ResponseEntity에 담아 반환하기
		1) return ResponseEntity.ok().body(pagingVO);
		2) return ResponseEntity.ok(pagingVO);
		3) return new ResponseEntity<PaginationInfoVO<VO타입>>(pagingVO,HttpStatus.OK);
		아래 코드는 점검 필요
		4) 	Map<String, Object> result = new HashMap<>();
			result.put("data", pagingVO.getDataList());
			result.put("pagination", pagingVO.getPagination());
			
			return ResponseEntity.ok(result);
 */
/**
 * <h4>페이지 VO</h4>
 * 
 * @author june
 *
 * @param <T>
 */

@Getter
@Setter
@ToString
public class PaginationInfoVO<T> {
	// 기본 Field
	private int totalRecord;		// 총 게시글 수	
	private int totalPage;			// 총 페이지 수
	private int currentPage;		// 현재 페이지
	private int screenSize = 10;	// 페이지 당 게시글 수
	private int blockSize = 5;		// 페이지 블록 수
	private int startRow;			// 시작 row
	private int endRow;				// 끝 row
	private int startPage;			// 시작 페이지
	private int endPage;			// 끝 페이지
	private List<T> dataList;		// 결과를 넣을 데이터 리스트
	private String searchType;		// 검색 타입
	private String searchWord;		// 검색 단어
	private String contextPath;		// jsp에서 이미지 넣을 때 경로 붙이기
	
	/* 우현's Field */
	private int mdNomalCount = 0;	// 일반의약품 갯수
	private int mdMajorCount = 0;	// 전문의약품 갯수
	private int totalCount = 0;	// 의약품 갯수
	
	private List<String> clasList; // 의약품 소분류명 리스트
	private List<String> clasNoList; // 의약품 소분류번호 리스트
	
	private String mdcinTy; // 일반/전문의약품 구분
	private String sclasNo; // 의약품 소분류 단건 번호
	
	private String userOrderSttus; // 주문상태
	private int orderCheck = 0;	   // 주문완료 갯수 
	private int orderCancle = 0;   // 주문취소 갯수
	private int orderBack = 0; 	   // 주문환불 갯수
	private int orderGoing = 0;	   // 배송중 갯수
	private int orderComplete = 0; // 배송완료 갯수
	
	private String bbsTy;	   // 게시판 타입
	private String bbsYn;   // 답변 여부
	private int boardNomal;		   // 일반 공지사항 갯수
	private int boardMajor;		   // 약사 공지사항 갯수
	private int inquiryNomal;	   // 일반 1대1 문의 갯수
	private int inquiryMajor;	   // 약사 1대1 문의 갯수

	/* 인섭's Field */
	private String tabName; // 탭 별 목록 조회할 때 탭 이름
	
	/* 재석's Field */
	private int userNo=((CustomUser)SecurityContextHolder.getContext().getAuthentication().getPrincipal()).getMember().getUserNo();
	
	/* 소희's Field */
	private String sttemntTy;
	
    private String sttemntResn;

    public String getSttemntResn() {
        return sttemntResn;
    }

    public void setSttemntResn(String sttemntResn) {
        this.sttemntResn = sttemntResn;
    }
    
	private int bcncNo;        // 약국 번호 
	private String mode;       // "NEW" | "FINISH" | "ALL"
	private String fromDate;   // "YYYY-MM-DD" (포함)
	private String toDate; 
	
	
	/* Method -----------------------------------------------------*/
	public PaginationInfoVO() {
		super();
	}
	
	// PaginationInfoVO 객체를 만들때, 한 페이지당 게시글 수와 페이지 블록 수를 원하는 값으로 초기화 할 수 있다.
	public PaginationInfoVO(int screenSize, int blockSize) {
		super();
		this.screenSize = screenSize;
		this.blockSize = blockSize;
	}
	
	public void setTotalRecord(int totalRecord) {
		this.totalRecord = totalRecord;
		// ceil은 올림
		totalPage = (int) Math.ceil(totalRecord / (double) screenSize);
		
		
	}

	public void setCurrentPage(int currentPage) {
		this.currentPage = currentPage;				// 현재 페이지 ( ex: 1)
		endRow = currentPage * screenSize;			// 끝 row = 현재 페이지 * 한 페이지당 게시글 수 ( row = 1 * 10)
		startRow = endRow - (screenSize - 1);		// 시작 row = 끝 row - (한 페이지당 게시글 수 - 1)
		// 마지막 페이지 = (현재 페이지 + (페이지 블록 사이즈 - 1)) / 페이지 블록 사이즈 * 페이지 블록 사이즈
		// 마지막 페이지 = (1 + (5-1)) / 5 * 5
		endPage = (currentPage + (blockSize - 1)) / blockSize * blockSize;	
		startPage = endPage - (blockSize - 1);

	}
	
	// 페이징 html 작성
	public String getPagingHTML() {
		StringBuffer html = new StringBuffer();
		
		if (startPage > 1) {
//			html.append("	 <a href='/drugListData' class='page-link' tabindex='-1' data-page='"
//					+ (startPage - blockSize) + "'><span class=\"section_page page_off page_prev\">이전</span></a>");
			html.append("<span class=\"section_page page_next page_prev\" tabindex='-1' data-page=\"" + (startPage - blockSize) + "\">이전</span>");
		}
		for (int i = startPage; i <= (endPage < totalPage ? endPage : totalPage); i++) {
			if (i == currentPage) {
				html.append("<span class=\"section_page page_on\">" + i + "</span>");
			} else {
//				html.append(
//						"<a href='/drugListData' class='page-link' data-page='" + i + "'><span class=\"section_page\">" + i + "</span></a>");
				html.append(
						"<span class=\"section_page\" data-page=\"" + i + "\">" + i + "</span>");
			}
		}
		if (endPage < totalPage) {
//			html.append("	<a href='/drugListData' class='page-link' data-page='" + (endPage + 1)
//					+ "'><span class=\"section_page page_next\">Next</span></a>");
			html.append("<span class=\"section_page page_next\" data-page=\"" + (endPage + 1) + "\">Next</span>");
		}
		
		return html.toString();
	}
	
	// 약사 페이징 html 작성
	public String getPagingPharmHTML() {
		StringBuffer html = new StringBuffer();
		
		if (startPage > 1) {
//			html.append("	 <a href='/drugListData' class='page-link' tabindex='-1' data-page='"
//					+ (startPage - blockSize) + "'><span class=\"section_page page_off page_prev\">이전</span></a>");
			html.append("<span class=\"list_paging\" data-page=\"" + (startPage - blockSize) + "\"><img src=\""+contextPath+"/resources/pharmacist/img/icon/prev_arrow.svg\" alt=\"이전으로\"></span>");
		}
		for (int i = startPage; i <= (endPage < totalPage ? endPage : totalPage); i++) {
			if (i == currentPage) {
				html.append("<span class=\"list_paging list_paging_on\" data-page=\"\" + i + \"\">" + i + "</span>");
			} else {
//				html.append(
//						"<a href='/drugListData' class='page-link' data-page='" + i + "'><span class=\"section_page\">" + i + "</span></a>");
				html.append(
						"<span class=\"list_paging\" data-page=\"" + i + "\">" + i + "</span>");
			}
		}
		if (endPage < totalPage) {
//			html.append("	<a href='/drugListData' class='page-link' data-page='" + (endPage + 1)
//					+ "'><span class=\"section_page page_next\">Next</span></a>");
			html.append("<span class=\"list_paging\" data-page=\"" + (endPage + 1) + "\"><img src=\""+contextPath+"/resources/pharmacist/img/icon/next_arrow.svg\" alt=\"다음으로\"></span>");
		}
		
		return html.toString();
	}
	public void addSearchParam(String searchKey, String searchValue) {
		if(!searchValue.isBlank()) {
			this.setSearchType(searchKey);
			this.setSearchWord(searchValue);
		}
	}
}