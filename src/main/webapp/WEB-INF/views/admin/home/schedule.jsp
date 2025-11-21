<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Calendar Minimal</title>

<!-- FullCalendar -->
<script
	src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.19/index.global.min.js"></script>
<script
	src="https://cdn.jsdelivr.net/npm/@fullcalendar/core@6.1.19/locales-all.global.min.js"></script>

<!-- Spring Security CSRF -->
<meta name="_csrf" content="${_csrf.token}" />
<meta name="_csrf_header" content="${_csrf.headerName}" />

<style>
.hidden {
	display: none !important
}

#modalOverlay {
	position: fixed;
	inset: 0;
	background: rgba(0, 0, 0, .35);
	display: none;
	align-items: center;
	justify-content: center;
	z-index: 99999
}

.fc-daygrid-event .fc-event-time {

	display: inline !important;
	font-weight: 600;
	margin-right: 4px;
}

.fc-daygrid-event-dot {
	display: inline-block !important;
}

.fc-list-event-title .ty-badge {
	display: inline-block;
	margin-left: 6px;
	padding: 1px 6px;
	border-radius: 999px;
	font-size: 12px;
	line-height: 18px;
	background: #efefef;
}

.fc-list-event-title .desc {
	margin-top: 2px;
	font-size: 12px;
	color: #555;
	white-space: pre-line;
}

#modalOverlay.show {
	display: flex
}
</style>
</head>
<body>
	<!-- <span class="home_bottom_calendar_wrap">
		<button id="openAddBtn" class="sch_btn" style="height: 31px;">일정 등록</button>
		<div id="calendar"></div>
	</span> -->
	 <div class="home_bottom_calendar_wrap">
    <div id="calendar"></div>
    </div>

	<!-- 모달(폼) -->
	<div id="modalOverlay" class="hidden" aria-hidden="true">
		<div class="modal" role="dialog" aria-modal="true"
			aria-labelledby="modalTitle"
			style="background: #fff; width: 420px; border-radius: 10px; padding: 16px;">
			<div id="modalTitle" style="font-weight: 700; margin-bottom: 8px;">일정
				등록</div>
			<form id="eventForm">
				<input id="titleInput" type="text" placeholder="제목" required
					style="width: 100%; margin: 6px 0;">
				<textarea id="contentInput" rows="3" placeholder="내용"
					style="width: 100%; margin: 6px 0;"></textarea>

				<div style="display: flex; gap: 8px; margin: 6px 0;">
					<div style="flex: 1;">
						<input id="startInput" type="date" required style="width: 100%;">
						<input id="startTimeInput" type="time" step="300" value="09:00"
							required style="width: 100%; margin-top: 4px;">
					</div>
					<div style="flex: 1;">
						<input id="endInput" type="date" required style="width: 100%;">
						<input id="endTimeInput" type="time" step="300" value="10:00"
							required style="width: 100%; margin-top: 4px;">
					</div>
				</div>

				<input id="colorInput" type="color" value="#6D5B98"
					style="width: 42px; height: 28px; border: 0; padding: 0; margin: 6px 0;">
				<div
					style="margin: 6px 0; display: flex; gap: 14px; align-items: center;">
					<span style="font-weight: 600;">공개범위</span> <label><input
						type="radio" name="schdulTy" value="개인" checked> 개인</label> <label><input
						type="radio" name="schdulTy" value="전체"> 전체</label>
				</div>
				<div
					style="display: flex; gap: 8px; justify-content: flex-end; margin-top: 10px;">
					<button type="button" id="cancelBtn">취소</button>
					<button type="button" id="deleteBtn" class="hidden">삭제</button>
					<button type="submit" id="submitBtn">추가</button>
				</div>
			</form>
		</div>
	</div>

	<script>
