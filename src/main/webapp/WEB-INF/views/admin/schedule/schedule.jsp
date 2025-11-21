<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

  <!-- head태그 -->
  <%@include file="/WEB-INF/views/adminModule/head.jsp" %>

<body>
  <span class="wrap">
    <!-- menu(header) -->
    <%@include file="/WEB-INF/views/adminModule/header.jsp" %>

    <style>
      .schedule_wrap{width:100%;display:block;float:left;height:calc(100vh - 180px);position:relative;}
      .fc .fc-view-harness{height:670px;}

      /* 날짜 셀 자체에서 넘치면 자르기 */
      .fc .fc-daygrid-day-frame { overflow:hidden; }

      /* ── 바(멀티데이/하루) 이벤트 말줄임 '강제' 패치 ───────────────── */
      .fc .fc-daygrid-day-events { overflow:hidden; }

      .fc .fc-daygrid-event-harness,
      .fc .fc-daygrid-event-harness > a,
      .fc .fc-daygrid-event-harness .fc-event,
      .fc .fc-daygrid-event-harness .fc-event-main,
      .fc .fc-daygrid-event-harness .fc-event-main-frame,
      .fc .fc-daygrid-event-harness .fc-event-time,
      .fc .fc-daygrid-event-harness .fc-event-title {
        min-width:0 !important;
        max-width:100% !important;
        overflow:hidden !important;
        text-overflow:ellipsis !important;
        white-space:nowrap !important;
        display:block;
      }

      /* 바 이벤트 좌우 패딩 과하면 조금 줄이기(선택) */
      .fc .fc-daygrid-block-event .fc-event-main-frame { padding-right:4px; }

      /* =========================
         넘침 텍스트 슬라이드(마키)
         - 기본은 말줄임
         - 마우스 올리면 좌→우 슬라이드
         ========================= */
      .fcx-marquee-wrap{position:relative; overflow:hidden; width:100%;}
      .fcx-marquee{display:inline-block; white-space:nowrap; will-change:transform; animation:none;}
      .fcx-scroll:hover .fcx-marquee{animation:fcx-marquee 8s linear infinite;} /* 호버 시 슬라이드 */

      @keyframes fcx-marquee{
        from{ transform: translateX(0); }
        to  { transform: translateX(calc(-100% - 24px)); } /* 한 번 분량 + 여백 만큼 이동 */
      }

      /* 호버 전 기본 말줄임(안전) */
      .fc .fc-event-title,
      .fc .fc-event-title-container,
      .fc .fc-event-main{
        overflow:hidden; text-overflow:ellipsis; white-space:nowrap; min-width:0;
      }
    </style>

    <span class="section_wrap">
      <span class="section_title_wrap">
        <span class="section_title">일정관리</span>
      </span>

      <span class="schedule_wrap">
        <button id="openAddBtn" class="sch_btn">일정 등록</button>
        <div id="calendar"></div>
      </span>
    </span>
  </span>

  <!-- 일정 등록 모달 -->
  <div id="modalOverlay" class="overlay hidden" aria-hidden="true">
    <div class="modal" role="dialog" aria-modal="true" aria-labelledby="modalTitle">
      <div class="modal-header" id="modalTitle">일정 등록</div>

      <form id="eventForm">
        <div class="modal-body">
          <!-- 제목 -->
          <div class="field">
            <label class="label" for="titleInput">제목</label>
            <input id="titleInput" class="input" type="text" placeholder="예: 팀 미팅" required />
          </div>

          <!-- 내용 -->
          <div class="field">
            <label class="label" for="contentInput">내용</label>
            <textarea id="contentInput" class="input" rows="4" placeholder="메모/세부내용(선택)"></textarea>
          </div>

          <!-- 기간 -->
          <div class="field" style="display:flex; gap:8px; align-items:center;">
            <div style="flex:1;">
              <label class="label" for="startInput">시작일</label>
              <input id="startInput" class="date-input" type="date" required />
            </div>
            <div style="flex:1;">
              <label class="label" for="endInput">종료일</label>
              <input id="endInput" class="date-input" type="date" required />
            </div>
          </div>

          <!-- 색상(팔레트 스와치) -->
          <div class="field">
            <label class="label">배경색</label>
            <div id="colorPalette" style="display:flex; gap:8px;">
              <!-- 스와치 버튼들 (data-color 로 색 저장) -->
              <button type="button" class="swatch" data-color="#183152" aria-label="Deep Navy"></button>
              <button type="button" class="swatch" data-color="#6D5B98" aria-label="Plum"></button>
              <button type="button" class="swatch" data-color="#4B4FA0" aria-label="Indigo"></button>
              <button type="button" class="swatch" data-color="#5A6B7A" aria-label="Steel"></button>
              <button type="button" class="swatch" data-color="#3E78B2" aria-label="Ice Blue"></button>
            </div>
            <!-- 실제 선택값을 담는 인풋 -->
            <input id="colorInput" type="hidden" value="#6D5B98" />
          </div>
        </div>

        <div class="modal-footer">
          <button type="button" id="cancelBtn" class="btn btn-ghost">취소</button>
          <button type="button" id="deleteBtn" class="btn btn-danger hidden">삭제</button>
          <button type="submit" id="submitBtn" class="btn btn-primary">추가</button>
        </div>
      </form>
    </div>
  </div>

