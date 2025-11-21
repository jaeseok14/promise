<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <%@include file="/WEB-INF/views/adminModule/head.jsp" %>
<body>

<span class="wrap">
  <%@include file="/WEB-INF/views/adminModule/header.jsp" %>

  <span class="section_wrap">
    <span class="section_title_wrap">
      <span class="section_title">고객센터</span>
    </span>

    <span class="chat_wrap">
      <span class="chat_section_wrap">

        <!-- ① 채팅인원 -->
        <span class="chat_container_wrap chat_container_wrap1">
          <span class="chat_title">채팅인원 (0)</span>
          <span class="chat_mem_container"></span>
        </span>

        <!-- ② '{이름}'님과의 채팅(해당 약사의 종료 목록) -->
        <span class="chat_container_wrap chat_container_wrap1_1 end_chat_wrap">
          <span class="chat_title selected_room_title">채팅을 선택하세요</span>
          <span class="chat_container selected_room_list"></span>
          <span class="section_page_wrap">
            <span class="section_page_inner selected_room_pager"></span>
          </span>
        </span>

        <!-- ③ 진행중인 채팅 -->
        <span class="chat_container_wrap chat_container_wrap2">
          <span class="chat_title active_title">진행중인 채팅 (0)</span>
          <span class="chat_container active_list"></span>
        </span>

        <!-- ④ 종료된 채팅(전체) -->
        <span class="chat_container_wrap chat_container_wrap3 end_chat_wrap">
          <span class="chat_title ended_title">종료된 채팅 (0)</span>
          <span class="chat_container ended_list"></span>
          <span class="section_page_wrap">
            <span class="section_page_inner ended_pager"></span>
          </span>
        </span>

      </span>
    </span>
  </span>
</span>

<!-- ===== 다중 팝업 컨테이너 ===== -->
<div id="chatPopLayer" class="chat_pop_layer"></div>

<!-- ===== 팝업 숨김 템플릿(HTML) ===== -->
<div id="chat_popup_tpl" style="display:none;" aria-hidden="true">
  <span class="chat_box_popup" style="display:none;">
    <span class="chat_box_title_wrap">
      <span class="chat_box_title">채팅방</span>
      <span class="chat_end" role="button" aria-label="닫기">채팅방 닫기</span>
    </span>

    <span class="chat_box_ended_banner" style="display:none; padding:10px; text-align:center; font-size:13px; background:#fff1f1; color:#d11919;">
      이 채팅은 종료되었습니다. 더 이상 메시지를 보낼 수 없습니다.
    </span>

    <span class="chat_box_wrap"></span>

    <!-- 팝업 내부 종료 확인 오버레이 -->
    <span class="chat_confirm_overlay" style="display:none;">
      <span class="chat_confirm_box">
        <span class="chat_confirm_title">현재 진행중인 채팅을 종료하시겠습니까?</span>
        <span class="chat_confirm_btns">
          <button type="button" class="btn_no">아니요</button>
          <button type="button" class="btn_yes">예</button>
        </span>
      </span>
    </span>

    <!-- 입력 영역 -->
    <span class="chat_box_send_wrap">
      <!-- 종료 문구만 노출 -->
      <span class="chat_box_ended_note" style="display:none;">종료된 채팅입니다.</span>

      <span class="chat_box_send_input"><textarea placeholder="메시지 입력"></textarea></span>
      <span class="chat_box_send_btn_wrap">
        <span class="chat_box_send_btn chat_box_send_btn1"><span>전송</span></span>
        <span class="chat_box_send_btn chat_box_send_btn_end"><span>채팅종료</span></span>
      </span>
    </span>
  </span>
</div>

<!-- (구) 외부 종료팝업은 계속 숨김 -->
<span class="text_popup text_popup_cancle" style="display:none;">
  <span class="text_popup_sub">채팅을 종료하시겠습니까?</span>
  <span class="text_popup_btn_wrap">
    <span class="text_popup_btn text_popup_btn_cancle">취소</span>
    <span class="text_popup_btn text_popup_btn_result">확인</span>
  </span>
