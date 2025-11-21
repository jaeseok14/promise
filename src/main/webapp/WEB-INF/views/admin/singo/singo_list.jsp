<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

	 <!-- head태그 -->
	<%@include file="/WEB-INF/views/adminModule/head.jsp" %>

<body>

    <span class="wrap">
                                 		<!-- menu(header) -->
        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>
        <!-- section -->
        <span class="section_wrap">
            <span class="section_title_wrap">
                <span class="section_title">신고관리</span>
                <span class="section_btn_wrap">
                    <button type="button" class="del_btn">삭제하기</button>
                </span>
            </span>
             <sec:csrfInput/>
               <form id="searchForm" method="get" action="/admin/singoList"> 
			    <input type="hidden" name="page" id="page" value="1" />
			    <input type="hidden" name="searchType" id="searchType" value="all" />
			    <input type="hidden" name="searchWord" id="searchWord" />
			    <input type="hidden" name="category" id="category" value="${selectedCategory}" />
			</form>
            

            <!-- filter -->
            <span class="section_filter_wrap">
                <span class="section_filter_top">
                    <span class="main_tab_wrap">
					<c:set var="singoTotalCount" value="0"/>
					<!-- 신고 분류당(리뷰, 약국) 신고개수 총 수 합산 -->
					<c:forEach items="${singoList}" var="singo">
					    <c:set var="singoTotalCount" value="${singoTotalCount + singo.singoCnt}"/>
					</c:forEach>
					
					<!-- 전체 탭 -->
					<span class="main_tab ${selectedsttemtTy eq '0' ? 'main_tab_on' : ''}" data-sttemnt-ty="0">
					    <span class="tab_name">전체</span>
					    <span class="tab_num"><span>${singoTotalCount}</span></span>
					</span>
					
					<!-- 신고 분류 목록 탭 -->
					<c:forEach items="${singoList}" var="singo">
					    <span class="main_tab ${selectedsttemtTy eq singo.sttemntTy ? 'main_tab_on' : ''}" 
					          data-sttemnt-ty="${singo.sttemntTy}">
					        <span class="tab_name">${singo.sttemntTy}</span>
					        <span class="tab_num"><span>${singo.singoCnt}</span></span>
					    </span>
					</c:forEach>

                    </span>
                    <span class="section_search_wrap">
                        <span class="search_select_wrap" style="width: 60px;">
                            <span class="search_select">전체</span>
                            <span class="search_option_wrap">
                                <span class="search_option" data-type="all">전체</span>
                                <span class="search_option ${searchType eq 'name' ? 'selected' :'' }" data-type="person">신고자</span>
                                <span class="search_option ${searchType eq 'name' ? 'selected' : ''}" data-type="name">신고대상</span>
                                <span class="search_option${searchType eq 'name' ? 'selected' : ''}" data-type="name">신고내용</span>
                            </span>
                        </span>
                        <span class="search_input"><input type="text" placeholder="검색어를 입력해주세요"></span>
                        <button type="button" class="search_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색"></button>
                    </span>
                </span>
             </span>
			<span class="section_filter_bottom">
				<c:choose>
					<c:when test="${selectedsttemtTy eq '약국'}">
						<span class="sub_tab_wrap sub_tab_wrap2">
							<span class="sub_tab">전체</span>
							<c:forEach items="${reasons}" var="reason">
								<span class="sub_tab">${reason}</span>
							</c:forEach>
						</span>
					</c:when>
					<c:when test="${selectedsttemtTy eq '리뷰'}">
						<span class="sub_tab_wrap sub_tab_wrap3">
							<span class="sub_tab">전체</span>
							<c:forEach items="${reasons}" var="reason">
								<span class="sub_tab">${reason}</span>
							</c:forEach>
						</span>
					</c:when>
					<c:otherwise>
						<span class="sub_tab_wrap" style="display:none;"></span>
					</c:otherwise>
				</c:choose>
			</span>
            <span class="section_table_wrap">
                <!-- content -->
                <table class="section_table" cellspacing="0" cellpadding="0">
                    <thead>
                        <tr>
                            <td class="td_check td_check_all"><input type="checkbox"></td>
                            <td class="td_num">No.</td>
                            <td class="td_type">분류</td>
                            <td class="td_id">신고자</td>
                            <td class="td_id">신고대상</td>
                            <td class="td_type">타입</td>
                            <td class="td_name">신고내용</td>
                            <td class="td_date">신고일</td>
                            <td class="td_view">확인여부</td>
                        </tr>
                    </thead>
                    
                    
                    <tbody id="singoTableBody">
                    	<c:set value="${paginationInfoVO.dataList }" var="singoList"/>
                    	<c:forEach var="singo" items="${singoList }">
                        <tr>
                            <td class="td_check td_check_all"><input type="checkbox" value="${singo.userNo}"></td>
                            <td class="td_num">${singo.sttemntBbsNo }</td>
                            <td class="td_type">${singo.sttemntTy }</td>
                            <td class="td_id">${singo.userNo }</td>
                            <td class="td_id">${singo.sttemntTrgetNo }</td>
                            <td class="td_type">${singo.sttemntResn }</td>
                            <td class="td_name td_whitespace">${singo.sttemntCn }</td>
                            <td class="td_date">${singo.sttemntDe }</td>
                            <td class="td_view"><input type="checkbox"></td>
                        </tr>
                       </c:forEach>
                    </tbody>
                </table>
            </span>
            <style>
            </style>

            <!-- pagingnation -->
            <span class="section_page_wrap">
                <span class="section_page_inner" id="pagingArea">
                    ${paginationInfoVO.pagingHTML }
                </span>
            </span>
         </span>
    </span>

