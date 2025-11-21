<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>
<!DOCTYPE html>
<html>
  <%@include file="/WEB-INF/views/adminModule/head.jsp" %>
<body>

<span class="wrap">
  <%@include file="/WEB-INF/views/adminModule/header.jsp" %>

  <!-- section -->
  <span class="section_wrap">
    <span class="section_title_wrap">
      <span class="section_title">회원관리</span>
      <span class="section_btn_wrap">
        <button type="button" class="add_btn">관리자 추가</button>
      </span>
    </span>

    <!-- filter -->
    <span class="section_filter_wrap">
      <span class="section_filter_top">
        <span class="main_tab_wrap">
          <span class="main_tab main_tab1 main_tab_on">
            <span class="tab_name">일반</span>
            <span class="tab_num"><span>${cntUser}</span></span>
          </span>
          <span class="main_tab main_tab2">
            <span class="tab_name">약사</span>
            <span class="tab_num"><span>${cntPharm}</span></span>
          </span>
          <span class="main_tab main_tab3">
            <span class="tab_name">관리자</span>
            <span class="tab_num"><span>${cntStaff}</span></span>
          </span>
        </span>

        <span class="section_search_wrap">
          <span class="search_select_wrap">
            <span class="search_select">전체</span>
            <span class="search_option_wrap">
              <span class="search_option">전체</span>
              <span class="search_option">아이디</span>
              <span class="search_option">이름</span>
            </span>
          </span>
          <span class="search_input"><input type="text" placeholder="검색어를 입력해주세요"></span>
          <button type="button" class="search_btn">
            <img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색">
          </button>
        </span>
      </span>

      <span class="section_filter_bottom">
        <span class="sub_tab_wrap sub_tab_wrap1">
          <span class="sub_tab">전체 ${cntUser}</span>
          <span class="sub_tab">사용 ${cntUserUse}</span>
          <span class="sub_tab">중지 ${cntUserStop}</span>
          <span class="sub_tab">탈퇴 ${cntUserOut}</span>
        </span>
        <span class="sub_tab_wrap sub_tab_wrap2">
          <span class="sub_tab">전체 ${cntPharm}</span>
          <span class="sub_tab">승인 ${cntPharmUse}</span>
          <span class="sub_tab">대기 ${cntPharmStop}</span>
          <span class="sub_tab">거절 ${cntPharmOut}</span>
        </span>
        <span class="sub_tab_wrap sub_tab_wrap3">
          <span class="sub_tab">전체 ${cntStaff}</span>
          <span class="sub_tab">사용 ${cntStaffUse}</span>
          <span class="sub_tab">중지 ${cntStaffStop}</span>
          <span class="sub_tab">탈퇴 ${cntStaffOut}</span>
        </span>
      </span>
    </span>

    <!-- ===== 공통 테이블 헤더 == -->
    <c:set var="commonThead">
      <tr>
        <td class="td_check td_check_all"><input type="checkbox"></td>
        <td class="td_num">No.</td>
        <td class="td_id">사용자코드</td>
        <td class="td_orderer">아이디</td>
        <td class="td_orderer">이름</td>
        <td class="td_wholePrice">연락처</td>
        <td class="td_wholePrice">이메일</td>
        <td class="td_date">가입일</td>
        <td class="td_state">상태</td>
        <td class="td_view">상세보기</td>
      </tr>
    </c:set>
    <c:set var="pharmThead">
      <tr>
        <td class="td_check td_check_all"><input type="checkbox"></td>
        <td class="td_num">No.</td>
        <td class="td_id">거래처코드</td>
        <td class="td_orderer">거래처명</td>
        <td class="td_orderer">아이디</td>
        <td class="td_orderer">대표자명</td>
        <td class="td_wholePrice">연락처</td>
        <td class="td_name">거래처주소</td>
        <td class="td_price">포인트</td>
        <td class="td_price td_notpay">미수금</td>
        <td class="td_date">등록일</td>
        <td class="td_state">운영여부</td>
        <td class="td_state">처리상태</td>
        <td class="td_view">상세보기</td>
      </tr>
    </c:set>
    <c:set var="adminThead">
      <tr>
        <td class="td_check td_check_all"><input type="checkbox"></td>
        <td class="td_num">No.</td>
        <td class="td_id">사용자코드</td>
        <td class="td_orderer">아이디</td>
        <td class="td_orderer">이름</td>
        <td class="td_wholePrice">연락처</td>
        <td class="td_wholePrice">이메일</td>
        <td class="td_date">입사일</td>
        <td class="td_date">퇴사일</td>
        <td class="td_view">상세보기</td>
      </tr>
    </c:set>

    <!-- 1) 일반 -->
    <span class="section_table_wrap member_table member_table1">
      <table class="section_table" cellspacing="0" cellpadding="0">
        <thead>${commonThead}</thead>
        <tbody></tbody>
      </table>
    </span>

    <!-- 2) 약사 -->
    <span class="section_table_wrap member_table member_table2">
      <table class="section_table" cellspacing="0" cellpadding="0">
        <thead>${pharmThead}</thead>
        <tbody></tbody>
      </table>
    </span>

    <!-- 3) 관리자 -->
    <span class="section_table_wrap member_table member_table3">
      <table class="section_table" cellspacing="0" cellpadding="0">
        <thead>${adminThead}</thead>
        <tbody></tbody>
      </table>
    </span>

    <!-- ★ 발주화면과 동일한 페이징 레이아웃 -->
    <span class="section_page_wrap">
      <span class="section_page_inner chip_pager pager_user"></span>
      <span class="section_page_inner chip_pager pager_pharm" style="display:none;"></span>
      <span class="section_page_inner chip_pager pager_admin" style="display:none;"></span>
    </span>

  </span><!-- /section_wrap -->
