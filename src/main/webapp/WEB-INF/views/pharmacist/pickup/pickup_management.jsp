<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<%@include file="/WEB-INF/views/pharmModule/head.jsp" %>

<body>
<!-- 로그인 약사 번호(없으면 0) -->
<script>
  window.LOGIN_USER_NO = ${empty sessionScope.pharmMemberVO.userNo ? 0 : sessionScope.pharmMemberVO.userNo};
</script>

<span class="wrap" id="pickupApp"
      data-mode="${mode == null ? 'NEW' : mode}"
      data-from="${from}" data-to="${to}" data-page="${page == null ? '1' : page}"
      data-active-range="${activeRange}"
      data-login-user-no="${sessionScope.pharmMemberVO.userNo}">
  <%@include file="/WEB-INF/views/pharmModule/header.jsp" %>

  <span class="bottom_wrap">
    <span class="pickup_wrap">
      <span class="pickup_top_wrap">
        <span class="pickup_title">오늘픽업</span>

        <span class="ordering_filter_wrap pickup_filter_wrap">
          <span class="ordering_filter_state_wrap">
            <span class="ordering_filter_state ordering_filter_state_new ${mode eq 'NEW' ? 'ordering_filter_state_on' : ''}">
              <span class="ordering_filter_state_name">신규/처리중</span>
              <span class="ordering_filter_state_num"><span>${badgeNew == null ? 0 : badgeNew}</span></span>
            </span>
            <span class="ordering_filter_state ordering_filter_state_finish ${mode eq 'FINISH' ? 'ordering_filter_state_on' : ''}">
              <span class="ordering_filter_state_name">완료</span>
              <span class="ordering_filter_state_num"><span>${badgeFinish == null ? 0 : badgeFinish}</span></span>
            </span>
          </span>

          <span class="ordering_filter_tab_wrap" style="${mode eq 'FINISH' ? 'display:block' : 'display:none'}">
            <span class="ordering_filter_tab ${activeRange eq 'today' ? 'ordering_filter_tab_on' : ''}" data-range="today">오늘</span>
            <span class="ordering_filter_tab ${activeRange eq '1m'    ? 'ordering_filter_tab_on' : ''}" data-range="1m">1개월</span>
            <span class="ordering_filter_tab ${activeRange eq '3m'    ? 'ordering_filter_tab_on' : ''}" data-range="3m">3개월</span>
            <span class="ordering_filter_tab ${activeRange eq '6m'    ? 'ordering_filter_tab_on' : ''}" data-range="6m">6개월</span>
            <span class="ordering_filter_tab ordering_filter_tab_write ${activeRange eq 'direct' ? 'ordering_filter_tab_on' : ''}" data-range="direct">직접입력</span>
          </span>

          <span class="ordering_filter_date_wrap" id="directDateWrap" style="${activeRange eq 'direct' ? 'display:inline-block' : 'none'}">
            <span class="ordering_filter_date_input"><input type="text" id="datepicker1" autocomplete="off" placeholder="검색 시작일" value="" readonly="readonly"/></span>
            <span class="ordering_filter_date_input"><input type="text" id="datepicker2" autocomplete="off" placeholder="검색 종료일" value="" readonly="readonly"/></span>
            <span id="btnDateSearch" class="ordering_filter_tab ordering_filter_tab_on" style="display:inline-block;">조회</span>
          </span>
        </span>
      </span>
    </span>

    <span class="pickup_list_wrap">
      <span class="pickup_left">
        <span class="pickup_list_container" id="pickupListBox">
          <c:forEach var="p" items="${pickupList}" varStatus="st">
            <c:set var="displaySt" value="${p.pickupSttus eq '준비완료' ? '준비' : p.pickupSttus}"/>
            <c:set var="liCls" value="${displaySt eq '완료' ? 'pickup_list_con_end' : (displaySt eq '취소' ? 'pickup_list_con_cancle' : 'pickup_list_con_ing')}"/>

            <!-- 신청자 userNo를 data-receiver로 내려서 알림 수신자 지정 -->
            <span class="pickup_list_con ${liCls} ${st.first ? 'pickup_list_con_on' : ''}"
                  data-pickup-no="${p.pickupNo}"
                  data-status="${displaySt}"
                  data-receiver="${p.userNo}">
              <span class="pickup_list_left">
                <span class="pickup_list_date"><c:out value="${p.pickupReqstDt}"/></span>
                <span class="pickup_list_title">
                  <c:choose>
                    <c:when test="${p.itemCount > 0}">
                      <c:choose>
                        <c:when test="${fn:length(p.firstItemName) > 5}">
                          ${fn:substring(p.firstItemName, 0, 5)}...
                        </c:when>
                        <c:otherwise>
                          ${p.firstItemName}
                        </c:otherwise>
                      </c:choose>
                      <c:if test="${p.itemCount > 1}">외 ${p.itemCount - 1}건</c:if>
                    </c:when>
                    <c:otherwise>상품없음</c:otherwise>
                  </c:choose>
                </span>
                <span class="pickup_list_info">
                  <span class="pickup_list_name"><c:out value="${p.userNm}"/></span>
                  <span class="pickup_list_time"><c:out value="${p.pickupTime}"/> 픽업</span>
                </span>
              </span>

              <span class="pickup_list_right">
                <span class="pickup_list_state"><c:out value="${displaySt}"/></span>
              </span>

              <!-- 상세 템플릿 -->
              <div class="detail-template" style="display:none;">
                <span class="pickup_list_sub" data-pickup-no="${p.pickupNo}">
                  <span class="pickup_mo_btn"><span></span></span>
                  <a class="pickup_list_sub_tel" href="tel:${p.userMbtlnum}">
                    <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/call_w.svg" alt="전화걸기">
                  </a>
                  <span class="pickup_list_sub_code">PICK-${p.pickupNo}</span>
                  <span class="pickup_list_sub_date">접수일자 ${p.pickupReqstDt}<span class="pickup_cancel_meta"></span></span>

                  <span class="pickup_list_sub_bottom">
                    <span class="pickup_list_sub_info_wrap">
                      <span class="pickup_list_sub_info_title">신청자정보</span>
                      <span class="pickup_list_sub_info_container">
                        <span class="pickup_list_sub_info_con"><span class="pickup_list_sub_info_name">이름</span><span class="pickup_list_sub_info_content">${p.userNm}</span></span>
                        <span class="pickup_list_sub_info_con"><span class="pickup_list_sub_info_name">핸드폰번호</span><span class="pickup_list_sub_info_content">${p.userMbtlnum}</span></span>
                        <span class="pickup_list_sub_info_con"><span class="pickup_list_sub_info_name">픽업시간</span><span class="pickup_list_sub_info_content">${p.pickupTime}</span></span>
                      </span>
                    </span>

                    <span class="pickup_list_sub_item_wrap">
                      <span class="pickup_list_sub_item_title">픽업 리스트</span>
                      <span class="pickup_list_sub_item_container"><!-- JS로 채움 --></span>
                      <span class="pickup_btn_wrap"><span class="pickup_btn_inner">
                        <c:set var="displaySt2" value="${displaySt}"/>
                        <c:if test="${mode ne 'FINISH'}">
                          <c:if test="${displaySt2 eq '신청' or displaySt2 eq '접수' or displaySt2 eq '준비'}">
                            <span class="pickup_btn pickup_btn_ready"  data-pickup-no="${p.pickupNo}">픽업준비완료</span>
                          </c:if>
                          <c:if test="${displaySt2 eq '신청' or displaySt2 eq '접수' or displaySt2 eq '준비' or displaySt2 eq '취소'}">
                            <span class="pickup_btn pickup_btn_cancle" data-pickup-no="${p.pickupNo}">픽업취소</span>
                          </c:if>
                          <c:if test="${displaySt2 eq '준비'}">
                            <span class="pickup_btn pickup_btn_finish" data-pickup-no="${p.pickupNo}">픽업완료</span>
                          </c:if>
                        </c:if>
                        <c:if test="${mode eq 'FINISH'}">
                          <c:if test="${displaySt2 eq '완료'}">
                            <span class="pickup_btn pickup_btn_finish" data-pickup-no="${p.pickupNo}">픽업완료</span>
                          </c:if>
                          <c:if test="${displaySt2 eq '취소'}">
                            <span class="pickup_btn pickup_btn_cancle" data-pickup-no="${p.pickupNo}">픽업취소</span>
                          </c:if>
                        </c:if>
                      </span></span>
                    </span>
                  </span>
                </span>
              </div>
            </span>
          </c:forEach>

          <c:if test="${empty pickupList}">
            <span class="pickup_list_con">
              <span class="pickup_list_left"><span class="pickup_list_title">표시할 내역이 없습니다.</span></span>
            </span>
          </c:if>
        </span>

        <span class="sub_pagination_wrap" id="pager">
          <span class="sub_pagination_inner">
            <c:if test="${paging.startPage > 1}">
              <span class="sub_page_prev" data-page="${paging.startPage - paging.blockSize}">
                <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/prev.svg" alt="이전">
              </span>
            </c:if>
            <c:forEach var="i" begin="${paging.startPage}" end="${paging.endPage < paging.totalPage ? paging.endPage : paging.totalPage}">
              <span class="sub_page ${i == paging.currentPage ? 'sub_page_on' : ''}" data-page="${i}">${i}</span>
            </c:forEach>
            <c:if test="${paging.endPage < paging.totalPage}">
              <span class="sub_page_next" data-page="${paging.endPage + 1}">
                <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/next.svg" alt="다음">
              </span>
            </c:if>
          </span>
        </span>

      </span>

      <span class="pickup_right">
        <div id="pickup_detail_area" class="pickup_list_sub">
          <div class="pickup_list_sub_bottom">
            <div class="pickup_list_sub_item_wrap"><div class="pickup_list_sub_item_title">선택된 픽업이 없습니다.</div></div>
          </div>
        </div>
      </span>
    </span>
  </span>