</body>
<script type="text/javascript">
$(function(){
	// 분류 카테고리 영역
	let mainTab = $(".main_tab");		// 분류 카테고리 Element 
	let delbtn = $("#del_btn");			// 삭제 버튼
	
	//로딩시 전체 데이터 조회
	let pagingArea = $("#pagingArea");
	let searchForm = $("#searchForm");
	
	// 페이지 로드 시, 현재 선택된 탭에 따라 하위 탭을 보여주는 함수
	function initializeSubTabs() {
		// 현재 활성화된 메인 탭의 'data-sttemnt-ty' 값을 가져옴
		const selectedType = $(".main_tab.main_tab_on").data("sttemntTy");
		
		// 모든 하위 탭을 숨김
		$(".sub_tab_wrap").hide();
		
		// 'selectedType' 값에 따라 해당하는 하위 탭을 표시
		if (selectedType === '약국') {
			$(".sub_tab_wrap2").show();
		} else if (selectedType === '리뷰') {
			$(".sub_tab_wrap3").show();
		}
	}
	
	// 페이지 로드 시 함수 호출
	initializeSubTabs();
	
	// 분류 카테고리 목록 중 하나를 클릭했을 때
	mainTab.on("click", function(){
		let sttemntTy = $(this).data("sttemntTy"); 
		location.href = "/admin/singoList?sttemntTy=" + sttemntTy;
	});

	delbtn.on("click", function(){
	location.href ="/admin/singoList"
	});
	
    pagingArea.on("click", "span", function(event){
		event.preventDefault();
		let pageNo = $(this).data("page");
		if(pageNo){
			$("#page").val(pageNo);
		}
		//검색 조건 유지
		$("#searchType").val("${searchType}");
		$("#searchWord").val("${searchWord}");
		
		
		searchForm.submit();
	});
    
   /*  $(".main_tab1").click(function() {
        $(".main_tab").removeClass("main_tab_on");
        $(this).addClass("main_tab_on");
        $(".sub_tab_wrap").hide();
        $(".board_popup").hide();
    });
    $(".main_tab2").click(function() {
        $(".sub_tab_wrap").hide();
        $(".main_tab").removeClass("main_tab_on");
        $(this).addClass("main_tab_on");
        $(".sub_tab_wrap").hide();
        $(".sub_tab_wrap2").show();
        $(".sub_tab").removeClass("sub_tab_on");
        $(".sub_tab_wrap2").children(".sub_tab").eq(0).addClass("sub_tab_on");
        $(".board_popup").hide();
    });
    $(".main_tab3").click(function() {
        $(".sub_tab_wrap").hide();
        $(".main_tab").removeClass("main_tab_on");
        $(this).addClass("main_tab_on");
        $(".sub_tab_wrap").hide();
        $(".sub_tab_wrap3").show();
        $(".sub_tab").removeClass("sub_tab_on");
        $(".sub_tab_wrap3").children(".sub_tab").eq(0).addClass("sub_tab_on");
        $(".board_popup").hide();
    });
 */

  //서브 탭 클릭 이벤트
  $(".sub_tab").click(function() {
  // 1. 모든 하위 탭의 활성 클래스 제거
  $(".sub_tab").removeClass("sub_tab_on");
  // 2. 클릭한 탭에 활성 클래스 추가
  $(this).addClass("sub_tab_on");
  
  // 3. 클릭한 하위 탭의 텍스트(신고 사유)를 가져옵니다.
  const selectedReason = $(this).text();
  
  // 4. 현재 활성화된 메인 탭의 분류(약국 또는 리뷰)를 가져옵니다.
  const currentMainTabType = $(".main_tab.main_tab_on").data("sttemntTy");
  
  // 5. 가져온 값들을 조합하여 새로운 URL을 만듭니다.
  // URLSearchParams는 URL 파라미터를 쉽게 다룰 수 있는 객체입니다.
  const urlParams = new URLSearchParams(window.location.search);
  
  // 현재 URL의 sttemntTy 파라미터를 유지합니다.
  urlParams.set('sttemntTy', currentMainTabType);
  
  // sttemntResn 파라미터에 클릭한 사유를 추가합니다.
  urlParams.set('sttemntResn', selectedReason);
  
  // 새로운 URL로 페이지를 이동시킵니다.
  window.location.href = "/admin/singoList?" + urlParams.toString();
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

</script>

</html>