</body>

<!-- FullCalendar v6 standard bundle (includes daygrid/timegrid/list/interaction) -->
<script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.19/index.global.min.js"></script>
<!-- 모든 로케일 (한국어 포함) -->
<script src="https://cdn.jsdelivr.net/npm/@fullcalendar/core@6.1.19/locales-all.global.min.js"></script>

<script>
document.addEventListener('DOMContentLoaded', function () {
  var calendarEl  = document.getElementById('calendar');

  // 모달 & 폼
  var modalOverlay = document.getElementById('modalOverlay');
  var openAddBtn   = document.getElementById('openAddBtn');
  var cancelBtn    = document.getElementById('cancelBtn');
  var eventForm    = document.getElementById('eventForm');
  var submitBtn    = document.getElementById('submitBtn');
  var deleteBtn    = document.getElementById('deleteBtn');

  // 폼 필드
  var titleInput   = document.getElementById('titleInput');
  var contentInput = document.getElementById('contentInput');
  var startInput   = document.getElementById('startInput');
  var endInput     = document.getElementById('endInput');
  var colorInput   = document.getElementById('colorInput');
  var paletteWrap  = document.getElementById('colorPalette');

  var isEdit = false;
  var editingEvent = null;

  function ymd(d){ return d.getFullYear()+'-'+String(d.getMonth()+1).padStart(2,'0')+'-'+String(d.getDate()).padStart(2,'0'); }
  function plusDays(d,n){ var x=new Date(d); x.setDate(x.getDate()+n); return x; }
  function selectSwatchByColor(hex){
    if(!paletteWrap) return;
    paletteWrap.querySelectorAll('.swatch').forEach(btn=>{
      btn.classList.toggle('selected', (btn.getAttribute('data-color')||'').toUpperCase()===(hex||'').toUpperCase());
    });
  }

  // 팔레트
  if (paletteWrap){
    paletteWrap.addEventListener('click', e=>{
      if(e.target.classList.contains('swatch')){
        colorInput.value = e.target.getAttribute('data-color');
        selectSwatchByColor(colorInput.value);
      }
    });
  }

  // 모달
  function openModalForAdd(dateStr){
    isEdit=false; editingEvent=null;
    document.getElementById('modalTitle').textContent='일정 등록';
    submitBtn.textContent='추가'; deleteBtn.classList.add('hidden');

    var today=dateStr||ymd(new Date());
    titleInput.value=''; contentInput.value='';
    startInput.value=today; endInput.value=today;
    colorInput.value=colorInput.value||'#6D5B98'; selectSwatchByColor(colorInput.value);

    modalOverlay.classList.remove('hidden'); modalOverlay.setAttribute('aria-hidden','false'); titleInput.focus();
  }
  function openModalForEdit(event){
    isEdit=true; editingEvent=event;
    document.getElementById('modalTitle').textContent='일정 수정';
    submitBtn.textContent='수정'; deleteBtn.classList.remove('hidden');

    titleInput.value   = event.title || '';
    contentInput.value = (event.extendedProps && event.extendedProps.content) || '';

    var s = event.start ? ymd(event.start) : ymd(new Date());
    var e = event.end   ? ymd(plusDays(event.end,-1)) : s; // 배타 end 보정
    startInput.value=s; endInput.value=e;

    var currentColor = (event.extendedProps && event.extendedProps.color) || event.color || '#6D5B98';
    colorInput.value=currentColor; selectSwatchByColor(currentColor);

    modalOverlay.classList.remove('hidden'); modalOverlay.setAttribute('aria-hidden','false'); titleInput.focus();
  }
  function closeModal(){ modalOverlay.classList.add('hidden'); modalOverlay.setAttribute('aria-hidden','true'); isEdit=false; editingEvent=null; }
  document.addEventListener('keydown', e=>{ if(e.key==='Escape' && !modalOverlay.classList.contains('hidden')) closeModal(); });
  modalOverlay.addEventListener('click', e=>{ if(e.target===modalOverlay) closeModal(); });

  // 캘린더
  var calendar = new FullCalendar.Calendar(calendarEl, {
    initialView: 'dayGridMonth',
    locale: 'ko',
    timeZone: 'local',
    headerToolbar: { left: 'prev,next today', center: 'title', right: '' },
	
    height: 'auto',
    contentHeight: 'auto',
    expandRows: false,

    /* ★ 핵심: 모든 이벤트를 '바(막대)'로 렌더링 (하루짜리도 점이 아니라 막대) */
    eventDisplay: 'block',
    displayEventTime: false,

    // 바 이벤트가 셀 밖으로 안 튀게 한 번 더 보강 + 넘치면 슬라이드 구조로 랩핑
    eventDidMount: function(info){
      const titleEl =
        info.el.querySelector('.fc-event-title') ||
        info.el.querySelector('.fc-event-main');

      // 기본 말줄임/오버플로우 보강
      const targets = [
        '.fc-event-main',
        '.fc-event-main-frame',
        '.fc-event-title-container',
        '.fc-event-time',
        '.fc-event-title'
      ];
      targets.forEach(sel => {
        const el = info.el.querySelector(sel);
        if (el) {
          el.style.whiteSpace   = 'nowrap';
          el.style.overflow     = 'hidden';
          el.style.textOverflow = 'ellipsis';
          el.style.minWidth     = '0';
          el.style.maxWidth     = '100%';
          el.style.display      = 'block';
        }
      });

      if(!titleEl) return;

      const raw = (titleEl.textContent || '').trim();
      if(!raw) return;

      // 래핑(마키) 구성: wrap → marquee → (txt ×2)
      titleEl.textContent = '';
      const wrap = document.createElement('div');
      wrap.className = 'fcx-marquee-wrap';
      const inner = document.createElement('div');
      inner.className = 'fcx-marquee';

      const spanA = document.createElement('span');
      spanA.textContent = raw + '   ';
      const spanB = document.createElement('span');
      spanB.textContent = raw + '   ';

      inner.append(spanA, spanB);
      wrap.appendChild(inner);
      titleEl.appendChild(wrap);

      // 진짜 넘칠 때만 슬라이드 활성
      requestAnimationFrame(() => {
        const container = info.el.querySelector('.fc-event-main-frame') || titleEl;
        const cw = container.getBoundingClientRect().width;
        const tw = spanA.getBoundingClientRect().width;
        if (tw > cw) {
          info.el.classList.add('fcx-scroll'); // .fcx-scroll:hover 에서 애니메이션 재생
        }
      });
    },

    
  });

  calendar.render();

  // 버튼
  openAddBtn.addEventListener('click', ()=>openModalForAdd(null));
  cancelBtn.addEventListener('click', ()=>closeModal());

  // 저장(추가/수정)
  eventForm.addEventListener('submit', function(e){
    e.preventDefault();
    var title=titleInput.value.trim();
    var content=contentInput.value.trim();
    var startV=startInput.value;
    var endV=endInput.value;
    var color=colorInput.value || '#6D5B98';
    if(!title||!startV||!endV) return;

    var sDate=new Date(startV+'T00:00:00');
    var eDate=new Date(endV+'T00:00:00');
    if(eDate<sDate){ var t=sDate; sDate=eDate; eDate=t; startV=ymd(sDate); endV=ymd(eDate); }
    var fcEndISO = ymd(plusDays(eDate,1)); // 배타 end

    if(isEdit && editingEvent){
      editingEvent.setProp('title', title);
      editingEvent.setAllDay(true);
      editingEvent.setStart(startV);
      editingEvent.setEnd(fcEndISO);
      editingEvent.setProp('color', color);
      editingEvent.setProp('textColor', '#ffffff');
      editingEvent.setExtendedProp('content', content);
      editingEvent.setExtendedProp('color', color);
    } else {
      calendar.addEvent({
        title:title,
        start:startV,
        end:fcEndISO,
        allDay:true,
        color:color,
        textColor:'#ffffff',
        extendedProps:{ content:content, color:color }
      });
    }
    closeModal();
  });

  // 삭제
  deleteBtn.addEventListener('click', function(){
    if(!editingEvent) return;
    if(confirm('이 일정을 삭제할까요?')){
      editingEvent.remove();
      closeModal();
    }
  });
});
</script>
</html>