document.addEventListener('DOMContentLoaded', function () {
  var CTX   = '<%=request.getContextPath()%>';

  //헤더
  var JSON_HEADERS = { 'Content-Type':'application/json',"${_csrf.headerName}": "${_csrf.token}" };

  // Dom 변수들
  var calendarEl   = document.getElementById('calendar');
  var modalOverlay = document.getElementById('modalOverlay');
  //var openAddBtn   = document.getElementById('openAddBtn');
  var cancelBtn    = document.getElementById('cancelBtn');
  var deleteBtn    = document.getElementById('deleteBtn');
  var eventForm    = document.getElementById('eventForm');
  var submitBtn    = document.getElementById('submitBtn');

  var titleInput      = document.getElementById('titleInput');
  var contentInput    = document.getElementById('contentInput');
  var startInput      = document.getElementById('startInput');
  var endInput        = document.getElementById('endInput');
  var startTimeInput  = document.getElementById('startTimeInput');
  var endTimeInput    = document.getElementById('endTimeInput');
  var colorInput      = document.getElementById('colorInput');
  var typeRadios = document.querySelectorAll('input[name="schdulTy"]');

  function getTypeValue(){
    for (var r of typeRadios) if (r.checked) return r.value;
    return '개인';
  }
  function setTypeValue(val){
    var v = (val==='전체') ? '전체' : '개인';
    var el = document.querySelector('input[name="schdulTy"][value="'+v+'"]');
    if (el) el.checked = true;
  }

  // 상태
  var isEdit = false, editingEvent = null;

  // ===== 유틸 =====
  function pad2(n){ n=String(n); return n.length<2 ? ('0'+n) : n; }  // 6 -> 06으로 변환
  function ymd(d){ 
    return d.getFullYear()+'-'+pad2(d.getMonth()+1)+'-'+pad2(d.getDate()); 
  } // date를 00-00-00 변환
  function plusDaysStr(dateStr, n){
    var p = dateStr.split('-'); // - 기준으로 짤라줌
    var d = new Date(parseInt(p[0],10), parseInt(p[1],10)-1, parseInt(p[2],10)); // p1은 0 부터 시작
    d.setDate(d.getDate()+n);
    return ymd(d);
  }
  function toISO(dateStr, timeStr){ return dateStr + 'T' + (timeStr || '00:00') + ':00'; } // 저장할려고 바꿔주는거

  // ===== 모달 show/hide =====
  function showModal(){ 
    modalOverlay.classList.remove('hidden'); 
    modalOverlay.classList.add('show'); 
    modalOverlay.setAttribute('aria-hidden','false'); 
  } // 모달 보여주는거임
  function hideModal(){ 
    modalOverlay.classList.remove('show'); 
    modalOverlay.classList.add('hidden'); 
    modalOverlay.setAttribute('aria-hidden','true'); 
    eventForm.reset(); 
  } // 모달 숨기는거임

  function openModalForAdd(dateStr){
    isEdit=false; editingEvent=null;
    document.getElementById('modalTitle').textContent='일정 등록';
    submitBtn.textContent='추가';
    deleteBtn.classList.add('hidden');

    var d = dateStr || ymd(new Date());
    titleInput.value=''; contentInput.value='';
    startInput.value=d;  endInput.value=d;
    startTimeInput.value='00:00'; endTimeInput.value='00:00';
    colorInput.value='#6D5B98';
    setTypeValue('개인');
    showModal();
  } // 일정 등록할 때 뜨는 모달 설정

  function openModalForEdit(ev){
    isEdit=true; editingEvent=ev;
    document.getElementById('modalTitle').textContent='일정 수정';
    submitBtn.textContent='수정';
    deleteBtn.classList.remove('hidden');

    var s = ev.start || new Date();
    var e = ev.end   || s;

    titleInput.value      = ev.title || '';
    contentInput.value    = ev.extendedProps?.content || '';
    startInput.value      = ymd(s);
    endInput.value        = ymd(new Date(e.getTime())); 
    startTimeInput.value  = pad2(s.getHours())+':'+pad2(s.getMinutes());
    endTimeInput.value    = pad2(e.getHours())+':'+pad2(e.getMinutes());
    colorInput.value      = ev.backgroundColor || ev.extendedProps?.color || ev.color || '#6D5B98';
    setTypeValue(ev.extendedProps?.schdulTy || '개인');

    showModal();
  } // 수정할 때 뜨는 모달

  // 오버레이/ESC/취소
  modalOverlay.addEventListener('click', function(e){ if(e.target===modalOverlay) hideModal(); });
  document.addEventListener('keydown', function(e){ if(e.key==='Escape') hideModal(); });
  cancelBtn.addEventListener('click', hideModal);
  function esc(s){ return (s??'').replace(/[&<>"']/g, m => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[m])); }  //HTML 특수문자 이스케이프 함수 

  // ===== 캘린더 =====

  // ▶ 현재 페이지가 메인인지 판별해서 '메인' 버튼 노출 제어
  const path = location.pathname;
  const onHome =
    path === (CTX + '/admin/home') ||
    path === (CTX + '/admin/home/');

  // ▶ 오른쪽 버튼 배열을 동적으로 구성
  const rightBtns = ['today', 'dayGridMonth'];
  if (!onHome) rightBtns.push('goHome'); // 메인이 아닐 때만 메인 버튼 표시
  rightBtns.push('addEvent');            // 일정 등록 버튼은 항상 표시 (원하면 조건부로 바꿔도 됨)

  var calendar = new FullCalendar.Calendar(calendarEl, {
    initialView: 'dayGridMonth',
    locale: 'ko',
    timeZone: 'local',
    height: 'auto',
    contentHeight: 'auto',
    displayEventTime: true,
    editable: true,
    dayMaxEvents: 3, 
    eventTimeFormat: { hour: '2-digit', minute: '2-digit', hour12: false },

    /*  customButtons: {
      backToMonth: { text: '월간', click: function(){ calendar.changeView('dayGridMonth'); } }
    },
    headerToolbar: { left: 'prev,next today backToMonth', center: 'title', right: 'listDay' },
    */

    buttonText: { today: '오늘', month: '월간' },   // 버튼 한글
    customButtons: {
      addEvent: { text: '일정 등록', click: function(){ openModalForAdd(null); } },
      goHome:   { text: '메인',     click: function(){ location.href = CTX + '/admin/home'; } }
    },
    // 〈 ◀ ▶ 〉  가운데 제목, 오른쪽에 오늘/월간/(메인)/일정등록 — 두 번째 스샷 레이아웃
    headerToolbar: { left: 'prev,next', center: 'title', right: rightBtns.join(' ') },

    // 서버 이벤트
    events: CTX + '/admin/schedule/list',

    eventContent: function(arg){
      const ty   = (arg.event.extendedProps && arg.event.extendedProps.schdulTy) || '개인';
      const desc = (arg.event.extendedProps && arg.event.extendedProps.content) || '';

      //list 붙은 listday는 상세정보
      if (arg.view.type.startsWith('list')) {
        const wrapper = document.createElement('div');

        const line1 = document.createElement('div');
        const titleSpan = document.createElement('span');
        titleSpan.textContent = arg.event.title || '';

        const badge = document.createElement('span');
        badge.className = 'ty-badge';
        badge.textContent = ty;

        line1.append(titleSpan, badge);
        wrapper.appendChild(line1);

        if (desc) {
          const line2 = document.createElement('div');
          line2.className = 'desc';
          line2.textContent = desc;
          wrapper.appendChild(line2);
        }
        return { domNodes: [wrapper] };
      }

      //월간은 그대로
      const box = document.createElement('div');
      const dot = document.createElement('span');
      dot.className = 'fc-daygrid-event-dot';
      box.appendChild(dot);
      
      const evColor = arg.event.backgroundColor || arg.event.extendedProps?.color || arg.event.color;
      if (evColor) {
        dot.style.borderColor = evColor;
        dot.style.backgroundColor = evColor;
      }
      box.appendChild(dot);

      const timePart = arg.timeText ? arg.timeText + ' ' : '';
      const title = document.createElement('span');
      title.textContent = timePart + (arg.event.title || '');

      const badge = document.createElement('small');
      badge.style.marginLeft = '4px';
      badge.style.opacity = '0.7';

      box.append(title, badge);

      // 공간이 좁으니 내용은 툴팁으로
      if (desc) box.title = desc;

      return { domNodes: [box] };
    },

    // 날짜 클릭 → '날짜 상세보기'로 (listDay) 전환
    dateClick: function(info){ calendar.changeView('listDay', info.dateStr); },

    // 이벤트 클릭 → 수정 모달
    eventClick: function(info){
      info.jsEvent?.preventDefault();
      openModalForEdit(info.event);
    }
  });

  calendar.render();

  // “일정 등록” 버튼 → 오늘 날짜로 빈 모달
  /*  openAddBtn.addEventListener('click', function(){ openModalForAdd(null); });
  */
  /* 
  if (openAddBtn) {
    openAddBtn.addEventListener('click', function(){ openModalForAdd(null); });
  } 
  */

  // ===== 저장(등록/수정) =====
  eventForm.addEventListener('submit', function(e){
    e.preventDefault();

    var title   = titleInput.value.trim();
    var content = contentInput.value.trim();
    var color   = colorInput.value || '#6D5B98';
    var sD = startInput.value, eD = endInput.value;
    var sT = startTimeInput.value || '00:00';
    var eT = endTimeInput.value   || '00:00';

    if(!title || !sD || !eD){ alert('제목/시작일/종료일을 입력하세요.'); return; }

    var startISO = toISO(sD, sT);
    var endISO   = toISO(eD, eT); //풀캘린더 때문에 종료일 +1

    var payload = { title: title, 
      start: startISO, 
      end: endISO, 
      color: color, 
      content: content,
      schdulTy: getTypeValue()
    };

    var url    = isEdit && editingEvent ? (CTX + '/admin/calendar/events/' + editingEvent.id) : (CTX + '/admin/calendar/events');  //추가 수정 둘 다 처리할려고 삼항
    var method = isEdit && editingEvent ? 'PUT' : 'POST';//그거때문에 put, post 달라짐
    console.log(url);
    fetch(url, {
      method: method,
      headers : JSON_HEADERS,
      credentials: 'same-origin',
      body: JSON.stringify(payload)
    })
    .then(function(res){
      console.log(res);
      if(!res.ok) return res.text().then(function(t){ throw new Error('HTTP '+res.status+' '+t); });
      return res.json();
    })
    .then(function(saved){
      hideModal();
      isEdit = false; editingEvent = null;
      calendar.refetchEvents();
    })
    .catch(function(err){
      console.error(err);
      alert('저장 실패: ' + err.message);
    });
  });

  // ===== 삭제 =====
  deleteBtn.addEventListener('click', function(){
    if(!editingEvent) return;
    if(!confirm('이 일정을 삭제할까요?')) return;

    fetch(CTX + '/admin/calendar/events/' + editingEvent.id, {
      method: 'DELETE',
      headers: JSON_HEADERS,
      credentials: 'same-origin'
    })
    .then(function(res){
      if (!(res.ok || res.status===204)) return res.text().then(function(t){ throw new Error('HTTP '+res.status+' '+t); });
      editingEvent.remove();
      hideModal();
    })
    .catch(function(err){
      console.error(err);
      alert('삭제 실패: ' + err.message);
    });
  });
});
</script>

<!-- 401 디버그 스니펫 -->
<script>
(function(){
  const orig = window.fetch;
  window.fetch = async function(url, opts){
    const res = await orig(url, opts);
    if (!res.ok && res.status === 401){
      console.error("[401]", url, opts || {});
      try {
        const txt = await res.clone().text();
        console.error("[401-body]", txt);
      } catch(e) { console.error("[401-body-read-failed]", e); }
    }
    return res;
  };
})();
</script>

</body>
</html>
