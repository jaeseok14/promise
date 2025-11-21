<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt"%>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

<!DOCTYPE html>
<html>

	 <!-- head태그 -->
	<%@include file="/WEB-INF/views/adminModule/head.jsp" %>
<body>

    <span class="wrap">
       		<!-- menu(header) -->
        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>


        <!-- section -->
   		<div class="section_wrap">
            <div class="section_title_wrap">
                <div class="section_title">건강기능식품 관리</div>
                <div class="section_btn_wrap">
<!--                     <button type="button" class="export_btn" > -->
<!--                         <div class="export_img"> -->
<%--                             <img src="${pageContext.request.contextPath}/resources/admin/img/icon/download.svg" alt="Excel 다운로드"> --%>
<!--                         </div> -->
<!--                         <div class="export_name">Excel 다운로드</div> -->
<!--                     </button> -->
                    <button type="button" class="add_btn" id="addFood">약품 추가</button>
                </div>
            </div>
           <form id="searchForm" method="get" action="/admin/foodList"> 
             <sec:csrfInput/>
			    <input type="hidden" name="page" id="page" value="1" />
			    <input type="hidden" name="searchType" id="searchType" value="all" />
			    <input type="hidden" name="searchWord" id="searchWord" />
			    <input type="hidden" name="category" id="category" value="${selectedCategory}" />
			</form>

            <!-- filter -->
            <span class="section_filter_wrap">
                <span class="section_filter_top">
                    <span class="main_tab_wrap">	
                    	<c:set value="0" var="htfsTotalCount"/>
                    	<!-- 건강기능식품 분류당 제품 총 수 -->
                    	<c:forEach items="${sclasList }" var="sclas">
                    		<c:set value="${htfsTotalCount + sclas.htfsCnt }" var="htfsTotalCount"/>	
                    	</c:forEach>
                    	<!-- 건강기능식품 분류 목록 -->
                        <span class="main_tab <c:if test="${selectedSclasNo eq 0 }">main_tab_on</c:if>" data-sclas-no="0">
                            <span class="tab_name">전체</span>
                            <span class="tab_num"><span>${htfsTotalCount }</span></span>
                        </span>
                    	<c:forEach items="${sclasList }" var="sclas">
	                        <span class="main_tab <c:if test="${selectedSclasNo eq sclas.sclasNo }">main_tab_on</c:if>" data-sclas-no="${sclas.sclasNo }">
	                            <span class="tab_name">${sclas.sclasNm }</span>
	                            <span class="tab_num"><span>${sclas.htfsCnt }</span></span>
	                        </span>
                    	</c:forEach>
                    </span>
                    <span class="section_search_wrap">
                        <span class="search_select_wrap" style="width: 60px;">
                            <span class="search_select">전체</span>
                            <span class="search_option_wrap">
                                <span class="search_option" data-type="all">전체</span>
                               <span class="search_option ${searchType eq 'name' ? 'selected' : ''}" data-type="name">제품명</span>
							   <span class="search_option ${searchType eq 'maker' ? 'selected' : ''}" data-type="maker">제조사</span>
                            </span>
                        </span>
                        <span class="search_input" style="width: 170px;"><input type="text" placeholder="검색어를 입력해주세요"></span>
                        <button type="button" class="search_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색"></button>
                    </span>
                </span>
            </span>
            <span class="section_table_wrap">

                <!-- content -->
              
                <table class="section_table" cellspacing="0" cellpadding="0">
               
                    <thead>
                        <tr>
                            <td class="td_check td_check_all"><input type="checkbox"></td>
                         
                            <td class="td_id">제품번호</td>   
                            <td class="td_brand">제조사</td> 
                            <td class="td_name">제품명</td>  
                            <td class="td_price">판매가</td>
                            <td class="td_stock">재고</td>
                            <td class="td_saleCheck">판매여부</td>
                            <td class="td_date">등록일</td>
                            <td class="td_view">상세보기</td>
                        </tr>
                    </thead>
                    
					<tbody id="foodTableBody">
						<c:set value="${paginationInfoVO.dataList}" var="foodList"/>
						<c:forEach var="food" items="${foodList }">
				        	<tr>
					            <td class="td_check"><input type="checkbox" value="${food.prductNo}"></td>
					            <td class="td_id">${food.prductNo}</td>
					            <td class="td_brand">${food.prductMakr}</td>
					            <td class="td_name">${food.prductNm}</td>
					            <td class="td_price">${food.prductSlePc}</td>
					            <td class="td_stock">${food.htfsInvntryQy}</td>
						          <td class="td_saleCheck">${food.prductSttus}</td>
					            <td class="td_date">
					            
					                <fmt:formatDate value="${food.prductRegistDt}" pattern="yyyy-MM-dd"/>
					            </td>
					            <td>
				             		<a href="${pageContext.request.contextPath}/admin/food/detail/${food.prductNo}">
				        				<img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색" style="width:16px; height:16px; cursor:pointer;" >
									</a>
				            	</td>
				        	</tr>
				    	</c:forEach>
					</tbody>
				</table>
            </span>
             <a href="/admin/detail.do?prductNo=${food.prductNo }">
			${food.prductNm }
			</a>
            <!-- pagingnation -->
            <span class="section_page_wrap">
                <span class="section_page_inner" id="pagingArea">
