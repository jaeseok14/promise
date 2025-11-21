<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<span class="top_wrap">
  <span class="logo_wrap">
    <span class="logo_inner">
      <span class="logo_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/logo/pharm_logo.svg" alt="로고"></span>
      <span class="logo_name">Promise</span>
    </span>
  </span>

  <span class="my_info_wrap">
    <span class="my_info_inner">
      <span class="my_info_box">
        <span class="my_info_name">
          ${bcncVO.bcncNm}
          <span>${not empty bcncVO.bcncParmacstNm ? '('+=bcncVO.bcncParmacstNm+=')' : ''}</span>
        </span>
        <span class="my_info_point">
          <span class="my_info_point_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/point.png" alt="포인트"></span>
          <span class="my_info_point_num"><fmt:formatNumber value="${bcncVO.bcncPoint}" pattern="#,##0"/> pt</span>
        </span>
      </span>
    </span>
  </span>

  <span class="menu_wrap">
      <a href="/pharmacist/home" class="menu ${activeMenu eq 'home' ? 'menu_on' : ''}">메인으로</a>
      <a href="/pharmacist/store" class="menu ${activeMenu eq 'store' ? 'menu_on' : ''}">내 약국</a>
      <a href="/pharmacist/mypage" class="menu ${activeMenu eq 'mypage' ? 'menu_on' : ''}">내 정보</a>
      <a href="/pharmacist/pickup" class="menu ${activeMenu eq 'pickup' ? 'menu_on' : ''}">오늘픽업</a>
      <a href="/pharmacist/ordering/management" class="menu ${activeMenu eq 'ordering' ? 'menu_on' : ''}">발주관리</a>
      <a href="/pharmacist/chart" class="menu ${activeMenu eq 'chart' ? 'menu_on' : ''}">다빈도통계</a>
      <a href="/pharmacist/payMiss" class="menu ${activeMenu eq 'payMiss' ? 'menu_on' : ''}">미수금관리</a>
      <a href="/pharmacist/notice" class="menu ${activeMenu eq 'notice' ? 'menu_on' : ''}">공지사항</a>
  </span>

  <span class="mo_menu_wrap">
      <span class="mo_menu_inner">
          <a href="${pageContext.request.contextPath}/pharmacist/home" class="mo_menu ${activeMenu eq 'home' ? 'mo_menu_on' : ''}">메인으로</a>
          <a href="${pageContext.request.contextPath}/pharmacist/store" class="mo_menu ${activeMenu eq 'store' ? 'mo_menu_on' : ''}">내 약국</a>
          <a href="${pageContext.request.contextPath}/pharmacist/mypage" class="mo_menu ${activeMenu eq 'mypage' ? 'mo_menu_on' : ''}">내 정보</a>
          <a href="${pageContext.request.contextPath}/pharmacist/pickup" class="mo_menu ${activeMenu eq 'pickup' ? 'mo_menu_on' : ''}">오늘픽업</a>
          <a href="${pageContext.request.contextPath}/pharmacist/ordering/management" class="mo_menu ${activeMenu eq 'ordering' ? 'mo_menu_on' : ''}">발주관리</a>
          <a href="${pageContext.request.contextPath}/pharmacist/chart" class="mo_menu ${activeMenu eq 'chart' ? 'mo_menu_on' : ''}">다빈도통계</a>
          <a href="${pageContext.request.contextPath}/pharmacist/notice" class="mo_menu ${activeMenu eq 'notice' ? 'mo_menu_on' : ''}">공지사항</a>
      </span>
  </span>

  <span class="top_menu_wrap">
    <span class="hamb_btn_wrap">
      <span class="top_menu hamb_btn" role="button" aria-label="전체메뉴" aria-expanded="false" tabindex="0">
        <span class="hamb_line l1"></span>
        <span class="hamb_line l2"></span>
        <span class="hamb_line l3"></span>
      </span>
    </span>
	
	<style>
		.alarm_badge{position: absolute; right: -6px; top: 50%; min-width: 14px; height: 14px; line-height: 14px;
	    background: rgb(255, 59, 48); color: rgb(255, 255, 255); border-radius: 9px;text-align: center;
	    font-size: 11px; display: inline-block; transform: translateY(-13px); z-index: 2; font-weight: bold;}
	</style>
	
    <!-- 알림 아이콘 + 숫자 뱃지 -->
    <span class="top_menu alarm" id="alarmBell" style="position:relative;cursor:pointer;">
      <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/alarm.svg" alt="알림">
      <span class="alarm_badge" id="alarmBadge">0</span>
    </span>

    <a href="/pharmacist/logout">
      <span class="top_menu logout"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/logout.svg" alt="로그아웃"></span>
    </a>

    <!-- 알림 팝업 -->
    <span class="alarm_popup" id="alarmPopup" style="display:none;">
      <span class="alarm_popup_contaienr" id="alarmList"></span>
      <span class="alarm_popup_bottom">
        <span class="alarm_popup_delete" id="alarmClearAll" style="cursor:pointer;">모두삭제</span>
      </span>
    </span>
  </span>
