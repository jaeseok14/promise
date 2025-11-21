<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ taglib uri="jakarta.tags.functions" prefix="fn"%>
<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>
<!DOCTYPE html>
<!-- 아직 페이징 안함 페이징은 우현이꺼 보고 따라하기  -->
<html>

<!-- head태그 -->
<%@include file="/WEB-INF/views/adminModule/head.jsp"%>

<body>


	<span class="wrap"> <!-- menu(header) --> <%@include file="/WEB-INF/views/adminModule/header.jsp"%> 
		
		
		
		<!-- section -->
		<span class="section_wrap"> <span class="section_title_wrap">
				<span class="section_title">일반회원 관리</span> <span
				class="section_btn_wrap">
					<button type="button" class="del_btn">삭제</button>
					<button type="button" class="add_btn">저장</button>
			</span>
		</span> <span class="section_info_wrap"> <span class="drug_info_wrap">
					<span class="drug_info_top"> <span class="drug_info_code">사용자코드
							: ${member.userNo }</span>
				</span> <span class="input_container_wrap storage_info_wrap"> <span
						class="input_title">회원 정보<span class="storage_date">가입일
								: ${member.userSbscrDe }</span></span> <span class="input_container"> <span
							class="input_con input_con_full"> <span
								class="input_con_name">상태</span> <span class="input_con_sub">
									<span class="input_con_select_wrap input_con_select_wrap1">
										<c:if test="${member.userSttus eq '사용'}">
											<span class="input_con_select">사용 <img
												src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg"
												alt="선택하기"></span>
										</c:if> <c:if test="${member.userSttus eq '중지'}">
											<span class="input_con_select">중지 <img
												src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg"
												alt="선택하기"></span>
										</c:if> <c:if test="${member.userSttus eq '탈퇴'}">
											<span class="input_con_select">탈퇴 <img
												src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg"
												alt="선택하기"></span>
										</c:if> <span class="input_con_option_wrap"> <span
											class="input_con_option">사용</span> <span
											class="input_con_option">중지</span> <span
											class="input_con_option">탈퇴</span>
									</span>
								</span>
							</span>
						</span> <span class="input_con input_con_full"> <span
								class="input_con_name">아이디</span> <span class="input_con_sub"><input
									type="text" placeholder="아이디" value="${member.userLoginId }"></span>
						</span> <span class="input_con input_con_full"> <span
								class="input_con_name">이름</span> <span class="input_con_sub"><input
									type="text" placeholder="이름" value="${member.userNm }"></span>
						</span> <span class="input_con input_con_full"> <span
								class="input_con_name">연락처</span> <span class="input_con_sub"><input
									type="text" placeholder="연락처" value="${member.userMbTelNum }"></span>
						</span> <span class="input_con input_con_full"> <span
								class="input_con_name">이메일</span> <span class="input_con_sub"><input
									type="text" placeholder="이메일" value="${member.userEmail }"></span>
						</span> 
						<!-- 주소(검색) -->
						<span class="input_con input_con_full">
						  <span class="input_con_name">주소</span>
						  <span class="input_con_sub" style="position:relative; display:flex; gap:8px; align-items:center;">
						    <input id="addr" type="text" placeholder="도로명/지번 주소" value="${member.userBassAdres}">
						    <button type="button" id="addrSearchBtn" class="btn_small">검색</button>
						    <span id="jusoPanel" class="juso-panel" style="display:none;"></span>
						  </span>
						</span>
						
						<!-- 상세주소 -->
						<span class="input_con input_con_full">
						  <span class="input_con_name">상세주소</span>
						  <span class="input_con_sub">
						    <input id="addrDetail" type="text" placeholder="상세주소 (동/호/층 등)" value="${member.userDetailAdres}">
						  </span>
						</span>
						
						<span class="input_con input_con_full" style="margin-bottom: 0;">
								<span class="input_con_name">SMS 사용여부</span> <span
								class="input_con_sub"> <span
									class="input_con_select_wrap input_con_select_wrap_sms">
										<span class="input_con_select">사용 <img
											src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg"
											alt="선택하기"></span> <span class="input_con_option_wrap">
											<span class="input_con_option">사용</span> <span
											class="input_con_option">중지</span>
									</span>
								</span>
							</span>
						</span>
					</span> <!-- <span class="input_text_container">
                            <span class="input_text_con input_con_full" style="margin-bottom: 0;">
                                <span class="input_con_name">메모</span>
                                <span class="input_text_sub">
                                    <textarea placeholder="내용을 입력해주세요"></textarea>
                                </span>
                            </span>
                        </span>   -->
				</span> <span class="storage_item_wrap" id="orderSection"
					data-user-no="${member.userNo}"> <span class="input_title"
						style="margin-bottom: 0;">주문 목록 
					
					</span> <!-- filter --> <span class="section_filter_wrap"> <span
							class="section_filter_top"> <span class="main_tab_wrap">
									<span class="main_tab main_tab_on main_tab_all"> <span
										class="tab_name">전체</span> <span class="tab_num"><span
											id="allCount"></span></span>
								</span> <span class="main_tab main_tab1"> <span class="tab_name">주문</span>
										<span class="tab_num"><span id="orderCheck"></span></span>
								</span> <span class="main_tab main_tab2"> <span class="tab_name">취소</span>
										<span class="tab_num"><span id="orderCancle"></span></span>
								</span> <span class="main_tab main_tab3"> <span class="tab_name">환불</span>
										<span class="tab_num"><span id="orderBack"></span></span>
								</span> <span class="main_tab main_tab4"> <span class="tab_name">배송중</span>
										<span class="tab_num"><span id="orderGoing"></span></span>
								</span> <span class="main_tab main_tab5"> <span class="tab_name">배송완료</span>
										<span class="tab_num"><span id="orderComplete"></span></span>
								</span>
							</span>
						</span>
					</span> <span class="section_table_wrap">
							<table class="section_table" cellspacing="0" cellpadding="0">
								<thead>
									<tr>
										<td class="td_check td_check_all"><input type="checkbox"></td>
										<td class="td_id">주문번호</td>
										<td class="td_orderer">주문자명</td>
										<td class="td_name">주문제품</td>
										<td class="td_num">주문수량</td>
										<td class="td_type">결제방식</td>
										<td class="td_price">주문금액</td>
										<td class="td_profit">영업이익(판매가-단가)</td>
										<td class="td_date">주문일자</td>
										<td class="td_state">상태</td>
										<td class="td_view">상세보기</td>
									</tr>
								</thead>
								<tbody></tbody>
							</table>
					</span> <!-- pagingnation --> <span class="section_page_wrap"> <span
							class="section_page_inner"></span>
					</span>
				</span>


			</span>
		</span>
	</span>
	</span>
	</span>