<!--                     <span class="section_page page_off page_prev">이전</span> -->
<!--                     <span class="section_page page_on">1</span> -->
<!--                     <span class="section_page">2</span> -->
<!--                     <span class="section_page">3</span> -->
<!--                     <span class="section_page">4</span> -->
<!--                     <span class="section_page">5</span> -->
<!--                     <span class="section_page page_next">다음</span> -->
                    ${paginationInfoVO.pagingHTML}
                </span>
            </span>
        </span>


</body>
<script type="text/javascript">
$(function(){
	// 분류 카테고리 영역
	let mainTab = $(".main_tab");		// 분류 카테고리 Element 
	let addFood = $("#addFood");	// 약품 추가 버튼

	//최초 로딩시 전체 데이터 조회
	let pagingArea = $("#pagingArea");
	let searchForm = $("#searchForm");

	// 분류 카테고리 목록 중 하나를 클릭했을 때
	mainTab.on("click", function(){
		let sclasNo = $(this).data("sclasNo");
		location.href = "/admin/foodList?sclasNo=" + sclasNo;
	});
	
	addFood.on("click", function(){
		location.href = "/admin/foodForm";
	});
	

    
    pagingArea.on("click", "span", function(event){
		event.preventDefault();
		let pageNo = $(this).data("page");
		if(pageNo){
			$("#page").val(pageNo);
			//검색 조건 유지
			$("#searchType").val("${searchType}");
			$("#searchWord").val("${searchWord}");	
		}
		searchForm.submit();
	});
 // 옵션 목록 열기/닫기
    $(".search_select").click(function() {
        $(".search_option_wrap").slideToggle();
    });

    // 옵션 클릭 시 텍스트 반영 + 목록 닫기
    $(".search_option").click(function() {
        var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
        $(".search_select").text(selectedText); // 선택된 텍스트로 변경
        $(".search_option_wrap").slideUp(); // 옵션 목록 닫기
    });

    // 전체 체크박스 클릭 시 하위 체크박스 모두 체크/해제
    $(document).on("change", ".td_check_all input[type='checkbox']", function() {
        var isChecked = $(this).is(":checked");
        $(".td_check input[type='checkbox']").prop("checked", isChecked);
    });

    // 개별 체크박스 상태 변경 시 전체 체크박스 상태 반영
    $(document).on("change", ".td_check input[type='checkbox']", function() {
        var total = $(".td_check input[type='checkbox']").length;
        var checked = $(".td_check input[type='checkbox']:checked").length;
        $(".td_check_all input[type='checkbox']").prop("checked", total === checked);
    });
    
});

//상세 페이지 이동
function viewDetail(htfsSttemntNo){
    location.href = "/admin/food/detail/" + htfsSttemntNo;
}	
//검색
$(document).ready(function () {
    $(".search_btn").click(function () {
        const searchType = $(".search_select").text().trim(); // 드롭다운에서 보이는 텍스트
        const searchWord = $(".search_input input").val().trim();

        // 텍스트를 실제 select value로 변환
        let searchTypeValue = "all";
        if (searchType === "제품명") searchTypeValue = "name";
        else if (searchType === "제조사") searchTypeValue = "maker";

        // 폼에 값 세팅
        $("#searchType").val(searchTypeValue);
        $("#searchWord").val(searchWord);
        $("#page").val(1); 
        // form submit
        $("#searchForm").submit();
    });

  });
           
          

    
</script>



</html>