</span>

</body>

<!-- ===== 페이지 전용 보강 CSS ===== -->
<style>
.chat_box_popup{ position:fixed; right:24px; bottom:24px; width:420px; max-height:620px; overflow:hidden; z-index:9999; background:#fff; border-radius:12px; box-shadow:0 12px 32px rgba(0,0,0,.16); }
.chat_box_title_wrap{ cursor:move; user-select:none; }
.chat_box_wrap{ overflow-y:auto; overflow-x:hidden; }

/* 종료 확인 오버레이: 제목바 높이 반영(드래그 유지) */
.chat_confirm_overlay{
  position:absolute; left:0; right:0; bottom:0;
  top: var(--chat-title-h, 44px);
  background: rgba(0,0,0,.18);
  display:none; align-items:center; justify-content:center;
  z-index: 50;
}
.chat_confirm_box{
  width:360px; max-width:calc(100% - 32px);
  background:#fff; border-radius:14px;
  padding:22px 20px 16px; text-align:center; font-size:14px;
  box-shadow:0 12px 32px rgba(0,0,0,.18);
}
.chat_confirm_title{ display:block; margin-bottom:16px; }
.chat_confirm_btns{ display:flex; gap:10px; }
.chat_confirm_btns .btn_no,
.chat_confirm_btns .btn_yes{
  flex:1 1 0; height:40px; border:none; border-radius:10px; font-weight:600; cursor:pointer;
}
.chat_confirm_btns .btn_no { background:#f3f4f6; color:#374151; }
.chat_confirm_btns .btn_yes{ background:#ef4444; color:#fff; }

/* 종료 문구 한줄만 */
.chat_box_ended_note{ display:none; border-radius:8px; font-size:13px; line-height:1.4; }

/* 종료 상태: 입력/버튼 숨기고 문구만 */
.chat_box_popup.is-ended .chat_box_send_input,
.chat_box_popup.is-ended .chat_box_send_btn_wrap { display:none !important; }
.chat_box_popup.is-ended .chat_box_ended_note     { display:block !important; }

/* 종료 상태 배경 */
.chat_box_popup.is-ended .chat_box_wrap{ background:#fff6f6; }

.chat_box_ended_banner{ border-bottom:1px solid #ffe2e2; } /* 시각 구분(선택) */

.chat_box_send_btn.disabled{ opacity:.5; pointer-events:none; filter:grayscale(30%); }
.chat_pop_layer{ position:static; }

/* 페이징 UI (요청 스타일) */
.section_page { display:inline-block; padding:4px 8px; margin:0 2px; border-radius:6px; font-size:13px; }
.section_page.page_on  { background:#111827; color:#fff; }
.section_page.page_prev, .section_page.page_next { background:#f3f4f6; color:#111827; }
.section_page.page_off { opacity:0.5; pointer-events:none; }
.section_page:not(.page_off):not(.page_on){ cursor:pointer; }
</style>

<!-- SockJS/STOMP (CDN) -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/sockjs-client/1.4.0/sockjs.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/stomp.js/2.3.3/stomp.min.js"></script>

<script>
/* ===== 공통상수/유틸 ===== */
const CTX = "${pageContext.request.contextPath}";
const ADMIN_NAME = (("${sessionScope.adminMemberVO.userNm}"||"").trim() || "관리자");
const ADMIN_USER_NO = parseInt("${sessionScope.adminMemberVO.userNo}",10) || 0;
const ADMIN_SENDER = "[관리자] " + ADMIN_NAME;
const CSRF_HEADER_NAME = "${_csrf.headerName}";
const CSRF_TOKEN = "${_csrf.token}";

async function httpGet(url){
  const r = await fetch(url, {credentials:"include"});
  if(!r.ok) throw new Error("HTTP "+r.status);
  return r.json();
}
async function httpPost(url, bodyObj){
  const r = await fetch(url, {
    method: "POST",
    credentials: "include",
    headers: {"Content-Type":"application/json",[CSRF_HEADER_NAME]:CSRF_TOKEN},
    body: bodyObj ? JSON.stringify(bodyObj) : null
  });
  if(!r.ok) throw new Error("HTTP "+r.status);
  return r.text();
}
</script>

<script>
/* ===== 리스트/페이징 + 다중 팝업 ===== */
(function AdminChatPage(){
  // 좌/우 패널
  const $leftList  = document.querySelector(".chat_mem_container");
  const $leftTitle = document.querySelector(".chat_container_wrap1 .chat_title");
  const $midTitle  = document.querySelector(".selected_room_title");
  const $midList   = document.querySelector(".selected_room_list");
  const $midPager  = document.querySelector(".selected_room_pager");
  const $actTitle  = document.querySelector(".active_title");
  const $actList   = document.querySelector(".active_list");
  const $endTitle  = document.querySelector(".ended_title");
  const $endList   = document.querySelector(".ended_list");
  const $endPager  = document.querySelector(".ended_pager");

  // 다중 팝업
  const $layer = document.getElementById("chatPopLayer");
  const $tpl   = document.querySelector("#chat_popup_tpl .chat_box_popup");

  // STOMP
  let stomp=null, connected=false;
  const subs = {};

  // 페이징 상태
  const state = {
    ended:    { items: [], page: 1, size: 10, total: 0 },
    selected: { items: [], page: 1, size: 10, total: 0 }
  };

  // 좌측 새로고침 디바운스
  let leftRefreshTimer = null;
  function scheduleLeftRefresh(delayMs = 600){
    if (leftRefreshTimer) return;
    leftRefreshTimer = setTimeout(async ()=>{
      leftRefreshTimer = null;
      try{ await refreshLeft(); }catch(e){ console.warn(e); }
    }, delayMs);
  }

  // 열린 팝업
  const openPopups = new Map();         // key = topicId::roomNo
  const livePopupByTopic = new Map();   // topicId -> 진행중 팝업
  let zCounter = 10050;

  function topicIdOf(loginId){ return "pharm::" + (loginId || "unknown"); }
  function popupKey(topicId, roomNo){ return topicId + "::" + (roomNo || "NA"); }
  function getPopupsByTopic(topicId){ return Array.from(openPopups.values()).filter(p => p.dataset.topicId === topicId); }

  // dedupe
  let seen = new Set();
  function seenKeyOf(msg){
    if (msg && msg.type === "ROOM_ENDED") return "END::" + (msg.roomId||"");
    const rid = msg.roomId || "";
    const s   = (msg.sender || "") + "|" + (msg.ymd || "") + "|" + (msg.content || "") + "|" + (msg.type||"");
    let h=0; for (let i=0;i<s.length;i++) h=(h*31 + s.charCodeAt(i))|0;
    return "fx::" + rid + "::" + (msg.actorUserNo||"") + "::" + s.length + "::" + (h>>>0);
  }
  function dedupe(msg){
    const k = seenKeyOf(msg);
    if (seen.has(k)) return true;
    seen.add(k);
    if (seen.size > 800) seen = new Set(Array.from(seen).slice(-400));
    return false;
  }

  // 연결
  function ensureConnect(cb){
    if(connected && stomp){ cb&&cb(); return; }
    const sock = new SockJS(CTX + "/ws");
    stomp = Stomp.over(sock);
    stomp.debug = null;
    sock.onclose = function(){ connected=false; };
    stomp.connect({}, function(){ connected=true; cb&&cb(); }, function(){ connected=false; });
  }

  // topic 구독
  function subTopic(pharmLoginId){
    const topicId = topicIdOf(pharmLoginId);
    if(subs[topicId]) return;
    ensureConnect(function(){
      subs[topicId] = stomp.subscribe("/sub/chat/room." + topicId, function(frame){
        let msg={}; try{ msg=JSON.parse(frame.body||"{}"); }catch(e){}
        if (dedupe(msg)) return;

        const rid = (msg.roomId || topicId);
        const allForTopic = getPopupsByTopic(rid);
        const live = livePopupByTopic.get(rid) || allForTopic.find(p => p._state && p._state.isLive);

        if (msg.type === "ROOM_ENDED") {
          allForTopic.forEach(p=>{
            p._state.roomYn = 'N';
            setReadOnly(p, true);
            appendSystem(p, Number(msg.endedByUserNo||0) === Number(ADMIN_USER_NO)
              ? "채팅을 종료했습니다."
              : "상대방이 채팅을 종료했습니다.");
            scrollToBottom(p);
          });
          livePopupByTopic.delete(rid);
          refreshRight();
          scheduleLeftRefresh(300);
          return;
        }

        if (live) {
          const isMine = (String(msg.actorUserNo||"") === String(ADMIN_USER_NO))
                      || ((msg.sender||"").indexOf(ADMIN_SENDER) === 0);
          if (isMine) appendMine(live, msg.sender||ADMIN_SENDER, msg.content||"", msg.ymd||"");
          else        appendIncoming(live, msg.sender||"",        msg.content||"", msg.ymd||"");
          scrollToBottom(live);
        } else {
          refreshRight();
          scheduleLeftRefresh(300);
        }
      });
    });
  }

  // 좌측(채팅인원)
  async function refreshLeft(){
    const users = await httpGet(CTX + "/admin/chat/rooms");
    if($leftTitle) $leftTitle.textContent = "채팅인원 ("+(users.length||0)+")";
    clear($leftList);
    users.forEach(u=>{
      const row = el("span","chat_mem_con");
      row.appendChild(el("span","chat_mem_name", u.pharmName||u.pharmLoginId||""));
      row.appendChild(el("span","chat_mem_num", "채팅방 수 : " + (u.count ?? "-")));
      row.addEventListener("click", ()=> selectUser(u));
      $leftList.appendChild(row);
      subTopic(u.pharmLoginId);
    });
  }

  // 우측(진행/종료)
  async function refreshRight(){
    const active = await httpGet(CTX + "/admin/chat/rooms?status=ACTIVE");
    renderSimpleCards(active, $actList, $actTitle, "진행중인 채팅");

    const ended  = await httpGet(CTX + "/admin/chat/rooms?status=ENDED");
    state.ended.items = ended || [];
    state.ended.total = state.ended.items.length;
    renderEndedPage();

    // 열린 팝업 종료 동기화
    openPopups.forEach((p)=>{
      const rn = String(p.dataset.roomNo||"");
      const endedNow = state.ended.items.some(e => String(e.roomId) === rn);
      if (endedNow) setReadOnly(p, true);
    });
  }

  function renderSimpleCards(list, target, titleEl, baseTitle){
    clear(target);
    if(titleEl) titleEl.textContent = baseTitle + " (" + (list.length||0) + ")";
    list.forEach(it=>{
      const con = makeRoomCard(it);
      con.addEventListener("click", ()=>{
        openPopup({roomNo: it.roomId, pharmLoginId: it.pharmLoginId, pharmName: it.pharmName, roomYn: it.roomYn});
      });
      target.appendChild(con);
    });
  }

  function makeRoomCard(it){
    const con = el("span","chat_con");
    const top = el("span","chat_con_top");
    top.appendChild(el("span","chat_con_name", (it.pharmName||it.pharmLoginId||"")));
    top.appendChild(el("span","chat_con_date", it.lastTime||it.createdAt||""));
    const bot = el("span","chat_con_bottom");
    bot.appendChild(el("span","chat_con_sub", it.lastContent||""));
    con.appendChild(top); con.appendChild(bot);
    return con;
  }

  // 종료된 채팅: 페이지
  function renderEndedPage(){
    const st = state.ended;
    const totalPages = Math.max(1, Math.ceil(st.total / st.size));
    st.page = Math.min(Math.max(1, st.page), totalPages);

    if($endTitle) $endTitle.textContent = "종료된 채팅 ("+st.total+")";

    clear($endList);
    const start = (st.page-1)*st.size;
    const pageItems = st.items.slice(start, start+st.size);
    pageItems.forEach(it=>{
      const card = makeRoomCard(it);
      card.addEventListener("click", ()=>{
        openPopup({roomNo: it.roomId, pharmLoginId: it.pharmLoginId, pharmName: it.pharmName, roomYn: it.roomYn});
      });
      $endList.appendChild(card);
    });

    renderPager($endPager, st, (p)=>{ st.page = p; renderEndedPage(); });
  }

  // 가운데-왼쪽(특정 사용자 종료 목록)
  async function selectUser(u){
    if($midTitle) $midTitle.textContent = "'" + (u.pharmName||u.pharmLoginId||"") + "'님과의 채팅";

    const rooms = await httpGet(CTX + "/admin/chat/user/" + encodeURIComponent(u.pharmLoginId) + "/rooms?status=ENDED");
    state.selected.items = rooms || [];
    state.selected.total = state.selected.items.length;
    state.selected.page = 1;
    renderSelectedPage();

    subTopic(u.pharmLoginId);
  }

  function renderSelectedPage(){
    const st = state.selected;
    const totalPages = Math.max(1, Math.ceil(st.total / st.size));
    st.page = Math.min(Math.max(1, st.page), totalPages);

    clear($midList);
    const start = (st.page-1)*st.size;
    const pageItems = st.items.slice(start, start+st.size);
    pageItems.forEach(r=>{
      const con = makeRoomCard(r);
      con.querySelector(".chat_con_name").textContent =
        (r.pharmName || r.pharmLoginId || "") + (r.roomYn==='N'?' (종료)':'');
      con.addEventListener("click", ()=>{
        openPopup({roomNo: r.roomId, pharmLoginId: r.pharmLoginId, pharmName: r.pharmName, roomYn: r.roomYn});
      });
      $midList.appendChild(con);
    });

    renderPager($midPager, st, (p)=>{ st.page = p; renderSelectedPage(); });
  }

  // 페이저 span 렌더러
  function renderPager(container, st, moveTo){
    if (!container) return;
    container.innerHTML = "";

    const totalPages = Math.max(1, Math.ceil(st.total / st.size));
    st.page = Math.min(Math.max(1, st.page), totalPages);

    function addSpan(text, opts){
      const {isPrev=false, isNext=false, isCurrent=false, disabled=false, page=null} = (opts||{});
      const sp = document.createElement("span");
      sp.className = "section_page";
      if (isPrev) sp.classList.add("page_prev");
      if (isNext) sp.classList.add("page_next");
      if (isCurrent) sp.classList.add("page_on");
      if (disabled) sp.classList.add("page_off");
      sp.textContent = text;
      if (!disabled && !isCurrent && page){
        sp.style.cursor = "pointer";
        sp.addEventListener("click", ()=> moveTo(page));
      }
      container.appendChild(sp);
    }

    addSpan("이전", {isPrev:true, disabled: st.page<=1, page: st.page-1});

    const WIN = 5;
    const start = Math.max(1, Math.min(st.page - Math.floor(WIN/2), totalPages - WIN + 1));
    const end   = Math.min(totalPages, start + WIN - 1);
    for (let p = start; p <= end; p++){
      addSpan(String(p), {isCurrent: p === st.page, page: p});
    }

    addSpan("다음", {isNext:true, disabled: st.page>=totalPages, page: st.page+1});
  }

  /* ========= 다중 팝업 ========= */

  function bringToFront(p){ p.style.zIndex = (++zCounter) + ""; }

  // ✅ 종료 배너 높이까지 반영해 리스트 높이 계산
  function applyPopupBase(p){
    const title  = p.querySelector(".chat_box_title_wrap");
    const list   = p.querySelector(".chat_box_wrap");
    const footer = p.querySelector(".chat_box_send_wrap");
    const banner = p.querySelector(".chat_box_ended_banner");

    const MAX_H  = Math.min(620, window.innerHeight - 48);
    p.style.maxHeight = MAX_H + "px";

    const titleH  = title?.offsetHeight  || 44;
    const footH   = footer?.offsetHeight || 0;
    const bannerShown = !!banner && banner.style.display !== "none";
    const bannerH = bannerShown ? (banner.offsetHeight || 0) : 0;

    const avail   = Math.max(220, MAX_H - titleH - footH - bannerH);
    if (list){
      list.style.height    = avail + "px";
      list.style.overflowY = "auto";
      list.style.overflowX = "hidden";
    }

    const overlay = p.querySelector(".chat_confirm_overlay");
    if (overlay) overlay.style.setProperty("--chat-title-h", titleH + "px");
  }

  function makeDraggable(p){
    const handle = p.querySelector(".chat_box_title_wrap");
    if(!handle) return;
    let dragging=false, sx=0, sy=0, sl=0, st=0;

    function onDown(e){
      const r = p.getBoundingClientRect();
      p.style.left = r.left+"px"; p.style.top = r.top+"px";
      p.style.right=""; p.style.bottom="";
      const pt = e.touches ? e.touches[0] : e;
      dragging = true; sx=pt.clientX; sy=pt.clientY; sl=r.left; st=r.top;
      document.addEventListener("mousemove", onMove, {passive:false});
      document.addEventListener("mouseup", onUp);
      document.addEventListener("touchmove", onMove, {passive:false});
      document.addEventListener("touchend", onUp);
      bringToFront(p);
      if (e.cancelable) e.preventDefault();
    }
    function onMove(e){
      if(!dragging) return;
      const pt = e.touches ? e.touches[0] : e;
      let L = sl + (pt.clientX - sx);
      let T = st + (pt.clientY - sy);
      const w = p.offsetWidth, h = p.offsetHeight;
      if(L < 0) L = 0; if(T < 0) T = 0;
      if(L > innerWidth  - w) L = innerWidth  - w;
      if(T > innerHeight - h) T = innerHeight - h;
      p.style.left = L+"px"; p.style.top = T+"px";
      if (e.cancelable) e.preventDefault();
    }
    function onUp(){
      if(!dragging) return; dragging=false;
      document.removeEventListener("mousemove", onMove);
      document.removeEventListener("mouseup", onUp);
      document.removeEventListener("touchmove", onMove);
      document.removeEventListener("touchend", onUp);
    }

    handle.addEventListener("mousedown", onDown);
    handle.addEventListener("touchstart", onDown, {passive:false});
  }

  function setReadOnly(p, readonly){
    p._state.isEnded = !!readonly;
    p.classList.toggle("is-ended", readonly);

    const $endedBanner = p.querySelector(".chat_box_ended_banner");
    const $endedNote   = p.querySelector(".chat_box_ended_note");
    const $ta          = p.querySelector(".chat_box_send_input textarea");
    const $btnSend     = p.querySelector(".chat_box_send_btn1");
    const $btnEnd      = p.querySelector(".chat_box_send_btn_end");

    if ($endedBanner) $endedBanner.style.display = readonly ? "block" : "none";
    if ($endedNote)   $endedNote.style.display   = readonly ? "block" : "none";

    if ($ta){
      $ta.disabled = readonly;
      if (!readonly) { $ta.placeholder = "메시지 입력"; }
      if (readonly)  { $ta.value = ""; $ta.blur(); }
    }
    if ($btnSend) $btnSend.classList.toggle("disabled", readonly);
    if ($btnEnd ) $btnEnd .classList.toggle("disabled", readonly);

    // ✅ 배너/푸터 표시 상태가 확정된 후 높이 재계산
    applyPopupBase(p);
  }

  function appendSystem(p, text){
    const $wrap = p.querySelector(".chat_box_wrap");
    const box = el("span","chat_box chat_box_center");
    const nm  = el("span","chat_box_name","");
    const cont= el("span","chat_box_container");
    const row = el("span","chat_box_con"); row.appendChild(el("span",null,text||""));
    cont.appendChild(row); box.appendChild(nm); box.appendChild(cont);
    $wrap.appendChild(box);
  }
  function appendIncoming(p, name,text,ymd){
    const $wrap = p.querySelector(".chat_box_wrap");
    const box = el("span","chat_box chat_box_left");
    const wrap= el("span","chat_wrap");
    const nm  = el("span","chat_box_name", (name||"상대") + (ymd? " · "+ymd : ""));
    const cont= el("span","chat_box_container");
    const row = el("span","chat_box_con"); row.appendChild(el("span",null,text||""));
    wrap.appendChild(nm); cont.appendChild(row); wrap.appendChild(cont);
    box.appendChild(wrap); $wrap.appendChild(box);
  }
  function appendMine(p, name,text,ymd){
    const $wrap = p.querySelector(".chat_box_wrap");
    const box = el("span","chat_box chat_box_right");
    const nm  = el("span","chat_box_name", (name||ADMIN_SENDER) + (ymd? " · "+ymd : ""));
    const cont= el("span","chat_box_container");
    const row = el("span","chat_box_con"); row.appendChild(el("span",null,text||""));
    box.appendChild(nm); cont.appendChild(row); box.appendChild(cont);
    $wrap.appendChild(box);
  }
  function scrollToBottom(p){
    const $wrap = p.querySelector(".chat_box_wrap");
    $wrap.scrollTop = $wrap.scrollHeight;
  }

  async function loadHistory(p){
    const roomNo = p.dataset.roomNo;
    if(!roomNo) return;
    const data = await httpGet(CTX + "/admin/chat/room/" + roomNo + "/messages?page=1&size=50");
    const items = (data.items||[]).slice().reverse();
    const $wrap = p.querySelector(".chat_box_wrap");
    $wrap.innerHTML = "";
    items.forEach(m=>{
      const sender = (m.senderName||"");
      const mine =
        String(m.actorUserNo||"") === String(ADMIN_USER_NO) ||
        sender === ADMIN_NAME || sender === ADMIN_SENDER || sender.startsWith(ADMIN_SENDER);
      if(mine) appendMine(p, sender||ADMIN_SENDER, m.content, m.ymd);
      else     appendIncoming(p, sender||"",         m.content, m.ymd);
      seen.add(seenKeyOf({
        id: m.id, roomId: p.dataset.topicId,
        actorUserNo: m.actorUserNo, sender: sender, ymd: m.ymd, content: m.content
      }));
    });
    if (data.roomYn === 'N') { p._state.roomYn = 'N'; setReadOnly(p, true); }
    scrollToBottom(p);
  }

  // 팝업 클론 (숨김 DIV에서 복제)
  function clonePopupNode(){
    return $tpl.cloneNode(true);
  }

  // 팝업 열기
  function openPopup(info){
    const loginId = info.pharmLoginId || info.pharmacistLoginId || info.loginId || info.userLoginId;
    const topicId = topicIdOf(loginId);
    const key = popupKey(topicId, info.roomNo);

    let p = openPopups.get(key);
    if (!p){
      p = clonePopupNode();
      p.style.display = "block";
      p.dataset.topicId = topicId;
      p.dataset.roomNo  = info.roomNo;
      p.dataset.pharmId = loginId;
      p._state = {
        isEnded: (info.roomYn === 'N'),
        roomYn:  (info.roomYn || 'Y'),
        pharmName: (info.pharmName || loginId),
        isLive: false
      };

      p.querySelector(".chat_box_title").textContent = (info.pharmName||loginId||"") + "님과의 채팅";

      const idx = openPopups.size;
      p.style.right = (24 + (idx%5)*20) + "px";
      p.style.bottom= (24 + (idx%5)*20) + "px";

      $layer.appendChild(p);
      bringToFront(p);
      makeDraggable(p);
      applyPopupBase(p);

      // 닫기
      const $btnClose = p.querySelector(".chat_end");
      $btnClose.addEventListener("click", ()=>{
        if (p._state.isLive) livePopupByTopic.delete(p.dataset.topicId);
        openPopups.delete(key);
        p.remove();
      });

      // 전송
      const $btnSend  = p.querySelector(".chat_box_send_btn1");
      const $ta       = p.querySelector(".chat_box_send_input textarea");
      function send(){
        if(p._state.isEnded) return;
        const text = ($ta.value||"").trim();
        if(!text) return;
        ensureConnect(function(){
          stomp.send("/pub/chat/message", {}, JSON.stringify({
            roomId: topicId,
            actorUserNo: ADMIN_USER_NO,
            sender: ADMIN_SENDER,
            content: text
          }));
          scheduleLeftRefresh(300);
          refreshRight();
        });
        $ta.value=""; $ta.focus();
      }
      $btnSend.addEventListener("click", send);
      $ta.addEventListener("keydown", e=>{ if(e.key==="Enter" && !e.shiftKey){ e.preventDefault(); send(); }});

      // 종료 확인 오버레이
      const $btnEnd = p.querySelector(".chat_box_send_btn_end");
      const $ov     = p.querySelector(".chat_confirm_overlay");
      const $no     = p.querySelector(".btn_no");
      const $yes    = p.querySelector(".btn_yes");
      function openConfirm(){
        const th = (p.querySelector(".chat_box_title_wrap")?.offsetHeight || 44);
        $ov.style.setProperty("--chat-title-h", th+"px");
        $ov.style.display = "flex";
        bringToFront(p);
      }
      function closeConfirm(){ $ov.style.display = "none"; }
      $no.addEventListener("click", closeConfirm);
      $yes.addEventListener("click", async ()=>{
        try{
          await httpPost(CTX + "/admin/chat/room/" + p.dataset.roomNo + "/end");
          p._state.roomYn = 'N';
          setReadOnly(p, true);
          if (p._state.isLive) livePopupByTopic.delete(p.dataset.topicId);
          closeConfirm();
          await refreshRight();
          scheduleLeftRefresh(300);
        }catch(e){ console.warn(e); }
      });
      $btnEnd.addEventListener("click", ()=>{ if(!p._state.isEnded) openConfirm(); });

      // 종료 상태/UI 반영
      setReadOnly(p, info.roomYn === 'N');

      // 라이브 지정
      if (info.roomYn !== 'N'){
        getPopupsByTopic(topicId).forEach(x=> x._state.isLive=false);
        p._state.isLive = true;
        livePopupByTopic.set(topicId, p);
      }

      openPopups.set(key, p);
      subTopic(loginId);
      loadHistory(p);

    } else {
      bringToFront(p);
      applyPopupBase(p);
      loadHistory(p);
    }
  }

  // 좌측/우측 카드 클릭 시 openPopup 연결은 각 render* 함수에서 처리됨

  // 유틸
  function el(t,c,tx){const e=document.createElement(t); if(c) e.className=c; if(tx!=null) e.textContent=tx; return e;}
  function clear(n){while(n&&n.firstChild)n.removeChild(n.firstChild);}

  // 초기화
  window.addEventListener("resize", ()=>{
    openPopups.forEach(applyPopupBase);
  });

  document.addEventListener("DOMContentLoaded", async function(){
    try{
      await refreshLeft();
      await refreshRight();
      setInterval(refreshRight, 5000);
      setInterval(refreshLeft , 5000);
    }catch(e){ console.warn(e); }
  });
})();
</script>

</html>