</body>

<style>
  .btn_small{height:32px; width:65px;padding:0 10px;border:1px solid #ddd;border-radius:6px;background:#fff;cursor:pointer}
  .btn_small:hover{background:#f5f6f7}
  .juso-panel{
    position:absolute; left:0; right:0; top:38px; z-index:9999;
    max-height:260px; overflow:auto; background:#fff; border:1px solid #ddd; border-radius:6px;
    box-shadow:0 6px 16px rgba(0,0,0,.08); padding:6px;
  }
  .juso-item{display:block; padding:8px 10px; border-radius:6px; cursor:pointer}
  .juso-item:hover{background:#f5f6f7}
  .juso-main{display:block; font-weight:700}
  .juso-sub{display:block; color:#666; font-size:12px; margin-top:2px}
</style>

<script>
  // ===== 공통 =====
	  
  const cPath = '${pageContext.request.contextPath}';
  const $orderSection = $('#orderSection');
  const USER_NO = $orderSection.data('user-no');

  const $paging = $(".section_page_inner");
  const $listBody = $(".section_table").find("tbody");

  const $allCount      = $("#allCount");
  const $orderCheck    = $("#orderCheck");
  const $orderCancle   = $("#orderCancle");
  const $orderBack     = $("#orderBack");
  const $orderGoing    = $("#orderGoing");
  const $orderComplete = $("#orderComplete");

  
  // 날짜 포맷 안전 처리 
  function fmtDate(userOrderDt) {
  const val = (typeof userOrderDt === 'string') ? userOrderDt.replace(' ', 'T') : userOrderDt;
  const d = new Date(val);
  if (isNaN(d.getTime())) {
    // 파싱 실패 시 문자열에서 날짜 부분만 안전 추출
    return String(userOrderDt).split('T')[0].replace(/-/g, '.');
  }
  const y   = d.getFullYear();
  const m   = String(d.getMonth() + 1).padStart(2, '0');
  const day = String(d.getDate()).padStart(2, '0');
  return y + '.' + m + '.' + day; // ← 문자열 연결
   }

  // 상태 → CSS 클래스 맵핑
  function stateClass(st) {
    switch (st) {
      case '주문완료': return 'order_state1';
      case '주문취소': return 'order_state2';
      case '환불':     return 'order_state3';
      case '배송중':   return 'order_state4';
      case '배송완료': return 'order_state5';
      default:         return '';
    }
  }

  // 테이블 렌더
  function renderRows(list) {
  $listBody.empty();
  if (!list || list.length === 0) {
    $listBody.append('<tr><td colspan="11" class="no-data">검색 결과가 없습니다.</td></tr>');
    return;
  }

  let html = '';
  
  for (const row of list) {

    const formatted = fmtDate(row.userOrderDt);
    const cls = stateClass(row.userOrderSttus || '');

    html += '<tr>'
          +   '<td class="td_check"><input type="checkbox"></td>'
          +   '<td class="td_id">' + (row.userOrderNo ?? '') + '</td>'
          +   '<td class="td_orderer">' + (row.userNm ?? '') + '</td>'
          +   '<td class="td_name">' + (row.prductNm ?? '') + '</td>'
          +   '<td class="td_num">' + (row.userOrderQy ?? '') + '</td>'
          +   '<td class="td_type">' + (row.userSetleMthd ?? '') + '</td>'
          +   '<td class="td_price">' + (row.orderAmount ?? '') + '</td>'
          +   '<td class="td_profit">' + (row.profit ?? '') + '</td>'
          +   '<td class="td_date">' + formatted + '</td>'
          +   '<td class="td_state"><span class="' + cls + '">' + (row.userOrderSttus ?? '') + '</span></td>'
          +   '<td class="td_view">'
          +     '<a href="' + cPath + '/admin/orderDetail?userOrderNo=' + encodeURIComponent(row.userOrderNo ?? '') + '" class="btn-view">'
          +       '<img src="' + cPath + '/resources/admin/img/icon/search.svg" alt="상세보기">'
          +     '</a>'
          +   '</td>'
          + '</tr>';
  }
  $listBody.append(html);
}


  // 카운트 렌더
  function renderCounts(res) {
    $allCount.text(res.totalRecord ?? 0);
    $orderCheck.text(res.orderCheck ?? 0);
    $orderCancle.text(res.orderCancle ?? 0);
    $orderBack.text(res.orderBack ?? 0);
    $orderGoing.text(res.orderGoing ?? 0);
    $orderComplete.text(res.orderComplete ?? 0);
  }

  // 페이징 렌더 (서버에서 HTML로 내려줄 때)
  function renderPaging(html) {
    $paging.html(html || '');
    normalizePagingLinks();
    const total = parseInt($("#allCount").text() || "0", 10);
    const size  = 10; // 페이지당 레코드 수
    const maxPage = Math.ceil(total / size);

    $paging.find("a[data-page]").each(function(){
      const pg = parseInt($(this).data("page"), 10);
      if(pg > maxPage) $(this).remove();  // 없는 페이지 버튼 제거
    });
    
  }

  // 서버 pagingHTML 표준화: href의 ?page / ?p / ?pageNo / ?currentPage 값을 data-page로 주입
  function normalizePagingLinks(){
    $('.section_page_inner a:not([data-page])').each(function(){
      try{
        const href = this.getAttribute('href') || '';
        const url  = new URL(href, location.origin);
        const pg   = url.searchParams.get('page')
                 || url.searchParams.get('p')
                 || url.searchParams.get('pageNo')
                 || url.searchParams.get('currentPage');
        if(pg) $(this).attr('data-page', parseInt(pg,10));
      }catch(_){}
    });
    // 버튼/스팬 등 커스텀 마크업도 지원
    $('.section_page_inner [data-page]').each(function(){
      const n = parseInt($(this).attr('data-page'), 10);
      if(!Number.isFinite(n)) $(this).removeAttr('data-page');
    });
  }

  // [FIX] 탭 라벨 그대로 사용(서버 필터와 1:1) — ‘전체’만 빈값
  function currentStatusFromTab(){
    const name = $('.main_tab_on .tab_name').text().trim(); // 전체/주문/취소/환불/배송중/배송완료
    return (name === '전체') ? '' : name;
  }

  function loadOrders(params = {}) {
	  $.ajax({
	    url: `${cPath}/admin/orderListData`,
	    method: 'get',
	    data: {
	      // 회원번호로 고정
	      searchType: '회원번호',
	      searchWord: '${member.userNo}',

	      // 탭 상태와 페이지는 그대로
	      userOrderSttus: params.sttus || '',
	      page: params.page || 1,

          // [FIX] 서버가 다른 키를 기대할 가능성까지 동시 대응
          currentPage: params.page || 1,
          pageNo: params.page || 1
	      
	    },
	    dataType: 'json',
	    success: function (result) {
	      renderRows(result.dataList);
	      renderCounts(result);
	      renderPaging(result.pagingHTML);
	    },
	    error: function (xhr) {
	      console.error(xhr.responseText || xhr.statusText);
	      $listBody.html('<tr><td colspan="11" class="no-data">오류가 발생했습니다.</td></tr>');
	      $paging.empty();
	    }
	  });
	}

  // ===== 이벤트 바인딩 =====
  // 탭
  $('.main_tab').on('click', function () {
    $('.main_tab').removeClass('main_tab_on');
    $(this).addClass('main_tab_on');
    const sttus = currentStatusFromTab(); // [FIX] 라벨 그대로
    loadOrders({ sttus, page: 1 }); // [FIX] 탭 전환 시 1페이지로 초기화
  });

  
  // 옵션 목록 열기/닫기
  $(".input_con_select_wrap1 .input_con_select").click(function() {
      $(this).siblings(".input_con_option_wrap").slideToggle();
  });

  // 옵션 클릭 시 텍스트 반영 + 목록 닫기
  $(".input_con_select_wrap1 .input_con_option").click(function() {
      var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
      $(".input_con_select_wrap1 .input_con_select").text(selectedText); // 선택된 텍스트로 변경
      $(".input_con_select_wrap1 .input_con_option_wrap").slideUp(); // 옵션 목록 닫기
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


  
  // 옵션 목록 열기/닫기
  $(".input_con_select_wrap_sms .input_con_select").click(function() {
      $(this).siblings(".input_con_option_wrap").slideToggle();
  });
  // 옵션 클릭 시 텍스트 반영 + 목록 닫기
  $(".input_con_select_wrap_sms .input_con_option").click(function() {
      var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
      $(".input_con_select_wrap_sms .input_con_select").text(selectedText); // 선택된 텍스트로 변경
      $(".input_con_select_wrap_sms .input_con_option_wrap").slideUp(); // 옵션 목록 닫기
  });
  // 체크박스 전체 선택
  $(document).on('change', '.td_check_all input[type="checkbox"]', function () {
    const on = $(this).is(':checked');
    $('.td_check input[type="checkbox"]').prop('checked', on);
  });
  $(document).on('change', '.td_check input[type="checkbox"]', function () {
    const total = $('.td_check input[type="checkbox"]').length;
    const checked = $('.td_check input[type="checkbox"]:checked').length;
    $('.td_check_all input[type="checkbox"]').prop('checked', total === checked);
  });

  // 최초 로드
  $(function () {
    loadOrders();
  });
  
  
  
  $(function () {
    $('.add_btn').on('click', async function () {
      const payload = {
        // 화면 입력값 수집
        userSttus: $('.input_con_select_wrap1 .input_con_select').text().trim(),
        userLoginId: $('input[placeholder="아이디"]').val().trim(),
        userNm: $('input[placeholder="이름"]').val().trim(),
        userMbTelNum: $('input[placeholder="연락처"]').val().trim(),
        userEmail: $('input[placeholder="이메일"]').val().trim(),
        userBassAdres   : $('#addr').val().trim(),       
        userDetailAdres : $('#addrDetail').val().trim(),  
        smsYn: ($('.input_con_select_wrap_sms .input_con_select').text().trim() === '사용') ? 'Y' : 'N'
      };

      try {
        const token  = $('meta[name="_csrf"]').attr('content');
        const header = $('meta[name="_csrf_header"]').attr('content');

        
        const res = await fetch(`${cPath}/admin/user/${USER_NO}`, {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json;charset=UTF-8',
            [header]: token
          },
          body: JSON.stringify(payload)
        });

        const data = await res.json().catch(() => ({}));
        if (res.ok && data.result === 'OK') {
          alert('저장되었습니다.');
          location.reload();
        } else {
          alert('저장 실패: ' + (data.message || res.status));
        }
      } catch (e) {
        console.error(e);
        alert('저장 중 오류가 발생했습니다.');
      }
    });
  });
  
  
//===== 주소 검색
  (function(){
    const JUSO_API = "https://www.juso.go.kr/addrlink/addrLinkApiJsonp.do";
    const SEARCH_API_KEY = "devU01TX0FVVEgyMDI1MDgxMzIyMjEwNTExNjA2OTM="; // 개발 키

    const $addr   = $("#addr");
    const $detail = $("#addrDetail");
    const $btn    = $("#addrSearchBtn");
    const $panel  = $("#jusoPanel");

    // 입력 디바운스 검색
    let timer = null;
    $addr.on("input", function(){
      clearTimeout(timer);
      const q = this.value.trim();
      if(!q){ $panel.hide().empty(); return; }
      timer = setTimeout(function(){ searchJuso(q, 1); }, 250);
    });

    // 버튼 검색
    $btn.on("click", function(){
      const q = $addr.val().trim();
      if(q) searchJuso(q, 1);
    });

    // 외부 클릭 시 패널 닫기
    $(document).on("click", function(e){
      if($(e.target).closest("#jusoPanel,#addr,#addrSearchBtn").length === 0){
        $panel.hide();
      }
    });

    function searchJuso(keyword, page){
      $.ajax({
        url: JUSO_API,
        type: "GET",
        dataType: "jsonp",
        data: {
          confmKey     : SEARCH_API_KEY,
          currentPage  : page || 1,
          countPerPage : 10,
          keyword      : keyword,
          resultType   : "json",
          addInfoYn    : "Y"
        },
        success: function(res){
          try{
            const list = (res && res.results && res.results.juso) || [];
            renderList(list);
          }catch(e){ renderError("파싱 오류"); }
        },
        error: function(){ renderError("네트워크 오류"); }
      });
    }

    function renderList(list){
      $panel.empty();
      if(!list || !list.length){ $panel.hide(); return; }

      list.forEach(function(it){
        const road  = it.roadAddr || it.roadAddrPart1 || "";
        const jibun = it.jibunAddr || "";
        const zip   = it.zipNo || "";

        const $item = $('<span class="juso-item"></span>');
        $item.append($('<span class="juso-main"></span>').text(road || jibun));
        $item.append($('<span class="juso-sub"></span>').text(
          (jibun && road ? jibun + " · " : "") + (road || jibun) + (zip ? " ("+zip+")" : "")
        ));
        $item.on("click", function(){
          $addr.val(road || jibun);
          $panel.hide().empty();
          setTimeout(()=> $detail.trigger('focus'), 0);
        });

        $panel.append($item);
      });

      $panel.show();
    }

    function renderError(msg){
      $panel.html(
        '<span class="juso-item"><span class="juso-main" style="color:#d00">검색 실패</span>'
        + '<span class="juso-sub">'+ msg +'</span></span>'
      ).show();
    }
  })();

  // [FIX] 페이징 a 뿐 아니라 data-page 가진 어떤 엘리먼트도 지원
  $(document).on('click', '.section_page_inner a, .section_page_inner [data-page]', function(e){
    // a 태그라면 기본 이동 막음
    if (this.tagName === 'A') e.preventDefault();

    // 1) data-page 우선
    let page = $(this).data('page');

    // 2) 없으면 href에서 ?page / ?p / ?pageNo / ?currentPage 추출
    if(!page){
      try{
        const url = new URL(this.href, location.origin);
        page = url.searchParams.get('page')
            || url.searchParams.get('p')
            || url.searchParams.get('pageNo')
            || url.searchParams.get('currentPage')
            || 1;
      }catch(_){}
    }

    page = parseInt(page, 10) || 1;

    const sttus = currentStatusFromTab();
    loadOrders({ page, sttus });
  });
</script>



</html>