</span>

<!-- SockJS / STOMP -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/sockjs-client/1.4.0/sockjs.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/stomp.js/2.3.3/stomp.min.js"></script>

<script>
// 알림(REST+STOMP). 열고닫기는 네가 include한 jQuery 코드가 처리.
(function (w, d) {
  var RECEIVER = "${empty sessionScope.pharmMemberVO.userNo ? '' : sessionScope.pharmMemberVO.userNo}";

  var $list  = d.getElementById("alarmList");
  var $badge = d.getElementById("alarmBadge");
  var $clear = d.getElementById("alarmClearAll");

  // ----- 뱃지 -----
  function setBadge(n){ n=+n||0; if(n<1){$badge.style.display="none";$badge.textContent="0";}else{$badge.style.display="inline-block";$badge.textContent=String(n);} }
  function getBadge(){ return parseInt($badge.textContent||"0",10)||0; }
  function incBadge(delta){ setBadge(getBadge()+(delta||0)); }

  // ----- 날짜 포맷 -----
  function fmtDate(s){ return s||""; }

  // ----- 표준화 -----
  function normalize(row){
    return {
      ntcnNo : row.ntcnNo,
      message: row.message  || row.mssageCn || "",
      linkUrl: row.linkUrl  || row.pathUrl  || "#",
      ntcnDt : row.ntcnDt   || "",
      ntcnYn : row.ntcnYn   || "N"
    };
  }

  // ----- 템플릿(EL 충돌 방지로 \${} 사용) -----
  function itemHtml(row){
    return `
      <span class="alarm_popup_con" data-ntcn="\${row.ntcnNo}" data-read="\${row.ntcnYn}">
        <a class="alarm_popup_info" href="\${row.linkUrl}" title="\${row.message}">
          <span class="alarm_popup_name">\${row.message}</span>
          <span class="alarm_popup_date">\${fmtDate(row.ntcnDt)}</span>
        </a>
        <span class="alarm_popup_btn" title="알림 삭제" style="cursor:pointer;">
          <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/trash.svg" alt="알림 삭제">
        </span>
      </span>
    `;
  }

  // ----- 빈 상태 -----
  function renderEmpty(){
    $list.innerHTML = `
      <span class="alarm_popup_con" data-empty="1">
        <span class="alarm_popup_info">
          <span class="alarm_popup_name">알림이 없습니다</span>
          <span class="alarm_popup_date"></span>
        </span>
      </span>
    `;
    if($clear) $clear.style.display = "none";   // 버튼 숨김
  }

  // ----- 리스트 렌더링(읽지않음만) -----
  function renderList(rows){
    const unread = (rows||[]).map(normalize).filter(r => (r.ntcnYn||'N')==='N');
    if(unread.length===0){ renderEmpty(); return; }
    $list.innerHTML = unread.map(itemHtml).join("");
    if($clear) $clear.style.display = "inline"; // 버튼 보이기
  }

  // ----- REST -----
  function loadRecent(){
    fetch('/api/ntcn/recent?receiver='+encodeURIComponent(RECEIVER))
      .then(r=>r.json())
      .then(renderList)
      .catch(e=>console.warn('recent load fail',e));
  }
  function loadUnread(){
    fetch('/api/ntcn/unread-count?receiver='+encodeURIComponent(RECEIVER))
      .then(r=>r.json())
      .then(o=>{
        const n=o.unread||0;
        setBadge(n);
        if(n===0) renderEmpty();
        else if($clear) $clear.style.display="inline";
      })
      .catch(e=>console.warn('unread load fail',e));
  }
  function markRead(ntcnNo){
    return fetch('/api/ntcn/'+encodeURIComponent(ntcnNo)+'/read',{method:'POST',keepalive:true})
           .catch(e=>console.warn('markRead fail',e));
  }

  // ----- STOMP 싱글톤 연결 -----
  if(!w.__stompInit){
    w.__sock = new SockJS('/ws');
    w.__stomp = Stomp.over(w.__sock);
    w.__stomp.debug = null;
    w.__stompConnected = false;
    w.__stompReady = new Promise(function(resolve){
      w.__stomp.connect({}, function(){
        w.__stompConnected = true;
        resolve();
      });
    });
    w.__stompInit = true;
  }

  function subscribe(){
    w.__stompReady.then(function(){
      w.__stomp.subscribe('/sub/ntcn/'+RECEIVER, function(frame){
        try{
          const data = normalize(JSON.parse(frame.body||"{}"));
          if((data.ntcnYn||'N')==='Y') return; // 읽음으로 온 건 무시

          const empty = $list.querySelector('.alarm_popup_con[data-empty="1"]');
          if(empty) empty.remove();

          $list.insertAdjacentHTML('afterbegin', itemHtml(data));
          if($clear) $clear.style.display = "inline"; // 새 알림 오면 버튼 보이기
          incBadge(1);
        }catch(e){ console.warn('stomp parse fail', e); }
      });
    });
  }

  // ===== 이벤트 =====
  // 개별 삭제: 한 개만 처리
  d.addEventListener('click', function(e){
    const btn = e.target.closest('.alarm_popup_btn');
    if(!btn) return;
    e.stopPropagation();

    const item = btn.closest('.alarm_popup_con');
    if(!item || item.getAttribute('data-empty')==='1') return;

    const wasUnread = (item.getAttribute('data-read')||'N')==='N';
    const id = item.getAttribute('data-ntcn');

    item.setAttribute('data-read','Y');
    if(wasUnread) incBadge(-1);

    item.remove();
    if(!$list.querySelector('.alarm_popup_con:not([data-empty="1"])')) renderEmpty(); // 전부 없어지면 빈 상태 표시

    markRead(id);
  });

  // 알림 클릭 이동: 읽음 처리 후 이동
  d.addEventListener('click', function(e){
    const a = e.target.closest('.alarm_popup_info');
    if(!a) return;

    const item = a.closest('.alarm_popup_con');
    if(!item || item.getAttribute('data-empty')==='1') return;

    const wasUnread = (item.getAttribute('data-read')||'N')==='N';
    const id = item.getAttribute('data-ntcn');
    const href = a.getAttribute('href')||'#';

    item.setAttribute('data-read','Y');
    if(wasUnread) incBadge(-1);

    markRead(id);
    if(href && href!=='#'){ window.location.href = href; }
    e.preventDefault();
  });

  // 모두삭제: 현재 보이는 항목 모두 제거(읽지않음만 서버에 Y 처리), 이후 빈 상태 표시 + 버튼 숨김
  d.addEventListener('click', function(e){
    const all = e.target.closest('#alarmClearAll');
    if(!all) return;

    const items = $list.querySelectorAll('.alarm_popup_con:not([data-empty="1"])');
    if(items.length===0) return;

    items.forEach(function(el){
      const wasUnread = (el.getAttribute('data-read')||'N')==='N';
      if(wasUnread) markRead(el.getAttribute('data-ntcn'));
      el.remove();
    });

    setBadge(0);
    renderEmpty(); // 비자마자 "알림이 없습니다" 출력 + 버튼 숨김
  });

  // 초기 로드 + 구독
  loadRecent();
  loadUnread();
  subscribe();

})(window, document);
</script>