</span>

<!-- 모달 마스크 & 레디/완료 모달 -->
<span class="modal_mask" id="modalMask" aria-hidden="true"></span>
<span class="popup_wrap pickup_ready_popup"><span class="popup_text_wrap">픽업준비를 완료로 하시겠습니까?</span><span class="popup_btn_wrap"><span class="popup_btn no_btn">아니오</span><span class="popup_btn ok_btn">예</span></span></span>
<span class="popup_wrap pickup_finish_popup"><span class="popup_text_wrap">픽업이 완료되어 해당건을 종료하시겠습니까?</span><span class="popup_btn_wrap"><span class="popup_btn no_btn">아니오</span><span class="popup_btn ok_btn">예</span></span></span>

<!-- 취소 팝업 스타일(간단) -->
<style>
  .mo_notice_popup_back{width: 500px; height: 100vh; display: none; float: left; position: fixed; top: 0; left: 50%; z-index: 9;}
  .mo_notice_popup_wrap{width: 90%; max-width: 280px; display: inline-block; float: left; padding: 0 10px 10px 10px; position: absolute; top: 50%; left: 50%; transform: translate(-50%,-50%); border-radius: 15px; background-color: #fff; box-shadow: rgba(99, 99, 99, 0.2) 0px 2px 8px 0px; border: 1px solid #ddd;}
  .mo_notice_popup_text{width: 100%; display: inline-block; float: left; font-size: 1em; text-align: center; white-space: pre-line; line-height: 150%; padding: 35px 0; font-weight: 600;}
  .mo_notice_popup_btn{width: 100%; display: inline-block; float: left; height: 35px; line-height: 35px; background-color: #333; color: #fff; font-size: 1em; font-weight: 700; text-align: center; border-radius: 10px; cursor: pointer; border: 0;}
  .mo_notice_popup_btn_wrap{width: 100%; display: inline-block; float: left;}
  .mo_notice_popup_btn_wrap .mo_notice_popup_btn{width: calc(50% - 2.5px);}
  .mo_notice_popup_btn_wrap .mo_notice_popup_btn:first-child{margin-right: 5px; background-color: #fff; color: #999; border: 1px solid #ddd; line-height: 33px;}
  .mo_notice_popup_title{width: 100%; display: inline-block; float: left; height: 40px; line-height: 40px; font-size: 1.09em; font-weight: 600;}
  .mo_notice_popup_input_container{width: 100%; display: inline-block; float: left; margin-bottom: 10px;}
  .mo_notice_popup_input_con{width: 100%; display: inline-block; float: left; margin-bottom: 15px;}
  .mo_notice_popup_radio{width: 17px; height: 17px; display: inline-block; float: left; margin-right: 7px;}
  .mo_notice_popup_sub{width: calc(100% - 24px); display: inline-block; float: left; font-size: 1em; line-height: 17px;}
  .mo_notice_popup_input input{width: 100%; height: 40px; border: 1px solid #ddd; border-radius: 7px; padding: 0 10px; font-size: 1em;}
  .modal_mask{ position:fixed; inset:0; display:none; }
</style>

<!-- 취소 사유 입력 팝업 -->
<span class="mo_notice_popup_back pickup_cancle_reason_popup" role="dialog" aria-modal="true">
  <span class="mo_notice_popup_wrap">
    <span class="mo_notice_popup_title">픽업취소</span>
    <span class="mo_notice_popup_input_container">
      <span class="mo_notice_popup_input_con">
        <span class="mo_notice_popup_radio">
          <input type="radio" name="order_cancle_reason" value="갑작스런 일정 변경으로 방문 불가" checked="checked">
        </span>
        <span class="mo_notice_popup_sub">갑작스런 일정 변경으로 방문 불가</span>
      </span>
      <span class="mo_notice_popup_input_con">
        <span class="mo_notice_popup_radio"><input type="radio" name="order_cancle_reason" value="수령 가능 시간대를 착오/잘못 선택함"></span>
        <span class="mo_notice_popup_sub">수령 가능 시간대를 착오/잘못 선택함</span>
      </span>
      <span class="mo_notice_popup_input_con">
        <span class="mo_notice_popup_radio"><input type="radio" name="order_cancle_reason" value="픽업 지점을 잘못 선택함(지점 착오)"></span>
        <span class="mo_notice_popup_sub">픽업 지점을 잘못 선택함(지점 착오)</span>
      </span>
      <span class="mo_notice_popup_input_con">
        <span class="mo_notice_popup_radio"><input type="radio" name="order_cancle_reason" value="약국 준비 지연/부분 품절 안내로 취소"></span>
        <span class="mo_notice_popup_sub">약국 준비 지연/부분 품절 안내로 취소</span>
      </span>
      <span class="mo_notice_popup_input_con">
        <span class="mo_notice_popup_input"><input type="text" class="order_cancle_reason_direct" placeholder="직접입력"></span>
      </span>
    </span>
    <span class="mo_notice_popup_btn_wrap">
      <button type="button" class="mo_notice_popup_btn js-cancel-reason-cancel">취소</button>
      <button type="button" class="mo_notice_popup_btn primary js-cancel-reason-submit">픽업취소</button>
    </span>
  </span>
</span>

<!-- SockJS / STOMP (CDN) -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/sockjs-client/1.4.0/sockjs.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/stomp.js/2.3.3/stomp.min.js"></script>

<script type="text/javascript">
(function () {
  const root = document.getElementById('pickupApp');
  if (!root) return;

  // ===== 공통 상태/유틸 =====
  const gMode = (root.dataset.mode || 'NEW').toUpperCase();
  const gFrom = root.dataset.from || null;
  const gTo   = root.dataset.to   || null;
  const gActiveRange = (root.dataset.activeRange || '').toLowerCase();

  const CSRF_TOKEN  = '${_csrf.token}';
  const CSRF_HEADER = '${_csrf.headerName}';

  const SESSION_USER_NO = Number(${empty sessionScope.pharmMemberVO.userNo ? 0 : sessionScope.pharmMemberVO.userNo});
  let __currentPickupReceiver = null;

  const qs=(s,b=document)=>b.querySelector(s), qsa=(s,b=document)=>b.querySelectorAll(s);
  function fmtISO(d){ const y=d.getFullYear(), m=('0'+(d.getMonth()+1)).slice(-2), dd=('0'+d.getDate()).slice(-2); return y+'-'+m+'-'+dd; }
  function toISOFromKorean(s){ if(!s) return ''; const m=s.match(/(\d{4})\D+(\d{2})\D+(\d{2})/); return m?(m[1]+'-'+m[2]+'-'+m[3]):''; }
  function isoToKorean(s){ if(!s) return ''; const m=String(s).match(/(\d{4})-(\d{2})-(\d{2})/); return m ? (m[1]+'년 '+m[2]+'월 '+m[3]+'일') : s; }
  function lock(el,on){ if(!el) return; if(on) el.setAttribute('data-locked','true'); else el.removeAttribute('data-locked'); }

  // ===== STOMP 싱글톤 =====
  async function ensureStomp(){
    if (window.__stomp && window.__stompConnected) return true;
    window.__sock  = new SockJS('/ws');
    window.__stomp = Stomp.over(window.__sock);
    window.__stomp.debug = null;
    await new Promise(res => window.__stomp.connect({}, ()=>{ window.__stompConnected=true; res(); }));
    return true;
  }
  async function pushNtcn(receiver, message, linkUrl){
    const rid = String(receiver||'').trim();
    if (!rid){ console.warn('receiver 없음'); return; }
    try{
      await ensureStomp();
      window.__stomp.send('/pub/ntcn/send', {}, JSON.stringify({ receiver: rid, message, linkUrl }));
    }catch(e){
      console.warn('알림 푸시 실패(무시):', e);
    }
  }

  // ===== (모바일) 상세 시트 오픈/닫힘 =====
  const mqPickup = window.matchMedia("(max-width: 1024px)");
  function openPickupSheet(){ document.querySelector(".pickup_right")?.classList.add("is-open"); document.body.classList.add("no-scroll"); }
  function closePickupSheet(){ document.querySelector(".pickup_right")?.classList.remove("is-open"); document.body.classList.remove("no-scroll"); }
  document.addEventListener("click", (e)=>{ const cell = e.target.closest(".pickup_list_con"); if(!cell) return; if(mqPickup.matches) openPickupSheet(); });
  document.addEventListener("click", (e)=>{ if(e.target.closest(".pickup_mo_btn")) closePickupSheet(); });

  // ===== 상세 아이템 렌더 / 로드 =====
  function renderItems(items){
    const box = qs('#pickup_detail_area .pickup_list_sub_item_container');
    if(!box) return;
    if(!items || !items.length){
      box.innerHTML = '<span class="pickup_list_sub_item_con"><span class="pickup_list_sub_item_name">상품 없음</span></span>';
      return;
    }
    const lockedAttr = (gMode === 'FINISH') ? ' data-locked="true"' : '';
    box.innerHTML = items.map(i=>{
      const done = (i.pickupItemSttus === '준비완료') ? 'pickup_done' : '';
      return '' +
      '<span class="pickup_list_sub_item_con" data-item-no="'+i.pickupItemNo+'">'+
        '<span class="pickup_list_sub_item_name">['+i.prductNo+'] '+i.prductNm+'</span>'+
        '<span class="pickup_list_sub_item_num">'+i.pickupQy+'개</span>'+
        '<span class="pickup_list_sub_item_btn '+done+'" data-sttus="'+i.pickupItemSttus+'"'+lockedAttr+'>'+i.pickupItemSttus+'</span>'+
      '</span>';
    }).join('');
  }
  function updateCancelMetaIfNeeded(row, items){
    if(!row) return;
    const st = row.getAttribute('data-status');
    if(st !== '취소' || !items || !items.length) return;
    const first = items[0];
    const cancelUserNo = parseInt(first.userNo, 10);
    const reason = (first.pickupCanclResn || '').trim();
    const el = qs('#pickup_detail_area .pickup_cancel_meta');
    if(!el) return;
    if(!Number.isFinite(cancelUserNo) && !reason){ el.textContent = ''; return; }
    const who = (Number.isFinite(cancelUserNo) && cancelUserNo === SESSION_USER_NO) ? '나' : '상대';
    const parts = [];
    if(Number.isFinite(cancelUserNo)) parts.push('취소자: ' + who);
    if(reason) parts.push('사유: ' + reason);
    el.textContent = ' | ' + parts.join(' | ');
  }
  function loadItemsFor(pickupNo){
    return fetch('/pharmacist/pickup/' + pickupNo + '/items', { headers: { [CSRF_HEADER]: CSRF_TOKEN } })
      .then(r => r.json())
      .then(items => { renderItems(items); return items; })
      .catch(() => { renderItems([]); return []; });
  }

  function ensureActionButtonsExist(){
    const rootD = qs('#pickup_detail_area .pickup_list_sub'); if(!rootD) return;
    const wrap  = qs('.pickup_btn_inner', rootD); if(!wrap) return;
    const pickupNo = rootD.getAttribute('data-pickup-no') || '';
    [
      {sel:'.pickup_btn_cancle', cls:'pickup_btn pickup_btn_cancle', text:'픽업취소'},
      {sel:'.pickup_btn_ready',  cls:'pickup_btn pickup_btn_ready',  text:'픽업준비완료'},
      {sel:'.pickup_btn_finish', cls:'pickup_btn pickup_btn_finish', text:'픽업완료'}
    ].forEach(n=>{
      if(!qs(n.sel, wrap)){
        const b=document.createElement('span');
        b.className=n.cls; b.dataset.pickupNo=pickupNo; b.textContent=n.text; wrap.appendChild(b);
      }
    });
  }
  function setRowClassByStatus(row, st){
    row.classList.remove('pickup_list_con_ing','pickup_list_con_end','pickup_list_con_cancle');
    if(st==='완료') row.classList.add('pickup_list_con_end');
    else if(st==='취소') row.classList.add('pickup_list_con_cancle');
    else row.classList.add('pickup_list_con_ing');
  }
  function postUpdateStatus(pickupNo, serverStatus, extraParams){
    const form = new URLSearchParams({pickupNo, pickupSttus: serverStatus});
    if (extraParams) Object.keys(extraParams).forEach(k=> form.set(k, extraParams[k]));
    return fetch('/pharmacist/updatePickupSttus', {
      method:'POST',
      headers:{'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8', [CSRF_HEADER]: CSRF_TOKEN},
      body: form.toString()
    }).then(res => { if(!res.ok) throw new Error('HTTP '+res.status); return res.json(); });
  }
  function setButtonsByStatus(status){
    const rootD = qs('#pickup_detail_area .pickup_list_sub'); if(!rootD) return;
    const R = qs('.pickup_btn_ready',  rootD);
    const C = qs('.pickup_btn_cancle', rootD);
    const F = qs('.pickup_btn_finish', rootD);
    [R,C,F].forEach(b=>{ if(b) b.style.display='none'; });

    if (gMode === 'FINISH') {
      if (status === '완료' && F) F.style.display='inline-block';
      else if (status === '취소' && C) C.style.display='inline-block';
      return;
    }
    if (status==='신청' || status==='접수'){ R&&(R.style.display='inline-block'); C&&(C.style.display='inline-block'); }
    else if (status==='준비'){ R&&(R.style.display='inline-block'); C&&(C.style.display='inline-block'); F&&(F.style.display='inline-block'); }
    else if (status==='완료'){ F&&(F.style.display='inline-block'); }
    else if (status==='취소'){ C&&(C.style.display='inline-block'); }
  }
  function applyDetailLocksByStatus(status){
    const rootD = qs('#pickup_detail_area .pickup_list_sub'); if(!rootD) return;
    const R = qs('.pickup_btn_ready',  rootD);
    const C = qs('.pickup_btn_cancle', rootD);
    const F = qs('.pickup_btn_finish', rootD);
    const itemBtns = qsa('.pickup_list_sub_item_btn', rootD);

    [R,C,F].forEach(b=>lock(b,false)); itemBtns.forEach(b=>lock(b,false));
    if(gMode === 'FINISH'){ [R,C,F].forEach(b=>lock(b,true)); itemBtns.forEach(b=>lock(b,true)); return; }
    if(status==='준비'){ itemBtns.forEach(b=>lock(b,true)); }
    else if(status==='완료' || status==='취소'){ [R,C,F].forEach(b=>lock(b,true)); itemBtns.forEach(b=>lock(b,true)); }
  }
  function restoreActionButtonLights(){
    const detailRoot = qs('#pickup_detail_area .pickup_list_sub'); if(!detailRoot) return;
    const pickupNo = detailRoot.getAttribute('data-pickup-no');
    const row = pickupNo && qs('.pickup_list_con[data-pickup-no="'+pickupNo+'"]'); if(!row) return;
    const st  = row.getAttribute('data-status');
    const wrap= qs('.pickup_btn_inner', detailRoot);
    if(wrap){
      qsa('.pickup_btn', wrap).forEach(b=>b.classList.remove('pickup_btn_on'));
      if(st==='준비'){ const b=qs('.pickup_btn_ready', wrap);  if(b) b.classList.add('pickup_btn_on'); }
      else if(st==='완료'){ const b=qs('.pickup_btn_finish', wrap); if(b) b.classList.add('pickup_btn_on'); }
      else if(st==='취소'){ const b=qs('.pickup_btn_cancle', wrap); if(b) b.classList.add('pickup_btn_on'); }
    }
    setButtonsByStatus(st);
    applyDetailLocksByStatus(st);
  }

  // ===== 상세 렌더 + 바인딩 =====
  function renderDetailFromRow(row){
    const origin = qs('.detail-template .pickup_list_sub', row); if(!origin) return;
    const holder = document.getElementById('pickup_detail_area');
    holder.replaceChildren(origin.cloneNode(true));

    const pickupNo = row.getAttribute('data-pickup-no');
    __currentPickupReceiver = row.getAttribute('data-receiver') || null; // 현재 선택된 건의 수신자(신청자)

    const btnWrap  = qs('.pickup_btn_wrap', holder); if(btnWrap) btnWrap.style.visibility='hidden';
    (pickupNo ? loadItemsFor(pickupNo) : Promise.resolve([])).then(items=>{
      updateCancelMetaIfNeeded(row, items);
      ensureActionButtonsExist();
      restoreActionButtonLights();
      if(btnWrap) btnWrap.style.visibility='visible';
      bindDetailHandlers();
    });
  }
  function selectRow(row){
    qsa('.pickup_list_con').forEach(el=>el.classList.remove('pickup_list_con_on'));
    row.classList.add('pickup_list_con_on');
    renderDetailFromRow(row);
  }

  // ===== 모달/팝업 =====
  const modalMask  = document.getElementById('modalMask');
  const popupReady = qs('.pickup_ready_popup');
  const popupFinish= qs('.pickup_finish_popup');
  const readyNo    = popupReady?.querySelector('.no_btn');
  const readyOk    = popupReady?.querySelector('.ok_btn');
  const finishNo   = popupFinish?.querySelector('.no_btn');
  const finishOk   = popupFinish?.querySelector('.ok_btn');

  // 취소 사유 팝업
  const reasonPop   = qs('.pickup_cancle_reason_popup');
  const reasonWrap  = reasonPop?.querySelector('.mo_notice_popup_wrap');
  const btnReasonCancel = reasonPop?.querySelector('.js-cancel-reason-cancel');
  const btnReasonSubmit = reasonPop?.querySelector('.js-cancel-reason-submit');
  const txtDirect       = reasonPop?.querySelector('.order_cancle_reason_direct');
  const reasonRadios    = reasonPop ? Array.from(reasonPop.querySelectorAll('input[name="order_cancle_reason"]')) : [];

  let pendingAction = null;

  function showBackdrop(){ if(modalMask){ modalMask.style.display='block'; document.body.classList.add('modal-open'); } }
  function hideBackdrop(){ if(modalMask){ modalMask.style.display='none';  document.body.classList.remove('modal-open'); } }
  function openPopup(el){ if(!el) return; el.style.display='block'; showBackdrop(); }
  function closePopup(el){ if(!el) return; el.style.display='none'; hideBackdrop(); }
  function closeAllPopups(){ [popupReady,popupFinish].forEach(p=>{ if(p) p.style.display='none'; }); hideBackdrop(); }

  if (modalMask) modalMask.onclick = function(){ closeAllPopups(); hideReasonPopup(); };
  if (readyNo)  readyNo.onclick  = function(){ pendingAction=null; closePopup(popupReady); };
  if (finishNo) finishNo.onclick = function(){ pendingAction=null; closePopup(popupFinish); };

  // 준비확정 OK → 서버 저장 후 알림(준비완료)
  if (readyOk) readyOk.onclick  = async function(){
    if(!pendingAction) return;
    const row = pendingAction.row;
    const stateLabel = qs('.pickup_list_state', row);
    const prev   = row.getAttribute('data-status');
    const pickupNo = row.getAttribute('data-pickup-no');

    closePopup(popupReady);
    row.setAttribute('data-status','준비');
    stateLabel && (stateLabel.textContent='준비');
    setRowClassByStatus(row,'준비');

    try{
      await postUpdateStatus(pickupNo,'픽업준비완료');
      ensureActionButtonsExist(); restoreActionButtonLights();
      // 알림: 신청자에게 준비완료
      const receiver = __currentPickupReceiver || String(window.LOGIN_USER_NO||'');
      await pushNtcn(receiver, `픽업이 준비완료되었습니다.`, `/pickup_list`);
    }catch(err){
      row.setAttribute('data-status', prev); stateLabel && (stateLabel.textContent=prev); setRowClassByStatus(row, prev);
      alert('상태 변경 실패: '+err.message);
    }finally{
      pendingAction=null;
    }
  };

  // 완료확정 OK → 서버 저장 후 알림(픽업완료)
  if (finishOk) finishOk.onclick = async function(){
    if(!pendingAction) return;
    const row = pendingAction.row;
    const stateLabel = qs('.pickup_list_state', row);
    const prev   = row.getAttribute('data-status');
    const pickupNo = row.getAttribute('data-pickup-no');

    closePopup(popupFinish);
    row.setAttribute('data-status','완료');
    stateLabel && (stateLabel.textContent='완료');
    setRowClassByStatus(row,'완료');

    try{
      await postUpdateStatus(pickupNo,'픽업완료');
      ensureActionButtonsExist(); restoreActionButtonLights();
      if (gMode==='NEW') location.reload();
      // 알림: 신청자에게 픽업완료
      const receiver = __currentPickupReceiver || String(window.LOGIN_USER_NO||'');
      await pushNtcn(receiver, `픽업이 완료되었습니다.`, `/pickup_list`);
    }catch(err){
      row.setAttribute('data-status', prev); stateLabel && (stateLabel.textContent=prev); setRowClassByStatus(row, prev);
      alert('상태 변경 실패: '+err.message);
    }finally{
      pendingAction=null;
    }
  };

  function showReasonPopup(){ if(!reasonPop) return; if (txtDirect) txtDirect.value = ''; reasonPop.style.display='block'; showBackdrop(); }
  function hideReasonPopup(){ if(!reasonPop) return; reasonPop.style.display='none'; hideBackdrop(); }

  if (reasonWrap) reasonWrap.onclick = function(e){ e.stopPropagation(); };
  if (btnReasonCancel) btnReasonCancel.onclick = function(e){ e.stopPropagation(); pendingAction=null; hideReasonPopup(); };

  if (txtDirect){
    txtDirect.onfocus = function(){ reasonRadios.forEach(r=>r.checked=false); };
    txtDirect.onkeydown = function(e){ if(e.key==='Enter' && btnReasonSubmit) btnReasonSubmit.click(); };
  }
  reasonRadios.forEach(r => r.onchange = function(){ if(txtDirect) txtDirect.value=''; });

  // 취소 사유 제출 → 서버 저장 후 알림(취소)
  if (btnReasonSubmit) btnReasonSubmit.onclick = async function(e){
    e.stopPropagation();
    const checked = reasonRadios.find(r => r.checked)?.value;
    const reason  = checked || (txtDirect?.value || '').trim();

    let row = pendingAction?.row;
    if (!row) row = document.querySelector('.pickup_list_con.pickup_list_con_on[data-status]');
    if (!row) { alert('선택된 픽업이 없습니다.'); return; }

    const stateLabel = row.querySelector('.pickup_list_state');
    const prev = row.getAttribute('data-status') || '';
    const pickupNo = row.getAttribute('data-pickup-no');

    hideReasonPopup();

    row.setAttribute('data-status','취소');
    if (stateLabel) stateLabel.textContent='취소';
    setRowClassByStatus(row,'취소');

    const extra = {};
    if (reason) extra['pickupCanclResn'] = reason;

    try{
      await postUpdateStatus(pickupNo,'픽업취소', extra);

      // ✅ 팝업 대신 alert로 교체
      alert('픽업이 취소되었습니다');
      if (gMode==='NEW') location.reload();

      // 알림: 신청자에게 취소
      const receiver = __currentPickupReceiver || String(window.LOGIN_USER_NO||'');
      await pushNtcn(
        receiver,
        `픽업이 취소되었습니다${reason ? ' - 사유: '+reason : ''}`,
        `/pickup_list`
      );
    }catch(err){
      row.setAttribute('data-status', prev);
      if (stateLabel) stateLabel.textContent = prev;
      setRowClassByStatus(row, prev);
      alert('상태 변경 실패: ' + err.message);
    }finally{
      pendingAction = null;
      restoreActionButtonLights();
    }
  };

  // ===== 상세 내부 바인딩 =====
  function bindDetailHandlers(){
    const detailRoot = qs('#pickup_detail_area .pickup_list_sub'); if(!detailRoot) return;

    // 품목 토글
    qsa('.pickup_list_sub_item_btn', detailRoot).forEach(btn=>{
      btn.onclick = function(){
        if(btn.hasAttribute('data-locked')) return;
        const row  = qs('.pickup_list_con.pickup_list_con_on[data-status]'); if(!row) return;
        const curStatus = row.getAttribute('data-status');
        if(gMode==='FINISH' || curStatus==='완료' || curStatus==='취소') return;

        const con = btn.closest('.pickup_list_sub_item_con'); const itemNo = con && con.getAttribute('data-item-no'); if(!itemNo) return;
        const cur = btn.dataset.sttus || btn.textContent.trim();
        const next = (cur==='준비완료') ? '준비중' : '준비완료';
        const prev = cur;

        btn.dataset.sttus = next; btn.textContent = next; if(next==='준비완료') btn.classList.add('pickup_done'); else btn.classList.remove('pickup_done');

        const form = new URLSearchParams({pickupItemNo:itemNo, pickupItemSttus:next});
        fetch('/pharmacist/updatePickupItemSttus', {
          method:'POST',
          headers:{'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8', [CSRF_HEADER]: CSRF_TOKEN},
          body: form.toString()
        }).catch(err=>{
          btn.dataset.sttus = prev; btn.textContent = prev; if(prev==='준비완료') btn.classList.add('pickup_done'); else btn.classList.remove('pickup_done');
          alert('상태 저장 실패: '+err.message);
        });
      };
    });

    // 준비 버튼
    const btnReady  = qs('.pickup_btn_ready',  detailRoot);
    if (btnReady) btnReady.onclick = function(){
      if(btnReady.hasAttribute('data-locked') || gMode==='FINISH') return;
      const row = qs('.pickup_list_con.pickup_list_con_on[data-status]'); if(!row) return;

      if (row.getAttribute('data-status')==='준비'){
        const pickupNo = row.getAttribute('data-pickup-no');
        const label = qs('.pickup_list_state', row);
        const prev='준비', next='접수';
        row.setAttribute('data-status', next); label && (label.textContent=next); setRowClassByStatus(row, next);
        postUpdateStatus(pickupNo, '픽업준비해제').catch(err=>{
          row.setAttribute('data-status', prev); label && (label.textContent=prev); setRowClassByStatus(row, prev);
          alert('상태 변경 실패: '+err.message);
        }).finally(()=> restoreActionButtonLights());
        return;
      }

      const allReady = Array.from(qsa('.pickup_list_sub_item_btn', detailRoot)).every(b => ((b.dataset.sttus||b.textContent).trim()==='준비완료'));
      if (!allReady){ alert('모든 품목이 ‘준비완료’여야 픽업준비완료가 가능합니다.'); return; }
      pendingAction = { status:'픽업준비완료', row };
      openPopup(popupReady);
    };

    // 완료 버튼
    const btnFinish = qs('.pickup_btn_finish', detailRoot);
    if (btnFinish) btnFinish.onclick = function(){
      if(btnFinish.hasAttribute('data-locked') || gMode==='FINISH') return;
      const row = qs('.pickup_list_con.pickup_list_con_on[data-status]'); if(!row || row.getAttribute('data-status')!=='준비') return;
      pendingAction = { status:'픽업완료', row };
      openPopup(popupFinish);
    };

    // 취소 버튼
    const btnCancel = qs('.pickup_btn_cancle', detailRoot);
    if (btnCancel) btnCancel.onclick = function(){
      if(btnCancel.hasAttribute('data-locked') || gMode==='FINISH') return;
      const row = qs('.pickup_list_con.pickup_list_con_on[data-status]'); if(!row) return;
      pendingAction = { status:'픽업취소', row };
      showReasonPopup();
    };
  }

  // ===== 리스트/상단/탭/조회/페이징 =====
  function bindInitialHandlers(){
    // 리스트 행 선택
    qsa('.pickup_list_con[data-status]').forEach(row=>{
      row.onclick = function(){
        if(row.classList.contains('pickup_list_con_on')) return;
        qsa('.pickup_list_con').forEach(el=>el.classList.remove('pickup_list_con_on'));
        row.classList.add('pickup_list_con_on');
        renderDetailFromRow(row);
      };
    });

    const modeNew    = qs('.ordering_filter_state_new');
    const modeFinish = qs('.ordering_filter_state_finish');
    if(modeNew) modeNew.onclick = function(){
      const params = new URLSearchParams(); params.set('mode','NEW'); params.set('page','1');
      location.href = '/pharmacist/pickup?' + params.toString();
    };
    if(modeFinish) modeFinish.onclick = function(){
      const t = fmtISO(new Date());
      const params = new URLSearchParams({mode:'FINISH', from:t, to:t, page:'1'});
      location.href = '/pharmacist/pickup?' + params.toString();
    };

    qsa('.ordering_filter_tab_wrap .ordering_filter_tab').forEach(tab=>{
      if(tab.id==='btnDateSearch') return;
      tab.onclick = function(){
        const range = tab.getAttribute('data-range'); if(!range) return;
        if(range==='direct'){
          const wrap = document.getElementById('directDateWrap'); if(wrap) wrap.style.display='inline-block';
          qsa('.ordering_filter_tab_wrap .ordering_filter_tab').forEach(el=>el.classList.remove('ordering_filter_tab_on'));
          tab.classList.add('ordering_filter_tab_on');
          const d1 = document.getElementById('datepicker1');
          const d2 = document.getElementById('datepicker2');
          if (d1 && !d1.value && gFrom) d1.value = isoToKorean(gFrom);
          if (d2 && !d2.value && gTo)   d2.value = isoToKorean(gTo);
          return;
        }
        const wrap = document.getElementById('directDateWrap'); if(wrap) wrap.style.display='none';
        const now = new Date(), to = fmtISO(now); let from = to;
        if(range==='1m'){ const d=new Date(now); d.setMonth(d.getMonth()-1); from=fmtISO(d); }
        else if(range==='3m'){ const d2=new Date(now); d2.setMonth(d2.getMonth()-3); from=fmtISO(d2); }
        else if(range==='6m'){ const d3=new Date(now); d3.setMonth(d3.getMonth()-6); from=fmtISO(d3); }
        const params = new URLSearchParams({mode:'FINISH', from, to, page:'1'});
        location.href = '/pharmacist/pickup?' + params.toString();
      };
    });

    const btnDateSearch = document.getElementById('btnDateSearch');
    if(btnDateSearch) btnDateSearch.onclick = function(){
      const f = toISOFromKorean(document.getElementById('datepicker1').value);
      const t = toISOFromKorean(document.getElementById('datepicker2').value);
      if(!f || !t){ alert('기간을 선택하세요.'); return; }
      const params = new URLSearchParams({mode:'FINISH', from:f, to:t, page:'1'});
      location.href = '/pharmacist/pickup?' + params.toString();
    };

    const pager = document.getElementById('pager');
    if (pager){
      qsa('.sub_page, .sub_page_prev, .sub_page_next', pager).forEach(btn=>{
        btn.onclick = function(){
          if (btn.classList.contains('sub_page_on')) return;
          const page = btn.getAttribute('data-page'); if(!page) return;
          const params = new URLSearchParams({ mode: gMode || 'NEW', page });
          if (gMode === 'FINISH') {
            const todayISO = fmtISO(new Date());
            params.set('from', gFrom || todayISO);
            params.set('to',   gTo   || todayISO);
          }
          location.href = '/pharmacist/pickup?' + params.toString();
        };
      });
    }
  }

  // Datepicker
  $(function () {
    var options = { dateFormat: "yy년 mm월 dd일", changeMonth: false, changeYear: false };
    $("#datepicker1").datepicker($.extend({}, options, {
      onClose: function (s) { if (s) $("#datepicker2").datepicker("option", "minDate", s); }
    }));
    $("#datepicker2").datepicker($.extend({}, options, {
      onClose: function (s) { if (s) $("#datepicker1").datepicker("option", "maxDate", s); }
    }));
  });

  // 초기 실행
  function init(){
    const first = qs('.pickup_list_con.pickup_list_con_on[data-status]') || qs('.pickup_list_con[data-status]');
    if(first){ selectRow(first); }
    bindInitialHandlers();

    if (gMode === 'FINISH' && gActiveRange === 'direct') {
      const wrap = document.getElementById('directDateWrap');
      if (wrap) wrap.style.display = 'inline-block';
      const d1 = document.getElementById('datepicker1');
      const d2 = document.getElementById('datepicker2');
      if (d1 && gFrom) d1.value = isoToKorean(gFrom);
      if (d2 && gTo)   d2.value = isoToKorean(gTo);
      if (d1 && d1.value) $("#datepicker2").datepicker("option", "minDate", d1.value);
      if (d2 && d2.value) $("#datepicker1").datepicker("option", "maxDate", d2.value);
    }
  }
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init, { once: true });
  } else {
    init();
  }
})();
</script>

</body>
</html>
