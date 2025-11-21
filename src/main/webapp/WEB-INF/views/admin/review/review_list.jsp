<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt"%>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %> 
<!DOCTYPE html>
<html>

	 <%@include file="/WEB-INF/views/adminModule/head.jsp" %>

<body>

    <span class="wrap">
        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>

        <span class="section_wrap">
            <span class="section_title_wrap">
                <span class="section_title">리뷰관리</span>
                <span class="section_btn_wrap">
                    <button type="button" class="del_btn">삭제하기</button>
                </span>
            </span>
             <form id="searchForm" method="get" action="/admin/reviewList"> 
			    <input type="hidden" name="page" id="page" value="1" />
			    <input type="hidden" name="searchType" id="searchType" value="all" />
			    <input type="hidden" name="searchWord" id="searchWord" />
			    <sec:csrfInput/>
			</form>

            <span class="section_filter_wrap">
                <span class="section_filter_top">
                    <span class="main_tab_wrap">
                <c:set value="${paginationInfoVO.dataList}" var="reviewList"/>
                <c:set var="reviewTotalCount" value="0" />
				<%-- reviewList 총 개수 계산 로직 --%>
				<c:if test="${not empty reviewList}">
				    <c:set var="reviewTotalCount" value="${fn:length(reviewList)}" /> 
				</c:if>
				
				
				
				<%-- '전체' 탭에 계산된 총 개수 출력 --%>
				<span class="main_tab main_tab_on">
				    <span class="tab_name">전체</span>
				    <span class="tab_num"><span>${reviewTotalCount}</span></span>
				</span>	
                    </span>
                    <span class="section_search_wrap">
                        <span class="search_select_wrap">
                            <span class="search_select">전체</span>
                            <span class="search_option_wrap">
                                <span class="search_option" data-type="all">전체</span>
                                <span class="search_option ${searchType eq 'person' ? 'selected' :'' }" data-type="person">작성자</span>
                                <span class="search_option ${searchType eq 'content' ? 'selected' :'' }" data-type="content">내용</span>
                            </span>
                        </span>
                        <span class="search_input"><input type="text" placeholder="검색어를 입력해주세요"></span>
                        <button type="button" class="search_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색"></button>
                    </span>
                </span>
            </span>
            <span class="section_table_wrap">
                <table class="section_table" cellspacing="0" cellpadding="0">
                    <thead>
                        <tr>
                            <td class="td_check td_check_all"><input type="checkbox"></td>
                            <td class="td_num">No.</td>
                            <td class="td_name">제품명</td>
                            <td class="td_name">리뷰내용</td>
                            <td class="td_id">작성자</td>
                            <td class="td_date">작성일</td>
                            <td class="td_view">노출여부</td>
                        </tr>
                    </thead>
                   <tbody id="reviewTableBody">
					<c:set value="${paginationInfoVO.dataList}" var="reviewList"/>
					
					<%-- 🚨 한 번의 c:forEach로 모든 <tr>과 <td>를 감쌉니다. --%>
					<c:forEach var="review" items="${reviewList}" varStatus="status">
					    <tr>
					        <td class="td_check"><input type="checkbox" class="reviewChk" value="${review.reviewNo}"></td>
					        <td class="td_num">${review.reviewNo}</td> 
					        <td class="td_name">
						    <span class="review_item">
						        <span class="review_item_img">
						            <c:set var="imgPath" value="${review.reviewimg}" />
						            <c:set var="webImgPath" value="${fn:replace(imgPath, 'D:/Team3/document/attachfile/', '/upload/')}" />
						            <img src="${webImgPath}" alt="제품" />
						        </span>
						        <span class="review_item_name_wrap">
						            <span class="review_item_name_inner">
						                <span class="review_item_name">
						                    ${review.productName}
						                </span>
						                <span class="review_item_star">
						                    <img src="${pageContext.request.contextPath}/resources/admin/img/icon/star${review.reviewScore}.svg" alt="별점">
						                </span>
						            </span>
						        </span>
						    </span>
						</td>
					        <td class="td_name td_whitespace">${review.reviewCn}</td>
					        <td class="td_id">${review.writerId }</td> 
					        <td class="td_date">
					            <%-- 🚨 날짜 String to Date 변환 및 포맷팅 --%>
                                <c:if test="${not empty review.reviewDt}">
                                    <fmt:parseDate value="${review.reviewDt}" var="parsedDate" pattern="yyyy-MM-dd HH:mm:ss" />
                                    <fmt:formatDate value="${parsedDate}" pattern="yyyy.MM.dd" />
                                </c:if>
					        </td>
					        <td class="td_view">
					            <input type="checkbox" name="confirmStatus" value="${review.reviewNo}" <c:if test="${review.expsrYn == 1}">
					            checked="checked"
					        </c:if>
					       /></td>
					    </tr>
					</c:forEach>
				</tbody>
                </table>
            </span>

            <style>
            </style>

               <span class="section_page_wrap">
                <span class="section_page_inner" id="pagingArea">
                    ${paginationInfoVO.pagingHTML }
                </span>
            </span>
        </span>
    </span>