</span><!-- /wrap -->

<!-- 관리자 추가 팝업 -->
<span id="adminAddDim" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,.35);z-index:9998;"></span>
<span class="add_mem_popup" id="adminAddPopup" style="z-index:9999;display:none;">
  <span class="add_mem_popup_title">관리자 추가</span>
  <span class="input_container_wrap" style="padding:10px 15px 0;">
    <span class="input_container">
      <span class="input_con input_con_full">
        <span class="input_con_name">아이디</span>
        <span class="input_con_sub"><input id="adm_id" type="text" placeholder="아이디"></span>
      </span>
      <span class="input_con input_con_full">
        <span class="input_con_name">비밀번호</span>
        <span class="input_con_sub"><input id="adm_pw" type="password" placeholder="비밀번호"></span>
      </span>
      <span class="input_con input_con_full">
        <span class="input_con_name">이름</span>
        <span class="input_con_sub"><input id="adm_name" type="text" placeholder="이름"></span>
      </span>
      <span class="input_con input_con_full">
        <span class="input_con_name">연락처</span>
        <span class="input_con_sub"><input id="adm_tel" type="text" placeholder="휴대폰번호"></span>
      </span>
      <span class="input_con input_con_full">
        <span class="input_con_name">이메일</span>
        <span class="input_con_sub"><input id="adm_mail" type="text" placeholder="이메일"></span>
      </span>
      <span class="input_con input_con_full">
        <span class="input_con_name">부서</span>
        <span class="input_con_sub">
          <select id="adm_dept" style="height:36px;border:1px solid #ddd;border-radius:7px;padding:0 10px;min-width:160px;"></select>
        </span>
      </span>
      <span class="input_con input_con_full">
        <span class="input_con_name">입사일</span>
        <span class="input_con_sub"><input id="adm_ecny" type="text" placeholder="YYYYMMDD"></span>
      </span>
    </span>
  </span>
  <span class="add_mem_popup_btn_wrap">
    <span class="add_mem_popup_btn" id="adminAddCancel">취소</span>
    <span class="add_mem_popup_btn" id="adminAddSave">저장</span>
  </span>
</span>

