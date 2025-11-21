<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>

<!DOCTYPE html>
<html>
  <%@include file="/WEB-INF/views/pharmModule/head.jsp" %>

<body>
  <span class="wrap">
    <%@include file="/WEB-INF/views/pharmModule/header.jsp" %>

    <span class="bottom_wrap">
      <span class="my_store_wrap">
        <span class="my_store_inner">

          <span class="my_store_top">
            <span class="sub_title">내 약국</span>
            <span class="my_store_onoff_wrap">
              <span class="my_store_onoff_name">지도</span>
              <span class="my_store_toggle">
                <input type="checkbox" id="my_storeSwitch" checked>
                <label for="my_storeSwitch"></label>
              </span>
            </span>
          </span>

          <style>
              .my_store_wrap{height: unset;}
              .my_store_container{width: 100%; display: inline-block; float: left;}
              .my_store_con{width: 100%; display: inline-block; float: left; margin-bottom: 15px;}
              .my_store_con:last-child{margin-bottom: 0;}
              .my_store_name{width: 100%; display: inline-block; float: left; margin-bottom: 5px; font-size: 1em; font-weight: 600;}
              .my_store_input{width: 100%; display: inline-block; float: left;}
              .my_store_input input{width: 100%; display: inline-block; float: left; height: 40px; border: 1px solid #ddd; border-radius: 5px; padding: 0 10px; font-size: 1em; font-weight: 600;}
              .my_store_btn_third_wrap{width: 100%; display: inline-block; float: left; margin-top: 5px;}
              .my_store_btn_third_wrap .my_store_btn{width: calc(33.333% - 3.333px); display: inline-block; float: left; height: 40px; line-height: 38px; border: 1px solid #ddd; border-radius: 5px; margin-right: 5px; text-align: center; font-size: 1em; font-weight: 600;}
              .my_store_btn_third_wrap .my_store_btn:last-child{margin-right: 0;}
              .my_store_notice{width: 100%; display: inline-block; float: left; font-size: 0.9em; font-weight: 600; color: #666; margin-top: 5px;}
              .my_store_time_container{width: 100%; display: inline-block; float: left;}
              .my_store_time_con{width: 100%; display: inline-block; float: left; height: 40px; margin-bottom: 5px; border: 1px solid #ddd; border-radius: 5px; overflow: hidden;}
              .my_store_time_con:last-child{margin-bottom: 0;}
              .my_store_time_name{width: 80px; display: inline-block; float: left; height: 100%; line-height: 38px; text-align: center; font-size: 1em; font-weight: 600; color: #333; background-color: #eee;}
              .my_store_time_input_wrap{width: calc(100% - 150px); display: inline-block; float: left; height: 100%; border: 0; padding: 0;}
              .my_store_time_input{width: calc(50% - 25px); display: inline-block; float: left; height: 100%; padding: 0;}
              .my_store_time_input input{width: 100%; height: 100%; display: inline-block; float: left; border: 0; background-color: transparent; font-size: 1em; font-weight: 600; text-align: center;}
              .my_store_time_bar{width: 50px; height: 100%; display: inline-block; float: left; font-size: 1.25em; font-weight: 600; text-align: center; line-height: 38px; border-left: 1px solid #ddd; border-right: 1px solid #ddd;}
              .my_store_time_btn{width: 70px; display: flex; align-items: center; justify-content: center; float: left; border-left: 1px solid #ddd;}
              .my_store_name_sub{display: inline-block; float: right; color: #e85d4e;}
              .my_store_btn_outwrap{width: 100%; display: inline-block; float: left; margin-top: 20px;}
              .my_store_btn_notice{width: 100%; display: inline-block; float: left; font-size: 1em; font-weight: 600; text-align: center; margin-bottom: 20px; color: #666;}
              .my_store_btn_wrap .my_store_btn{width: calc(50% - 2.5px); display: inline-block; float: left; height: 40px; line-height: 38px; border: 1px solid #ddd; border-radius: 5px; margin-right: 5px; text-align: center; font-size: 1em; font-weight: 600;}
              .my_store_btn_wrap .my_store_btn:last-child{margin-right: 0;}
              .cancel_btn{background-color: #eee;}
              .primary_btn{background-color: #333; color: #fff; border-color: #333;}

              /* ===== 지도 모달 ===== */
              .map-modal{position:fixed;inset:0;z-index:10000;display:none}
              .map-modal.on{display:block}
              .map-modal .dim{position:absolute;inset:0;background:rgba(0,0,0,.45)}
              .map-modal .box{position:relative;width:min(900px,92vw);height:min(72vh,560px); margin:8vh auto;background:#fff;border-radius:12px;box-shadow:0 12px 28px rgba(0,0,0,.18); display:flex;flex-direction:column;overflow:hidden}
              .map-modal header{display:flex;justify-content:space-between;align-items:center;padding:10px 12px;border-bottom:1px solid #eee}
              #leafletMap{flex:1 1 auto;min-height:300px}
              .btn_addr_sub{border: 0; background-color: transparent; font-size: 1em; font-weight: 600;}

              /* (자동완성 패널 제거 – 카카오 우편번호 팝업 사용) */
			  #jusoPanel{
			    position:fixed; z-index:10000; display:none;
			    background:#fff; border:1px solid #ddd; border-radius:8px;
			    box-shadow:0 8px 18px rgba(0,0,0,.12); overflow:auto; padding:6px;
			  }
			  #jusoPanel .juso-item{display:block; padding:8px 10px; border-radius:6px; cursor:pointer; line-height:1.4; white-space:normal}
			  #jusoPanel .juso-item:hover{background:#f5f6f7}
			  #jusoPanel .juso-main{display:block; font-weight:700}
			  #jusoPanel .juso-sub{display:block; color:#666; font-size:12px; margin-top:2px}
          </style>

          <span class="my_store_container">
             <!-- 기본정보 -->
             <span class="my_store_con">
                <span class="my_store_name">약국명</span>
                <span class="my_store_input"><input id="bcncNm" type="text" value="${member.bcncNm}" placeholder="약국명"></span>
             </span>
             <span class="my_store_con">
                <span class="my_store_name">대표자</span>
                <span class="my_store_input"><input id="ownerNm" type="text" value="${member.userNm}" placeholder="대표자"></span>
             </span>
             <span class="my_store_con">
                <span class="my_store_name">대표전화</span>
                <span class="my_store_input"><input id="bcncTelno" type="text" value="${empty member.bcncTelno ? member.userMbTelNum : member.bcncTelno}" placeholder="대표전화"></span>
             </span>

             <span class="my_store_con">
                <span class="my_store_name">약국주소</span>
                <span class="my_store_input">
                   <span id="jusoPanel" class="juso-panel" style="display:none;"></span>
  					<input id="pharmAddr" type="text" placeholder="도로명/지번 주소" value="${member.bcncAdres}">

                </span>
                <span class="my_store_btn_third_wrap">
                    <button type="button" id="pharmAddrSearchBtn" class="my_store_btn">검색</button>
                    <button type="button" id="pharmAddrClearBtn" class="my_store_btn" title="지우기">지우기</button>
                    <button type="button" id="showMapBtn" class="my_store_btn" title="지도 보기">지도 보기</button>
                </span>
                <span class="my_store_notice">※ ‘검색’ 버튼으로 주소를 선택하면 좌표가 저장됩니다.</span>
                <input type="hidden" id="lat" value="${member.bcncLa}">
                <input type="hidden" id="lng" value="${member.bcncLo}">
             </span>

             <span class="my_store_con">
                <span class="my_store_name">상세주소</span>
                <span class="my_store_input"><input id="pharmAddrDetail" type="text" placeholder="상세주소 (동/호/층 등)" value="${member.bcncDetailAdres}"></span>
             </span>

             <span class="my_store_con">
                <span class="my_store_name">영업시간</span>
                <span class="my_store_time_container">
                  <c:set var="days" value="${fn:split('월요일,화요일,수요일,목요일,금요일,토요일,일요일', ',')}" />
                  <c:forEach var="d" items="${days}" varStatus="st">
                    <span class="my_store_time_con">
                      <span class="my_store_time_name">${d}</span>
                      <span class="my_store_time_input_wrap">
                        <span class="my_store_time_input"><input type="time" step="1800" placeholder="시작"></span>
                        <span class="my_store_time_bar">~</span>
                        <span class="my_store_time_input"><input type="time" step="1800" placeholder="종료"></span>
                      </span>
                      <span class="my_store_time_btn">
                        <span class="time_toggle">
                          <input type="checkbox" id="time_switch${st.index+1}" checked>
                          <label for="time_switch${st.index+1}"></label>
                        </span>
                      </span>
                    </span>
                  </c:forEach>
                </span>
             </span>

             <span class="my_store_con">
                <span class="my_store_name" style="margin-bottom: 0;">카테고리 <span class="my_store_name_sub">※ 최대 5개까지 선택가능합니다</span></span>
                <span class="my_store_category_tab_wrap category_tab_wrap" id="categoryTabWrap">
                  <c:forEach var="c" items="${categories}">
                    <span class="category_tab ${c.checked == 'Y' ? 'category_tab_on' : ''}" data-no="${c.ctgryNo}">${c.ctgryNm}</span>
                  </c:forEach>
                </span>
                <input type="hidden" id="categoryValues" name="categoryValues">
                <input type="hidden" id="categoryValuesJson" name="categoryValuesJson">
             </span>
          </span>

          <span class="my_store_btn_outwrap" id="saveBar">
            <span class="my_store_btn_wrap">
              <button type="button" class="my_store_btn cancel_btn" id="cancelBtn">취소</button>
              <button type="button" class="my_store_btn primary_btn" id="saveMyStoreBtn">저장</button>
            </span>
          </span>

        </span>
      </span>
    </span>
  </span>

  <!-- 지도 모달 -->
  <div id="mapModal" class="map-modal">
    <div class="dim" data-close></div>
    <div class="box">
      <header>
        <strong>거래처 위치</strong>
        <button type="button" class="btn_addr_sub" data-close>닫기</button>
      </header>
      <div id="leafletMap"></div>
    </div>
  </div>
</body>

<!-- Kakao 지도 SDK + 다음 우편번호 -->
<script src="https://dapi.kakao.com/v2/maps/sdk.js?appkey=8f479f61ba44400e9542bc93de08f790&libraries=services&autoload=false"></script>
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>

<script>
  /* ===== 공통 ===== */
  const CTX_RAW = '<c:out value="${pageContext.request.contextPath}"/>' || '';
  const CTX     = (CTX_RAW === '/' ? '' : CTX_RAW);

  const BASE_URL   = CTX + '/pharmacist/store';
  const TIMES_URL  = BASE_URL + '/bsn-times';
  const WHOAMI_URL = BASE_URL + '/me';

  let USER_NO = Number('<c:out value="${member.userNo}"  default="0"/>') || 0;
  let BCNC_NO = Number('<c:out value="${member.bcncNo}" default="0"/>') || 0;

  const csrfToken  = document.querySelector('meta[name="_csrf"]')?.content || '';
  const csrfHeader = document.querySelector('meta[name="_csrf_header"]')?.content || 'X-CSRF-TOKEN';
  const headers    = { 'Content-Type':'application/json;charset=UTF-8' };
  if (csrfToken) headers[csrfHeader] = csrfToken;

  async function getJson(url){ const r=await fetch(url,{credentials:'same-origin'}); if(!r.ok) throw new Error('HTTP '+r.status); return r.json(); }
  async function postJson(url, body){
    const r = await fetch(url,{method:'POST',credentials:'same-origin',headers,body:JSON.stringify(body)});
    const data = await r.json().catch(()=> ({}));
    if (!r.ok || (data.result && data.result!=='OK')) throw new Error(data?.message || ('HTTP '+r.status));
    return data;
  }

  /* ===== Kakao SDK 로더 ===== */
  function withKakao(cb){
    if (window.kakao && window.kakao.maps) { kakao.maps.load(cb); return; }
    const w = () => kakao.maps.load(cb);
    // SDK는 상단에서 스크립트로 이미 넣었으니 onload 대체
    if (document.readyState === 'complete') w(); else window.addEventListener('load', w, {once:true});
  }
  function withKakaoReady(cb){
    withKakao(function(){
      if (kakao.maps.services) cb(); else console.warn('kakao.maps.services not ready');
    });
  }
  async function geocodeWithKakao(addr){
    return new Promise(resolve=>{
      withKakaoReady(function(){
        const geocoder = new kakao.maps.services.Geocoder();
        geocoder.addressSearch(addr, function(result, status){
          if(status===kakao.maps.services.Status.OK && result?.length){
            resolve({lat:parseFloat(result[0].y), lng:parseFloat(result[0].x)});
          } else resolve(null);
        });
      });
    });
  }
  window.geocodeWithKakao = geocodeWithKakao;
  /* ===== 카테고리(최대5) ===== */
  (function(){
    const $wrap   = $('#categoryTabWrap');
    const $hidden = $('#categoryValues');
    const $json   = $('#categoryValuesJson');
    const MAX=5;
    function sync(){ const ids=$wrap.find('.category_tab_on').map(function(){return Number($(this).data('no'));}).get(); $hidden.val(ids.join(',')); $json.val(JSON.stringify(ids)); }
    sync();
    $wrap.on('click','.category_tab',function(){ const $t=$(this); const on=$t.hasClass('category_tab_on'); const cnt=$wrap.find('.category_tab_on').length; if(!on && cnt>=MAX){alert('카테고리는 최대 '+MAX+'개까지 선택 가능합니다.'); return;} $t.toggleClass('category_tab_on'); sync(); setDirty(true); });
  })();

  /* ===== 영업시간 ===== */
  const DAY_LABELS = ['월요일','화요일','수요일','목요일','금요일','토요일','일요일'];
  const DAY_SAVE   = ['월','화','수','목','금','토','일'];
  const BSN_TIMES = [];
  <c:forEach var="t" items="${bsnTimes}">
    BSN_TIMES.push({ day:'<c:out value="${t.day}"/>', beginTime:'<c:out value="${t.beginTime}"/>', closTime:'<c:out value="${t.closTime}"/>', ceckYn:'<c:out value="${t.ceckYn}"/>' });
  </c:forEach>

  function labelToDaySave(label){ const i=DAY_LABELS.indexOf(label.trim()); return i>=0?DAY_SAVE[i]:label.trim(); }
  function fillBsnTimes(times){
    $('.my_store_time_container .my_store_time_con').each(function(){
      const $row=$(this), label=$row.find('.my_store_time_name').text().trim(), day=labelToDaySave(label);
      const it=(times||[]).find(x=> (x.day||'')===day);
      const $chk=$row.find('.time_toggle input[type="checkbox"]');
      const $beg=$row.find('.my_store_time_input input[type="time"]').eq(0);
      const $end=$row.find('.my_store_time_input input[type="time"]').eq(1);
      if(it){ $chk.prop('checked',(it.ceckYn||'N')==='Y'); if(it.beginTime) $beg.val(it.beginTime); if(it.closTime) $end.val(it.closTime); }
    });
  }
  function readBsnTimes(){
    const out=[]; let invalid=false;
    $('.my_store_time_container .my_store_time_con').each(function(){
      const $row=$(this), label=$row.find('.my_store_time_name').text().trim(), day=labelToDaySave(label);
      const open=$row.find('.time_toggle input[type="checkbox"]').prop('checked');
      const beg =$row.find('input[type="time"]').eq(0).val()||null;
      const end =$row.find('input[type="time"]').eq(1).val()||null;
      if(beg && end){
        const [bh,bm]=beg.split(':').map(Number), [eh,em]=end.split(':').map(Number);
        if(bh*60+bm > eh*60+em){ alert(label+'은(는) 시작 시간이 종료 시간보다 빠르거나 같아야 합니다.'); invalid=true; return false; }
      }
      out.push({ day, beginTime:beg, closTime:end, ceckYn: open?'Y':'N', rm:null });
    });
    return invalid?null:out;
  }
  $('.my_store_time_container').on('change','.time_toggle input',function(){ const on=$(this).prop('checked'); $(this).closest('.my_store_time_con').find('.my_store_time_input input[type="time"]').prop('disabled',!on); setDirty(true); });

  /* ===== 지도 모달 (카카오맵) ===== */
  let kmap, kmarker;
  function openMapModal(lat,lng){
    if(!Number.isFinite(lat) || !Number.isFinite(lng)){
      alert('저장된 좌표가 없습니다. 주소를 검색 후 목록에서 선택해 주세요.');
      return;
    }
    $('#mapModal').addClass('on');
    withKakao(function(){
      const center = new kakao.maps.LatLng(lat, lng);
      if(!kmap){
        kmap = new kakao.maps.Map(document.getElementById('leafletMap'), { center, level:3 });
        kmarker = new kakao.maps.Marker({ position:center });
        kmarker.setMap(kmap);
      }else{
        kmap.setCenter(center);
        kmarker.setPosition(center);
      }
    });
  }
  $(document).on('click','[data-close]', ()=> $('#mapModal').removeClass('on'));

  function setMapBtnState(){
    const la = parseFloat($('#lat').val());
    const lo = parseFloat($('#lng').val());
    $('#showMapBtn').prop('disabled', !(Number.isFinite(la) && Number.isFinite(lo)));
  }
  $('#showMapBtn').on('click', function(){
    const la = parseFloat($('#lat').val());
    const lo = parseFloat($('#lng').val());
    openMapModal(la, lo);
  });

  (function(){
	  const JUSO_LIST_API   = "https://www.juso.go.kr/addrlink/addrLinkApiJsonp.do";
	  const JUSO_COORD_API  = "https://www.juso.go.kr/addrlink/addrCoordApiJsonp.do"; // 보조 좌표 API
	  const KEY = "devU01TX0FVVEgyMDI1MDgxMzIyMjEwNTExNjA2OTM="; // 네가 쓰던 키

	  const $addr  = $('#pharmAddr');
	  const $det   = $('#pharmAddrDetail');
	  const $btn   = $('#pharmAddrSearchBtn');
	  const $panel = $('#jusoPanel');

	  // 패널을 body 포털로 이동(레이어 위치 정확)
	  if ($panel.parent()[0] !== document.body) document.body.appendChild($panel[0]);

	  function placePanel(){
		  const r = $addr[0].getBoundingClientRect();
		  const gap = 6;
		  const maxH = Math.min(360, window.innerHeight - (r.bottom + gap) - 8);
		  Object.assign($panel[0].style, {
		    position: 'fixed',             // ★ 중요
		    left:  r.left + 'px',
		    top:   (r.bottom + gap) + 'px',
		    width: r.width + 'px',
		    maxHeight: maxH + 'px',
		    display: 'block'
		  });
		}


	  function hidePanel(){ $panel.hide().empty(); }
	  function showPanel(){ placePanel(); $panel.show(); }

	  // 행안부 좌표(목록 데이터에 없으면 보조 API로 시도)
	// 행안부 좌표(목록에 entX/entY 없을 때 보조 API 호출) - 도로명/지번 모두 대응
	  function coordFromJusoItem(it){
	    return new Promise((resolve)=>{
	      const x = parseFloat(it.entX), y = parseFloat(it.entY);
	      if (Number.isFinite(x) && Number.isFinite(y)) {
	        resolve({lat:y, lng:x}); return;
	      }

	      const isRoad = !!it.rnMgtSn; // rnMgtSn 있으면 도로명
	      const params = { confmKey: KEY, resultType:'json' };

	      if (isRoad){
	        // 도로명 주소
	        Object.assign(params, {
	          admCd: it.admCd,
	          rnMgtSn: it.rnMgtSn,
	          udrtYn: it.udrtYn,
	          buldMnnm: it.buldMnnm,
	          buldSlno: it.buldSlno
	        });
	      }else{
	        // 지번 주소
	        Object.assign(params, {
	          admCd: it.admCd,
	          lnbrMnnm: it.lnbrMnnm,
	          lnbrSlno: it.lnbrSlno,
	          mtYn: it.mtYn  // 산 여부
	        });
	      }

	      $.ajax({
	        url: JUSO_COORD_API, dataType:'jsonp', type:'GET', data: params,
	        success:function(res){
	          const c   = res?.results?.juso?.[0];
	          const lng = parseFloat(c?.wgsX ?? c?.entX);
	          const lat = parseFloat(c?.wgsY ?? c?.entY);
	          resolve(Number.isFinite(lat) && Number.isFinite(lng) ? {lat,lng} : null);
	        },
	        error:function(){ resolve(null); }
	      });
	    });
	  }
	  window.coordFromJusoItem = coordFromJusoItem;
		

	  // 목록 렌더 + 클릭시 카카오 지오코딩
	  function render(list){
		console.log('[JUSO] list len:', list?.length, list?.[0]);
	    $panel.empty();
	    if (!list || !list.length){ hidePanel(); return; }

	    list.forEach(function(it){
	      const road  = it.roadAddr || it.roadAddrPart1 || it.jibunAddr || '';
	      const jibun = it.jibunAddr || '';
	      const zip   = it.zipNo || '';

	      const $item = $('<span class="juso-item"></span>')
	        .append($('<span class="juso-main"></span>').text(road || jibun))
	        .append($('<span class="juso-sub"></span>').text(
	          (jibun && road ? jibun + ' · ' : '') + (road || jibun) + (zip ? ' ('+zip+')' : '')
	        ));

	      $item.on('click', async function(){
	    	  const base   = it.roadAddrPart1 || it.roadAddr || (it.jibunAddr || '').trim();
	    	  const detail = ($det.val() || '').trim();
	    	 
	    	  $('#pharmAddr').val(base);

	    	  let p = await geocodeWithKakao(detail ? (base + ' ' + detail) : base);
	    	  if (!p) p = await coordFromJusoItem(it);
	    	  if (!p) p = await geocodeWithKakao(base);

	    	  if (p){
	    	    $('#lat').val(p.lat);
	    	    $('#lng').val(p.lng);
	    	    if (typeof setMapBtnState === 'function') setMapBtnState();
	    	  } else {
	    	    alert('좌표를 찾지 못했습니다. 주소를 더 구체적으로 입력해 주세요.');
	    	  }
	    	  hidePanel();
	    	  if (typeof setDirty === 'function') setDirty(true);
	    	});

	      $panel.append($item);
	    });

	    showPanel();
	  }

	  function search(q, page){
	    $.ajax({
	      url: JUSO_LIST_API, type: 'GET', dataType: 'jsonp',
	      data: { confmKey: KEY, currentPage: page || 1, countPerPage: 10, keyword: q, resultType: 'json', addInfoYn: 'Y' },
	      success: function(res){ render(res?.results?.juso || []); },
	      error:   function(){ hidePanel(); }
	    });
	  }

	  // 입력 디바운스 자동검색
	  let timer=null;
	  $addr.on('input', function(){
	    $('#lat,#lng').val(''); // 직접 타이핑 시 좌표 초기화
	    clearTimeout(timer);
	    const q = this.value.trim();
	    if (!q){ hidePanel(); return; }
	    timer = setTimeout(function(){ placePanel(); search(q,1); }, 250);
	  });

	  // 검색 버튼으로 강제 검색
	  $btn.on('click', function(){
	    const q = $addr.val().trim();
	    if (q){ placePanel(); search(q,1); }
	  });

	  // 외부 클릭/스크롤 시 패널 닫기/위치 업데이트
	  $(document).on('click', function(e){
	    if ($(e.target).closest('#jusoPanel,#pharmAddr,#pharmAddrSearchBtn').length === 0){ hidePanel(); }
	  });
	  $(window).on('scroll resize', function(){ if ($panel.is(':visible')) placePanel(); });

	  // 상세주소 입력 후 카카오 지오코딩 보정 저장
	  function geocodeFullAndSave(){
		  const base = $addr.val().trim();
		  const detail = $det.val().trim();
		  if (!base) return; // ★ base만 있어도 시도

		  geocodeWithKakao(detail ? (base + ' ' + detail) : base).then(g=>{
		    if(g){
		      $('#lat').val(g.lat);
		      $('#lng').val(g.lng);
		      if (typeof setMapBtnState==='function') setMapBtnState();
		    }
		  });
		}
	  $det.on('change blur', geocodeFullAndSave);

	  // 지우기 버튼
	  $('#pharmAddrClearBtn').on('click', function(){
	    $addr.val(''); $('#lat,#lng').val(''); hidePanel();
	    if (typeof setMapBtnState==='function') setMapBtnState();
	    if (typeof setDirty==='function') setDirty(true);
	  });
	})();

  /* ===== 변경 감지 → 저장바 ===== */
  let saving=false, dirty=false;
  const $bar=$('#saveBar'), $save=$('#saveMyStoreBtn');
  function setDirty(on){ dirty=!!on; if($bar.length){ $bar.toggleClass('dirty',dirty); $save.prop('disabled',!dirty||saving); } }
  $(document).on('input change',
    '#bcncNm,#ownerNm,#bcncTelno,#pharmAddr,#pharmAddrDetail,.time_toggle input,.my_store_time_input input[type="time"],#categoryTabWrap .category_tab',
    function(){ setDirty(true); });

  $('#cancelBtn').on('click', function(){ if(dirty && !confirm('변경사항을 취소할까요?')) return; location.reload(); });

  /* ===== 초기화 ===== */
  $(async function(){
    try{
      if(!USER_NO || !BCNC_NO){
        const me = await getJson(WHOAMI_URL);
        if(Number(me.userNo)) USER_NO = Number(me.userNo);
        if(Number(me.bcncNo)) BCNC_NO = Number(me.bcncNo);
      }
    }catch(e){ console.warn('whoami 호출 실패', e); }
    fillBsnTimes(BSN_TIMES);
    $('.my_store_time_container .time_toggle input').trigger('change');
    setMapBtnState();
    setDirty(false);
    withKakao(()=>{}); // SDK 예열
  });

  /* ===== 저장 ===== */
  $('#saveMyStoreBtn').on('click', async function(){
    if(saving) return;
    saving=true; setDirty(false);
    const $btn=$(this).addClass('saving').prop('disabled',true);

    const ctgryNos = JSON.parse($('#categoryValuesJson').val()||'[]');
    const times = readBsnTimes(); if(times===null){ $btn.removeClass('saving').prop('disabled',false); saving=false; return; }

    const addrText = ($('#pharmAddr').val()||'').trim();
    const detailText = ($('#pharmAddrDetail').val()||'').trim();
    let la=parseFloat($('#lat').val()), lo=parseFloat($('#lng').val());
    la = Number.isFinite(la)?la:null; lo = Number.isFinite(lo)?lo:null;

    if(addrText && (la==null || lo==null)){
      alert('약국 주소 좌표가 없습니다. 검색 버튼으로 주소를 선택해 주세요.');
      $btn.removeClass('saving').prop('disabled',false); saving=false; return;
    }

    const payload = {
      userNo: USER_NO, bcncNo: BCNC_NO,
      bcncNm: ($('#bcncNm').val()||'').trim(),
      userNm: ($('#ownerNm').val()||'').trim(),
      bcncTelno: ($('#bcncTelno').val()||'').trim(),
      bcncAdres: addrText || null,
      bcncDetailAdres: detailText || null,
      bcncLa: la, bcncLo: lo,
      ctgryNos
    };

    try{
      await postJson(BASE_URL, payload);
      await postJson(TIMES_URL, times);
      alert('저장 완료!');
      location.reload();
    }catch(e){
      console.error(e);
      alert(e.message || '저장 중 오류가 발생했습니다.');
      $btn.prop('disabled',false);
    }finally{
      $btn.removeClass('saving'); saving=false;
    }
  });
</script>
</html>