</body>
<script type="text/javascript">
// 🚨 전역 변수로 선언 (다른 이벤트 핸들러에서 사용 가능하도록)
let pagingArea = $("#pagingArea");
let searchForm = $("#searchForm");
let searchInput = $(".search_input input[type='text']");


$(document).on("change", "input[name='confirmStatus']", function() {
    const $this = $(this); 
	const isChecked = $(this).prop("checked");
    const reviewNo = $(this).val();

    const data = {
    		reviewNo: reviewNo,
    		expsrYn: isChecked ? 1 : 0
    };
    
    $.ajax({
        url: "/admin/review/update",
        type: "POST",
        contentType: "application/json;charset=utf-8",
        data: JSON.stringify(data),
        headers : {"${_csrf.headerName}" : "${_csrf.token}"},
        success: function(res) {
        	if (res.trim() === "OK") { // .trim() 추가하여 안전하게 비교
            	if(isChecked){
            	    alert("리뷰 노출이 완료되었습니다.");	
                } else {
                    alert("리뷰 노출 처리가 취소되었습니다.");
                }
            } else {
                alert("확인 처리에 실패했습니다.");
                $this.prop("checked", !isChecked);
        }
        },
        error : function(xhr, status, error){ // 에러 함수 인자 수정
			console.log("Status:", xhr.status);
			console.log("Error:", error);
            $this.prop("checked", !isChecked); 
            alert("❌ 서버 오류 발생!");
		}
	});
});

// 🚨 페이징 영역 클릭 시
pagingArea.on("click", "span", function(event){
	event.preventDefault();
	let pageNo = $(this).data("page");
	if(pageNo){
		$("#page").val(pageNo);
	}
	// 검색 조건 유지
	$("#searchType").val("${searchType}");
	$("#searchWord").val("${searchWord}");
	
	searchForm.submit();
});


$(function(){
	let delbtn = $(".del_btn");			// 삭제 버튼
	
    // 🚨 로딩 시 기존 검색 조건 값 복원 (select 박스 텍스트 복원 포함)
    const currentSearchType = "${searchType}";
    const currentSearchWord = "${searchWord}";
    
    // 검색 타입 복원
    if (currentSearchType && currentSearchType !== "all") {
        let selectedOption = $('.search_option[data-type="' + currentSearchType + '"]');
        if (selectedOption.length) {
             $(".search_select").text(selectedOption.text());
        }
    }
    // 검색어 복원
    if (currentSearchWord !== "") {
        searchInput.val(currentSearchWord);
    }
});


// 🚨 '전체' 탭 클릭 시 이벤트 (검색 조건 초기화 후 목록 로드)
$(document).on("click", ".main_tab_on", function() {
    // 이미 '전체' 탭이므로, 검색 조건을 초기화하고 폼 전송
    $("#searchType").val("all");
    $("#searchWord").val("");
    $("#page").val(1);
    searchForm.submit();
});


// 옵션 목록 열기/닫기
$(".search_select").click(function() {
    var optionWrap = $(this).siblings(".search_option_wrap");
    if(optionWrap.is(":visible")) {
        optionWrap.slideUp();
    } else {
         $(".search_option_wrap").slideUp(); 
         optionWrap.slideDown();
    }
});

// 🚨 옵션 클릭 시 searchType hidden 필드에 값 설정
$(".search_option").click(function() {
    var selectedText = $(this).text(); 
    var selectedType = $(this).data("type"); 

    // 🚨 searchType hidden 필드에 data-type 값 설정
    $("#searchType").val(selectedType);

    $(this).closest(".search_select_wrap").find(".search_select").text(selectedText); 
    $(".search_option_wrap").slideUp(); 
});


// 🚨 검색 버튼 클릭 시 폼 전송
$(document).on("click", ".search_btn", function() {
    var searchWord = searchInput.val();
    
    // 검색어 hidden 필드에 설정
    $("#searchWord").val(searchWord);
    
    // 페이지를 1로 초기화 
    $("#page").val(1);
    
    // 폼 전송
    searchForm.submit();
});


// 전체 체크박스 클릭 시 하위 체크박스 모두 체크/해제
$(document).on("change", ".td_check_all input[type='checkbox']", function() {
    var isChecked = $(this).is(":checked");
    $("#reviewTableBody .td_check input[type='checkbox']").prop("checked", isChecked);
});

// 개별 체크박스 상태 변경 시 전체 체크박스 상태 반영
$(document).on("change", "#reviewTableBody .td_check input[type='checkbox']", function() {
    var total = $("#reviewTableBody .td_check input[type='checkbox']").length;
    var checked = $("#reviewTableBody .td_check input[type='checkbox']:checked").length;
    
    $(".td_check_all input[type='checkbox']").prop("checked", total === checked);
});

// 삭제하기 버튼 클릭 이벤트 
$(".del_btn").click(function() {
    var checkedReviews = [];
    $(".reviewChk:checked").each(function() {
        checkedReviews.push($(this).val());
    });

    if (checkedReviews.length === 0) {
        alert("삭제할 리뷰를 선택해주세요.");
        return;
    }

    if (confirm(checkedReviews.length + "개의 리뷰를 삭제하시겠습니까?")) {
        alert("삭제 요청을 보냈습니다. (실제 삭제 로직은 백엔드 구현 필요)");
    }
});

</script>

</html>