<style>
  /* 공통 */
  .member_table{display:none;}
  table.section_table tbody td.td_notpay{color:#e2424a;font-weight:600;}

  /* 팝업 */
  .add_mem_popup{width:400px;display:none;float:left;background:#fff;border:1px solid #eee;
    box-shadow:rgba(99,99,99,.2) 0 2px 8px 0;position:fixed;top:50%;left:50%;
    transform:translate(-50%,-50%);border-radius:10px;}
  .add_mem_popup_title{display:block;padding:0 15px;font-size:12px;font-weight:600;line-height:40px;border-bottom:1px solid #eee;}
  .add_mem_popup_btn_wrap{display:block;padding:15px;}
  .add_mem_popup_btn{width:calc(50% - 2.5px);display:inline-block;height:36px;line-height:36px;font-size:12px;
    font-weight:600;border-radius:8px;text-align:center;margin-right:5px;color:#fff;cursor:pointer;}
  .add_mem_popup_btn:first-child{background:#e2424a;}
  .add_mem_popup_btn:last-child{margin-right:0;background:#333;}
  .input_container{width:100%}
  .input_con,.input_con_full{width:100%!important;display:flex;gap:12px;align-items:center;margin:6px 0;}
  .input_con_name{flex:0 0 70px;}
  .input_con_sub{flex:1 1 auto;min-width:0;}
  .input_con_sub input,.input_con_sub select{width:100%;height:42px;padding:0 12px;border:1px solid #ddd;border-radius:10px;box-sizing:border-box;}

  /* ★ 발주 화면 스타일 페이저 */
  .section_page_wrap{
    display:flex; justify-content:flex-end; align-items:center;
    padding:16px 8px 24px;
}
  .section_page_wrap{display:flex;justify-content:flex-end;padding:16px 8px 24px}
  .section_page_inner{display:flex;gap:8px;flex-wrap:wrap;align-items:center}

  /* 충돌 방지: 강한 선택자로 텍스트가 가려지지 않게 */
  .section_page_inner .section_page{
    display:inline-flex;align-items:center;justify-content:center;
    min-width:38px;height:34px;padding:0 10px;border-radius:10px;
    background:#EFF1F4;color:#444;font-size:14px;font-weight:600;
    border:0;cursor:pointer;letter-spacing:0; text-indent:0; overflow:visible;
  }
  
  
/*   
  .section_page_inner .section_page.page_on{background:#2B2F36;color:#fff}
  .section_page_inner .section_page.page_off{opacity:.45;cursor:default}
  .section_page_inner .page_prev,.section_page_inner .page_next{min-width:auto}
  .section_page_inner .page_info{margin-left:6px;color:#777;font-size:12px;white-space:nowrap}
  
  .section_page_wrap{
  display:block;
  margin:14px 8px;
}
.section_page_inner{
  display:block;
  float:left;
}
.section_page_inner:after{
  content:"";
  display:block;
  clear:both;
}

/* 페이징 버튼(발주/주문 화면과 동일) */
.section_page_inner .section_page{
 inline-block;
    float: left;
    height: 30px;
    line-height: 30px;
    padding: 0 13px;
    border-radius: 7px;
    font-size: 12px;
    background-color: #eee;
    color: #333;
        font-weight: 500;
    margin-right: 5px;
    cursor: pointer;
}
.section_page{
  display:inline-block;
  float:right;
  
  height:30px;
  line-height:30px;
  padding:0 13px;
  border-radius:7px;
  font-size:12px;
    font-family:'NanumSquare', -apple-system, BlinkMacSystemFont,
               'Segoe UI', Roboto, 'Apple SD Gothic Neo',
               'Noto Sans KR','Malgun Gothic', sans-serif;
  background-color:#eee;
  color:#333;
  margin-right:5px;
  cursor:pointer;
}
.section_page_inner {
    display: flex
;
    gap: 2px;
    flex-wrap: wrap;
    align-items: center;
}
.section_page.page_on{
  background:#333;
  color:#fff;
}
.section_page.page_off{
  opacity:.45;
  cursor:default;
}
.section_page:last-child{
  margin-right:0;
}

/* 오른쪽에 뜨는 정보 텍스트 */
.section_page_wrap .page_info{
  float:left;
  margin-left:8px;
  color:#666;
  font-size:12px;
  line-height:30px;} */
</style>

<script>
(function($){
  // ===== 서버 값 주입 =====
  const ctx         = "${pageContext.request.contextPath}";
  const selUserTy0  = "<c:out value='${selUserTy}'/>"   || "user"; // user | pharm | admin
  const selField0   = "<c:out value='${selField}'/>"    || "all";  // all | id | name
  const selKeyword0 = "<c:out value='${selKeyword}'/>"  || "";
  const api         = ctx + "/admin/memberListApi";

  // ===== 유틸 =====
  const tyToIdx = { user:"1", pharm:"2", admin:"3" };
  const fieldToLabel = { all:"전체", id:"아이디", name:"이름" };
  const labelToField = { "전체":"all", "아이디":"id", "이름":"name" };

  const statusMap = {
    user:[null,'사용','중지','탈퇴'],
    admin:[null,'사용','중지','탈퇴'],
    pharm:[null,'승인','대기','거절']
  };

  const DEFAULT_SIZE = 10;
  const pageState = { user:1, pharm:1, admin:1 };
  const sizeState = { user:DEFAULT_SIZE, pharm:DEFAULT_SIZE, admin:DEFAULT_SIZE };

  function idxOf(ty){ return tyToIdx[ty] || "1"; }
  function statusByIndex(ty, idx){ return (statusMap[ty] && statusMap[ty][idx]) || null; }
  function currentTy(){
    return $(".main_tab_on").hasClass("main_tab1") ? "user"
         : $(".main_tab_on").hasClass("main_tab2") ? "pharm" : "admin";
  }
  function currentField(){ return labelToField[$(".search_select").text().trim()] || "all"; }
  function currentKeyword(){ return $(".search_input input").val().trim(); }
  function currentStatus(){
    const ty = currentTy();
    const i  = idxOf(ty);
    const $tabs = $(".sub_tab_wrap"+i+" .sub_tab");
    const idx = $tabs.index($tabs.filter(".sub_tab_on")); // 0=전체, 1,2,3
    return statusByIndex(ty, idx < 0 ? 0 : idx);
  }

  function formatDate8(d){
    const s = String(d||"").trim();
    if(s.length===8) return s.slice(0,4)+"."+s.slice(4,6)+"."+s.slice(6,8);
    return s;
  }
  function nf(n){
    if(n==null || n==='') return '0';
    const v = Number(n);
    return Number.isNaN(v) ? String(n) : v.toLocaleString();
  }
  function stateBadge(st){
    if(st==="탈퇴") return '<span class="order_state2">탈퇴</span>';
    if(st==="중지") return '<span class="order_state3">중지</span>';
    return '<span class="order_state4">사용</span>';
  }
  function procBadge(p){
    if(p==='승인') return '<span class="order_state4">승인</span>';
    if(p==='대기') return '<span class="order_state1">대기</span>';
    if(p==='거절') return '<span class="order_state3">거절</span>';
    return '-';
  }
  function runBadge(s){
    if(s==='운영중') return '<span class="order_state4">운영중</span>';
    if(s==='운영중지') return '<span class="order_state2">운영중지</span>';
    return '-';
  }

  // ===== 표 렌더러 =====
  function renderRows(ty, list){
    const tbody = $(".member_table"+idxOf(ty)+" tbody");
    if(!list || list.length===0){
      tbody.html('<tr><td></td><td colspan="9" style="text-align:center;color:#888;">데이터가 없습니다.</td></tr>');
      return;
    }
    let r = 0, html = "";
    if(ty==='pharm'){
      for(const m of list){
        r++;
        const tel = (m.userMbTelNum||m.userTelNo)||'';
        const notpayClass = (Number(m.unClAmt) < 0) ? 'td_price td_notpay' : 'td_price';
        const regist = m.registDe;
        html += '<tr>'
          + '<td class="td_check"><input type="checkbox" value="'+(m.userNo||'')+'"></td>'
          + '<td class="td_num">'+r+'</td>'
          + '<td class="td_id">'+(m.bcncNo||'')+'</td>'
          + '<td class="td_orderer">'+(m.bcncNm||'')+'</td>'
          + '<td class="td_orderer">'+(m.userLoginId||'')+'</td>'
          + '<td class="td_orderer">'+(m.userNm||'')+'</td>'
          + '<td class="td_wholePrice">'+tel+'</td>'
          + '<td class="td_name">'+(m.bcncAdres||'')+'</td>'
          + '<td class="td_price">'+nf(m.point)+'</td>'
          + '<td class="'+notpayClass+'">'+nf(m.unClAmt)+'</td>'
          + '<td class="td_date">'+formatDate8(regist||'')+'</td>'
          + '<td class="td_state">'+runBadge(m.runSttus)+'</td>'
          + '<td class="td_state">'+procBadge(m.process)+'</td>'
          + '<td class="td_view"><button type="button" onclick="memberDetail('+(m.userNo||'null')+', \''+ty+'\')">'
          + '<img src="'+ctx+'/resources/admin/img/icon/search.svg" alt="상세보기"></button></td>'
          + '</tr>';
      }
    }else if(ty==='admin'){
      for(const m of list){
        r++;
        const tel = (m.userMbTelNum||m.userTelNo)||'';
        const ecny  = formatDate8(m.ecnyDe||'');
        const retire= m.retireDe ? formatDate8(m.retireDe) : '-';
        html += '<tr>'
          + '<td class="td_check"><input type="checkbox" value="'+(m.userNo||'')+'"></td>'
          + '<td class="td_num">'+r+'</td>'
          + '<td class="td_id">'+(m.userNo||'')+'</td>'
          + '<td class="td_orderer">'+(m.userLoginId||'')+'</td>'
          + '<td class="td_orderer">'+(m.userNm||'')+'</td>'
          + '<td class="td_wholePrice">'+tel+'</td>'
          + '<td class="td_wholePrice">'+(m.userEmail||'')+'</td>'
          + '<td class="td_date">'+ecny+'</td>'
          + '<td class="td_date">'+retire+'</td>'
          + '<td class="td_view"><button type="button" onclick="memberDetail('+(m.userNo||'null')+', \''+ty+'\')">'
          + '<img src="'+ctx+'/resources/admin/img/icon/search.svg" alt="상세보기"></button></td>'
          + '</tr>';
      }
    }else{
      for(const m of list){
        r++;
        const tel  = (m.userMbTelNum||m.userTelNo)||'';
        const join = m.userSbscrDe;
        html += '<tr>'
          + '<td class="td_check"><input type="checkbox" value="'+(m.userNo||'')+'"></td>'
          + '<td class="td_num">'+r+'</td>'
          + '<td class="td_id">'+(m.userNo||'')+'</td>'
          + '<td class="td_orderer">'+(m.userLoginId||'')+'</td>'
          + '<td class="td_orderer">'+(m.userNm||'')+'</td>'
          + '<td class="td_date">'+tel+'</td>'
          + '<td class="td_date">'+(m.userEmail||'')+'</td>'
          + '<td class="td_date">'+(join||'')+'</td>'
          + '<td class="td_state">'+stateBadge(m.userSttus)+'</td>'
          + '<td class="td_view"><button type="button" onclick="memberDetail('+(m.userNo||'null')+', \''+ty+'\')">'
          + '<img src="'+ctx+'/resources/admin/img/icon/search.svg" alt="상세보기"></button></td>'
          + '</tr>';
      }
    }
    tbody.html(html);
  }

  function renderCounts(c){
    c = c||{};
    $(".main_tab1 .tab_num span").text(c.user  ?? 0);
    $(".main_tab2 .tab_num span").text(c.pharm ?? 0);
    $(".main_tab3 .tab_num span").text(c.admin ?? 0);

    $(".sub_tab_wrap1 .sub_tab").eq(0).text("전체 "+(c.user  ?? 0));
    $(".sub_tab_wrap2 .sub_tab").eq(0).text("전체 "+(c.pharm ?? 0));
    $(".sub_tab_wrap3 .sub_tab").eq(0).text("전체 "+(c.admin ?? 0));
  }
  function updateBadge($el,n){
    const label = $el.text().replace(/\s*\d+\s*$/,'');
    $el.text(label+' '+(n??0));
  }
  function renderSubCounts(ty, sub){
    const i = idxOf(ty);
    const keys = ty==='pharm'
      ? ['pharmUse','pharmStop','pharmOut']
      : ty==='admin'
        ? ['adminUse','adminStop','adminOut']
        : ['userUse','userStop','userOut'];
    const $wrap = $(".sub_tab_wrap"+i);
    updateBadge($wrap.find(".sub_tab").eq(1), sub[keys[0]]);
    updateBadge($wrap.find(".sub_tab").eq(2), sub[keys[1]]);
    updateBadge($wrap.find(".sub_tab").eq(3), sub[keys[2]]);
  }

  // 페이저 컨테이너
  const pagerWrap = {
    user:  $(".pager_user"),
    pharm: $(".pager_pharm"),
    admin: $(".pager_admin")
  };
  function showPagerFor(ty){
    $(".chip_pager").hide();
    (pagerWrap[ty] || $(".pager_user")).show();
  }
  function renderPager(ty, meta){
	  var $wrap   = pagerWrap[ty] || $(".pager_user");
	  var curPage = Number(meta.page || 1);
	  var size    = Number(meta.size || 10);
	  var total   = Number(meta.total || 0);
	  var pages   = Math.max(1, Number(meta.totalPages || Math.ceil(total / Math.max(size,1))));

	  // 5개씩 고정 윈도우(1~5, 6~10, …)에 현재 페이지를 정렬
	  var windowSize = 5;
	  var start = Math.floor((curPage - 1) / windowSize) * windowSize + 1;   // 그룹 시작
	  var end   = Math.min(pages, start + windowSize - 1);                   // 그룹 끝

	  var html = "";

	  // 이전 그룹이 있을 때만 "이전" 버튼 노출 (5칸 뒤로)
	  if (start > 1) {
	    var prevTarget = Math.max(1, start - windowSize);
	    html += '<span class="section_page page_prev" data-page="'+ prevTarget +'">이전</span>';
	  }

	  // 현재 그룹의 페이지 번호들
	  for (var p = start; p <= end; p++) {
	    html += '<span class="section_page '+ (p===curPage?'page_on':'') +'" data-page="'+ p +'">'+ p +'</span>';
	  }

	  // 다음 그룹이 있을 때만 "Next" 버튼 노출 (5칸 앞으로)
	  if (end < pages) {
	    var nextTarget = Math.min(pages, start + windowSize); // 다음 그룹 시작
	    html += '<span class="section_page page_next" data-page="'+ nextTarget +'">Next</span>';
	  }

	  $wrap.html(html).show();

	  // 클릭(델리게이션)
	  $wrap.off('click.pager').on('click.pager', '.section_page', function(){
	    var target = Number($(this).data('page') || curPage);
	    if (!Number.isFinite(target) || target === curPage) return;
	    pageState[ty] = target;
	    loadList(ty, currentField(), currentKeyword(), currentStatus(), false, target, sizeState[ty]);
	  });
	}

  function setActiveTy(ty, resetSub=true){
    const i = idxOf(ty);
    $(".main_tab").removeClass("main_tab_on");
    $(".main_tab"+i).addClass("main_tab_on");
    $(".member_table, .sub_tab_wrap").hide();
    $(".member_table"+i+", .sub_tab_wrap"+i).show();
    showPagerFor(ty);
    if (resetSub) {
      $(".sub_tab_wrap"+i+" .sub_tab").removeClass("sub_tab_on").eq(0).addClass("sub_tab_on");
    }
  }

  // ===== 데이터 로드 =====
  async function loadList(ty, field, keyword, status, resetSub=true, page=1, size=DEFAULT_SIZE){
    setActiveTy(ty, resetSub);
    const tbody = $(".member_table"+idxOf(ty)+" tbody");
    try{
      const qs = new URLSearchParams({
        userTy: ty, field: field||"", keyword: keyword||"",
        page: String(page), size: String(size)
      });
      if(status) qs.set("status", status);

      const res  = await fetch(api+"?"+qs.toString(), { headers:{ "Accept":"application/json" }});
      const data = await res.json().catch(()=> ({}));

      const list = data.memberList || [];
      renderRows(ty, list);
      renderCounts(data.counts || {});
      renderSubCounts(ty, data.subCounts || {});

      const curPage = Number(data.page ?? page ?? 1);
      const curSize = Number(data.size ?? size ?? DEFAULT_SIZE);
      const total   = (data.total ?? data.totalCount ?? data.count ?? 0);
      const totalPages = (data.totalPages ?? data.pages ?? Math.ceil((total||0) / Math.max(curSize,1)));

      renderPager(ty, {
        total, page:curPage, size:curSize, totalPages,
        listLength: list.length
      });
      pageState[ty] = curPage;
      sizeState[ty] = curSize;

    }catch(e){
      console.error(e);
      tbody.html('<tr><td></td><td colspan="9" style="text-align:center;color:#e2424a;">로딩 실패</td></tr>');
    }
  }

  // ===== 초기 UI =====
  const selTy  = selUserTy0 || "user";
  const selFld = selField0  || "all";
  const selKw  = selKeyword0|| "";
  setActiveTy(selTy);
  $(".search_select").text(fieldToLabel[selFld] || "전체");
  $(".search_input input").val(selKw || "");
  loadList(selTy, selFld, selKw, null, true, pageState[selTy], sizeState[selTy]);

  // 탭
  $(".main_tab1").on("click", () => loadList("user",  currentField(), currentKeyword(), null, true, 1, sizeState.user));
  $(".main_tab2").on("click", () => loadList("pharm", currentField(), currentKeyword(), null, true, 1, sizeState.pharm));
  $(".main_tab3").on("click", () => loadList("admin", currentField(), currentKeyword(), null, true, 1, sizeState.admin));

  // 서브 탭
  $(document).on("click", ".sub_tab_wrap .sub_tab", function(){
    const $wrap = $(this).closest(".sub_tab_wrap");
    $wrap.find(".sub_tab").removeClass("sub_tab_on");
    $(this).addClass("sub_tab_on");
    const ty  = currentTy();
    const idx = $(this).index();
    const st  = statusByIndex(ty, idx);
    loadList(ty, currentField(), currentKeyword(), st, false, 1, sizeState[ty]);
  });

  // 검색
  $(".search_select").on("click", function(e){
    e.stopPropagation();
    $(".search_option_wrap").slideToggle(120);
  });
  $(".search_option").on("click", function(e){
    e.stopPropagation();
    $(".search_select").text($(this).text());
    $(".search_option_wrap").slideUp(120);
  });
  $(document).on("click", function(){ $(".search_option_wrap").slideUp(120); });
  $(".search_btn").on("click", function(){
    const ty = currentTy();
    loadList(ty, currentField(), currentKeyword(), currentStatus(), false, 1, sizeState[ty]);
  });
  $(".search_input input").on("keydown", function(e){
    if(e.key === "Enter"){ e.preventDefault(); $(".search_btn").click(); }
  });

  // 체크박스 전체선택
  $(document).on("change", ".td_check_all input[type='checkbox']", function(){
    const on = $(this).is(":checked");
    $(".td_check input[type='checkbox']").prop("checked", on);
  });
  $(document).on("change", ".td_check input[type='checkbox']", function(){
    const total = $(".td_check input[type='checkbox']").length;
    const checked = $(".td_check input[type='checkbox']:checked").length;
    $(".td_check_all input[type='checkbox']").prop("checked", total === checked);
  });

  // 상세
  const detailPath = { user:"/admin/memberDetail1", pharm:"/admin/memberDetail2", admin:"/admin/memberDetail3" };
  window.memberDetail = function(userNo, ty){
    const base = detailPath[ty] || detailPath.user;
    const qs   = new URLSearchParams({ userNo:String(userNo ?? '') });
    location.href = ctx + base + "?" + qs.toString();
  };
})(jQuery);

// ===== 관리자 추가 팝업 =====
(function($){
  const ctx = "${pageContext.request.contextPath}";
  const $dim = $("#adminAddDim");
  const $pop = $("#adminAddPopup");
  const $deptSel = $("#adm_dept");
  const DEPT_APIS = [ctx + "/admin/dept/all", ctx + "/admin/dept/list"];

  async function loadDepts(){
    for(const url of DEPT_APIS){
      try{
        const res = await fetch(url, { headers:{ "Accept":"application/json" }});
        if(!res.ok) continue;
        const data = await res.json();
        let list = Array.isArray(data) ? data : (data.list || data.rows || data.data || data.depts || []);
        if(!Array.isArray(list)) continue;

        $deptSel.empty().append('<option value="">부서 선택</option>');
        list.forEach(it=>{
          const no = it.DEPT_NO ?? it.deptNo ?? it.id ?? "";
          const nm = (it.DEPT_NM ?? it.deptNm ?? it.name ?? "").trim();
          if(nm) $deptSel.append(new Option(nm, no));
        });
        if($deptSel.children().length === 1){
          $deptSel.html('<option value="">(부서 없음)</option>');
        }
        return;
      }catch(e){}
    }
    $deptSel.html('<option value="">(부서 목록 로드 실패)</option>');
  }

  $(".add_btn").on("click", async function(){
    $dim.show(); $pop.show();
    await loadDepts();
    $("#adm_id").trigger("focus");
  });

  function closePopup(){ $pop.hide(); $dim.hide(); }
  $("#adminAddCancel, #adminAddDim").on("click", closePopup);
  $(document).on("keydown", function(e){ if(e.key === "Escape") closePopup(); });

  let saving = false;
  $("#adminAddSave").on("click", async function(){
    if(saving) return;
    const payload = {
      userLoginId: $("#adm_id").val().trim(),
      userPassword: $("#adm_pw").val().trim(),
      userNm: $("#adm_name").val().trim(),
      userMbTelNum: $("#adm_tel").val().trim(),
      userEmail: $("#adm_mail").val().trim(),
      userSttus: "사용",
      deptNo: $("#adm_dept").val() || null,
      ecnyDe: $("#adm_ecny").val().trim() || null
    };
    if(!payload.userLoginId || !payload.userPassword || !payload.userNm){
      alert("아이디/비밀번호/이름은 필수입니다."); return;
    }

    try{
      saving = true;
      const token  = $('meta[name="_csrf"]').attr('content');
      const header = $('meta[name="_csrf_header"]').attr('content');
      const headers = {'Content-Type':'application/json;charset=UTF-8'};
      if(token && header) headers[header] = token;

      const res = await fetch(ctx + "/admin/admin", {
        method: "POST", headers, body: JSON.stringify(payload)
      });
      const data = await res.json().catch(()=>({}));
      if(res.ok && data.result === "OK"){
        alert("관리자가 추가되었습니다."); location.reload();
      }else{
        alert("추가 실패: " + (data.message || res.status));
      }
    }catch(e){
      console.error(e);
      alert("저장 중 오류가 발생했습니다.");
    }finally{
      saving = false;
    }
  });

  $("#adminAddPopup input").on("keydown", function(e){
    if(e.key === "Enter"){ e.preventDefault(); $("#adminAddSave").click(); }
  });
})(jQuery);
</script>

</body>
</html>
