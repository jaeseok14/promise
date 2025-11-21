<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <!-- head태그 -->
  <%@include file="/WEB-INF/views/pharmModule/head.jsp" %>

<body>

  <span class="wrap">
    <!-- header -->
    <%@include file="/WEB-INF/views/pharmModule/header.jsp" %>

    <span class="bottom_wrap">
      <span class="kpi_cotnainer">
        <span class="kpi_con kpi_con1 kpi_con_on">
          <span class="kpi_con_top">
            <span class="kpi_con_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/danger.png" alt="미수금 금액"></span>
            <span class="kpi_con_name">미수금 금액</span>
          </span>
          <span class="kpi_con_sub"></span>
          <span class="kpi_con_notice">즉시 결제 필요</span>
        </span>
        <span class="kpi_con kpi_con2 kpi_con_on">
          <span class="kpi_con_top">
            <span class="kpi_con_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/delivery_check.png" alt="총 발주 건"></span>
            <span class="kpi_con_name">현재 발주 건</span>
          </span>
          <span class="kpi_con_sub"></span>
          <span class="kpi_con_notice">신청/진행중인 내역</span>
        </span>
        <span class="kpi_con kpi_con3 kpi_con_on">
          <span class="kpi_con_top">
            <span class="kpi_con_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/delivery.png" alt="배송완료"></span>
            <span class="kpi_con_name">배송현황</span>
          </span>
          <span class="kpi_con_sub"></span>
          <span class="kpi_con_notice">현재 배송중인 내역</span>
        </span>
        <span class="kpi_con kpi_con4 kpi_con_on">
          <span class="kpi_con_top">
            <span class="kpi_con_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/today_pickup.png" alt="오늘드림"></span>
            <span class="kpi_con_name">오늘픽업</span>
          </span>
          <span class="kpi_con_sub"></span>
          <span class="kpi_con_notice">고객님이 기다리고있어요!</span>
        </span>
      </span>

      <span class="chart_wrap">
        <span class="chart_inner chart_inner1">
          <span class="bar_chart_wrap">
            <span class="chart_top_wrap">
              <span class="chart_select_wrap">
                <span class="chart_select">2025년 <span class="chart_select_btn"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/toggle_arrow.svg" alt="버튼"></span></span>
                <span class="chart_option_wrap">
                  <span class="chart_option">2025년</span>
                  <span class="chart_option">2024년</span>
                  <span class="chart_option">2023년</span>
                </span>
              </span>
              <span class="chart_title">년도 발주현황</span>
            </span>
            <span class="chart_bottom_wrap">
              <canvas id="orderBarChart"></canvas>
            </span>
          </span>
        </span>

        <span class="chart_inner chart_inner2">
          <span class="chart_container">
            <span class="chart_con">
              <span class="circle_chart_wrap">
                <span class="circle_chart_top">
                  <span class="circle_chart_title">결제상태</span>
                  <span class="circle_chart_sub">현재 발주 건에 대한 결제 현황</span>
                </span>
                <span class="circle_chart_info_wrap">
                  <span class="circle_chart_info circle_chart_info1">
                    <span class="circle_chart_info_color"></span>
                    <span class="circle_chart_info_name">결제완료</span>
                  </span>
                  <span class="circle_chart_info circle_chart_info2">
                    <span class="circle_chart_info_name"></span>
                  </span>
                  <span class="circle_chart_info circle_chart_info3">
                    <span class="circle_chart_info_color"></span>
                    <span class="circle_chart_info_name">미수금</span>
                  </span>
                </span>
                <span class="circle_chart_bottom">
                  <canvas id="paymentPie"></canvas>
                </span>
              </span>
            </span>

            <span class="chart_con">
              <span class="ordering_top">
                <span class="ordering_title"> </span>
                <span class="ordering_sub">진행중인 발주/자동발주 건에 대한 내역</span>
              </span>
              <span class="ordering_container">
                

              </span>
            </span>
          </span>
        </span>
      </span>

      <span class="etc_wrap">
        <span class="etc_btn_container">
          <a href="/pharmacist/ordering/write" class="etc_btn_con">
            <span class="etc_btn_con_inner">
              <span class="etc_btn_con_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/shop.png" alt="상점으로"></span>
              <span class="etc_btn_con_name">발주신청</span>
            </span>
          </a>
          <a href="/pharmacist/pharmpoint/point" class="etc_btn_con">
            <span class="etc_btn_con_inner">
              <span class="etc_btn_con_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/coin.png" alt="포인트충전"></span>
              <span class="etc_btn_con_name">포인트충전</span>
            </span>
          </a>
          <a href="/pharmacist/inquiry" class="etc_btn_con">
            <span class="etc_btn_con_inner">
              <span class="etc_btn_con_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/qna.png" alt="1:1 문의"></span>
              <span class="etc_btn_con_name">1:1 문의</span>
            </span>
          </a>
          <span class="etc_btn_con chat_btn">
            <span class="etc_btn_con_inner">
              <span class="etc_btn_con_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/chat.png" alt="실시간채팅"></span>
              <span class="etc_btn_con_name">실시간채팅</span>
            </span>
          </span>
        </span>

        <span class="etc_sub_container">
          <span class="etc_sub_con">
            <span class="etc_sub_title" id="bcncOrder">전년도 8월 발주 다빈도<a href="" class="more_btn" id="bcncOrderBtn">+ 전체보기</a></span>
            <span class="etc_often_table etc_often_table1">
              <table cellspacing="0" cellpadding="0">
                <colgroup>
                  <col style="width:50px">
                  <col>
                  <col style="width:70px">
                  <col style="width:70px">
                </colgroup>
                <thead>
                  <tr>
                    <td>순번</td>
                    <td>약품명</td>
                    <td>발주수량</td>
                    <td>비율(%)</td>
                  </tr>
                </thead>
                <tbody>
          
                </tbody>
              </table>
            </span>
          </span>

          <span class="etc_sub_con">
            <span class="etc_sub_title">공지사항<a href="" class="more_btn" data-set="board">+ 전체보기</a></span>
            <span class="etc_often_table etc_often_table2">
              <table cellspacing="0" cellpadding="0">
                <colgroup>
                  <col>
                  <col style="width:100px">
                </colgroup>
                <tbody>
                  
                </tbody>
              </table>
            </span>
          </span>
        </span>
      </span>
    </span>
  </span>

  <!-- 약사 1:1 채팅 모달 -->
  <span class="chat_wrap" style="display:none; position:fixed; right:40px; bottom:40px;">
    <span class="chat_top">
      <span class="chat_title">1:1 채팅</span>
      <span class="chat_close">채팅종료</span>
    </span>
    <span class="chat_bottom">
      <span class="chat_container">
        <span class="chat_con chat_my"><span class="chat_box_container"></span></span>
        <span class="chat_con chat_adm"></span>
      </span>
    </span>
    <span class="chat_input_wrap">
      <span class="chat_input"><textarea placeholder="메시지 입력"></textarea></span>
      <span class="chat_input_btn"><span>전송</span></span>
    </span>

    <span class="popup_wrap chat_close_popup" style="display:none;">
      <span class="popup_text_wrap">현재 진행중인 채팅을 종료 하시겠습니까?</span>
      <span class="popup_btn_wrap">
        <span class="popup_btn no_btn">아니오</span>
        <span class="popup_btn ok_btn">예</span>
      </span>
    </span>
  </span>

</body>

<!-- 페이지 전용 JS -->
<script src="${pageContext.request.contextPath}/resources/pharmacistjs/index.js"></script>

<!-- 발주 다빈도, 공지사항, 발주관리, 미수금, 발주건, 배송현황, 오늘픽업 출력 -->
<script>
  /* 발주 기본 전년도 현재월에 맞는 다빈도 통계를 보여주기 */
  let date = new Date;
  let year = date.getFullYear() - 1;
  let month = date.getMonth() + 1;
  console.log(year);
  console.log(month);
  
  console.log("year : " + year);
  console.log("month : " + month);
  
  let data = {
    year : year,
    month : month
  }

  let param = new URLSearchParams(data);

  fetch("/pharmacist/chartData?" + param.toString(),{
    method : "GET"  
  }).then((res) => {
    return res.json();
  }).then((result) => {
    console.log(result);
      if(result.pharmChartVOList != null && result.pharmChartVOList.length > 0){
        let tbody = document.querySelector(".etc_often_table1").querySelector("tbody");
        let html = ``;
        let cnt = 1;
        for(let i=0; i<result.pharmChartVOList.length; i++){
          if(cnt == 4){
            break;
          }
          html += `
          <tr>
            <td>`+ cnt +`</td>
              <td>`+ result.pharmChartVOList[i].prductNm +`</td>
              <td>`+ result.pharmChartVOList[i].qty.toLocaleString('ko-KR') +`</td>
              <td>`+ ((result.pharmChartVOList[i].qty/result.total)*100).toFixed(1) + '%' +`</td>
          </tr>`;
          cnt++;
        }
        console.log(html);
        tbody.innerHTML = html;
        document.querySelector("#bcncOrder").innerHTML = `전년도 `+ month + `월 발주 다빈도` + ` <a href="" class="more_btn" id="bcncOrderBtn" data-set="order">+ 전체보기</a>`;

      }  
      else{
        let tbody = document.querySelector(".etc_often_table1").querySelector("tbody");
        let html = `<tr>
                      <td colspan="4">조회된 결과가 없습니다.</td>
                    </tr>`;
        tbody.innerHTML = html;
        document.querySelector("#bcncOrder").innerHTML = `전년도 `+ month + `월 발주 다빈도` + ` <a href="" class="more_btn" id="bcncOrderBtn" data-set="order">+ 전체보기</a>`;
      }                  
  }); 
/* ================================================================== */

/* 다빈도 통계  전체보기 버튼 클릭시 페이지 이동하며 해당하는 년도와 월을 다빈도 페이지로 넘겨주기 */
document.addEventListener("click", (e) => {
  const allBtn = e.target.closest("[data-set]");
  if(!allBtn){return;}

  e.preventDefault();
  const btn = allBtn.dataset.set;

  switch (btn) {
    case "order":
      location.href = "/pharmacist/chart?year=" + year + "&month=" + month;
      break;
    case "board":
      location.href = "/pharmacist/notice";
      break;
  
    default:
      break;
  }

  console.log("전체보기 클릭 " + btn);
});

////////////////////////////////////////////////////////////////////
/* 발주관리 리스트 */
fetch("/pharmacist/home/orderData", {
  method : "GET"
}).then((res) => {
  return res.json();
}).then((result) => {
  if(result != null){
    let count = 1;
    let html = ``;
    for(let i=0; i<result.length; i++){
      let atmt = "";
      let miss = "";
      let pay = "";
      let price = "";
      if(result[i].atmcOrderNo != null && result[i].atmcOrderNo != ""){
        atmt = "ordering_state";
      }
      if(result[i].setleSttus == "미결제"){
        miss = "ordering_state";
        price = result[i].unclamtChangeAmount.toLocaleString('ko-KR') + "원";
        
      }else{
        pay = "ordering_btn_off";
        price = result[i].totalPrice.toLocaleString('ko-KR') + "원";
      }
     
      let status = "";
      if(result[i].bcncOrderSttus != "승인" && (result[i].dlvySttus != '배송완료')){
        status = result[i].bcncOrderSttus;
      }else{
        status = result[i].dlvySttus;
      }

      console.log(result[i].dlvySttus)
      if((result[i].bcncOrderSttus == "승인" && result[i].dlvySttus == '배송완료' && result[i].setleSttus == '미결제') || (result[i].bcncOrderSttus == "요청") || (result[i].bcncOrderSttus == "승인" && result[i].dlvySttus != '배송완료')){
        console.log("들어옴");
        html += `
          <span class="ordering_con">
              <span class="ordering_con_top">
                <span class="ordering_con_num">`+count +`</span>
                <span class="ordering_con_date">요청일 `+ result[i].bcncOrderDt + `</span>
              </span>
              <span class="ordering_con_sub_wrap">
                <span class="ordering_con_sub">` + result[i].prductNm.substring(0,20) + `...</span>
                <span class="ordering_con_price">` + price +`</span>
              </span>
              <span class="ordering_con_bottom">
                <span class="ordering_con_state_wrap">
                  <span class="ordering_con_auto_state `+ atmt +`">자동발주</span>
                  <span class="ordering_con_delivery_state ordering_state">`+ status +`</span>
                  <span class="ordering_con_payment_state `+ miss +`">미수금</span>
                </span>
                <span class="ordering_con_btn_wrap">
                  <a href="/pharmacist/ordering/detail?bcncOrderNo=`+ result[i].bcncOrderNo +`"><span class="ordering_con_btn detail_btn">상세</span></a>
                </span>
              </span>
            </span>
        `;
        count++;
      }
    }
    document.querySelector(".ordering_container").innerHTML = html;
    document.querySelector(".ordering_title").textContent = "발주관리 (" + (count-1) + ")";
  }
});
////////////////////////////////////////////////////////////////////////////////////////////
/* 공지사항 리스트 */
fetch("/pharmacist/home/noticeData", {
  method : "GET"
}).then((res) => {
  return res.json();
}).then((result) => {
  if(result != null){
    let html = ``;
    for(let i=0; i<result.length; i++){
      html += `
        <tr>
          <td>`+ result[i].bbsSj +`</td>
          <td>`+ result[i].bbsWritngDt +`</td>
        </tr>
      `;
    }
    document.querySelector(".etc_often_table2").querySelector("tbody").innerHTML = html;
  }
});
///////////////////////////////////////////////////////////////////////////////////////////
/* 미수금, 현재 발주건, 배송현황, 오늘픽업 */
fetch("/pharmacist/home/subData", {
  method : "GET"
}).then((res) => {
  return res.json();
}).then((result) => {
  if(result.unclamt != null && result.unclamt != ""){
    document.querySelector(".kpi_con1").querySelector(".kpi_con_sub").textContent = result.unclamt.toLocaleString('ko-KR') + "원";
  }else{
    document.querySelector(".kpi_con1").querySelector(".kpi_con_sub").textContent = "0원";
  }
  if(result.bcncOrder != null && result.bcncOrder != ""){
    document.querySelector(".kpi_con2").querySelector(".kpi_con_sub").textContent = result.bcncOrder + "건";
  }else{
    document.querySelector(".kpi_con2").querySelector(".kpi_con_sub").textContent = "0건";
  }
  if(result.dlivy != null && result.dlivy != ""){
    document.querySelector(".kpi_con3").querySelector(".kpi_con_sub").textContent = result.dlivy + "건";
  }else{
    document.querySelector(".kpi_con3").querySelector(".kpi_con_sub").textContent = "0건";
  }
  if(result.pickup != null && result.pickup != ""){
    document.querySelector(".kpi_con4").querySelector(".kpi_con_sub").textContent = result.pickup + "건";
  }else{
    document.querySelector(".kpi_con4").querySelector(".kpi_con_sub").textContent = "0건";
  }
});
</script>

<!-- 차트 스크립트 -->
<script>
let DATA_BY_YEAR = {};
  fetch("/pharmacist/home/orderChart", {
    method : "GET"
  }).then((res) => {
    return res.json();

  }).then((result) => {
    if(result != null){
      let year = new Date().getFullYear();
      let data = null;
      
      console.log("현재 year : " + year);
      DATA_BY_YEAR[year] = [];
      DATA_BY_YEAR[year-1] = [];
      for(let i=0; i<result.length; i++){
        if(year == result[i].year){
          DATA_BY_YEAR[year].push({m:result[i].month, amount:result[i].pay, count:result[i].count});
        }
        if(year-1 == result[i].year){
          DATA_BY_YEAR[year-1].push({m:result[i].month, amount:result[i].pay, count:result[i].count});
        }
      }
      var initYearText = $(".chart_select").clone().children().remove().end().text().trim().replace("년","");
      if(!DATA_BY_YEAR[initYearText]){ initYearText = "2025"; }
      renderChart(initYearText);
    }
  });

  function fmtWon(n){ return n.toLocaleString("ko-KR") + "원"; }
  function fmtCount(n){ return n.toLocaleString("ko-KR") + "건"; }
  function normalizeYear(year){
    var recs = DATA_BY_YEAR[year] || [];
    var map = {}; for (var i=0;i<recs.length;i++){ map[recs[i].m]=recs[i]; }
    var labels=[],amounts=[],counts=[];
    for (var m=1;m<=12;m++){
      labels.push(m+"월");
      if(map[m]){ amounts.push(map[m].amount); counts.push(map[m].count||0); }
      else{ amounts.push(null); counts.push(0); }
    }
    return {labels:labels, amounts:amounts, counts:counts};
  }
  var ctx = document.getElementById("orderBarChart").getContext("2d");
  var chart = null;
  function renderChart(year){
    var d = normalizeYear(year);
    var data = {
      labels: d.labels,
      datasets: [{
        type: "bar",
        label: "발주금액",
        data: d.amounts,
        backgroundColor: "rgba(51,204,204,0.6)",
        hoverBackgroundColor: "rgba(51,204,204,0.95)",
        borderRadius: 5,
        maxBarThickness: 36,
        customCounts: d.counts
      }]
    };
    var options = {
      responsive: true, maintainAspectRatio: false,
      scales: {
        x: { grid:{display:false}, ticks:{ font:{size:12} } },
        y: { beginAtZero:true, grid:{color:"rgba(0,0,0,0.06)"},
          ticks:{ callback:function(v){ if(v>=100000000)return(v/100000000)+"억"; if(v>=10000)return(Math.round(v/10000))+"만"; return v; } }
        }
      },
      plugins: {
        legend:{display:false},
        tooltip:{ callbacks:{
          title:function(items){ return items[0].label; },
          label:function(ctx){
            var idx=ctx.dataIndex, cnt=ctx.dataset.customCounts[idx]||0, amt=ctx.parsed.y||0;
            return ["발주건수: "+fmtCount(cnt),"발주금액: "+fmtWon(amt)];
          }
        } }
      }
    };
    if(chart){ chart.destroy(); }
    chart = new Chart(ctx, { type:"bar", data:data, options:options });
  }
 
  
  var $select = $(".chart_select");
  var $options = $(".chart_option_wrap");
  $select.on("click", function(e){
    e.stopPropagation();
    var isOpen = $options.is(":visible");
    $(".chart_option_wrap:visible").slideUp(150);
    $(".chart_select").removeClass("open");
    if(!isOpen){ $options.slideDown(150); $select.addClass("open"); }
  });
  $(".chart_option").on("click", function(e){
    e.stopPropagation();
    var txt = $(this).text().trim();
    $select.html(txt + ' <span class="chart_select_btn"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/toggle_arrow.svg" alt="버튼"></span>');
    $options.slideUp(150); $select.removeClass("open");
    var year = txt.replace("년","").trim(); 
    renderChart(year);
  });
  $(document).on("click", function(){ $options.slideUp(150); $select.removeClass("open"); });
</script>

<!-- 결제상태 그래프 -->
<script>
  let PAY_STATUS = [];
  fetch("/pharmacist/home/setleData", {
    method : "GET"
  }).then((res) => {
    return res.json();
  }).then((result) => {
    if(result != null){
      let cnt1 = 0;
      for(let i=0; i<result.length; i++){
        let color = "";
        if(result[i].payresultstr == "결제완료"){
          color = "#33cccc";
        }else{
          color = "#e85d4e";
        }
        PAY_STATUS.push({label: result[i].payresultstr, value: result[i].payresultcnt, color: color});
        cnt1 += result[i].payresultcnt;
      }
      document.querySelector(".circle_chart_title").textContent = "결제상태 ("+ cnt1 + ")";
      (function(){
        const ctx = document.getElementById("paymentPie");
        const total = getTotal(PAY_STATUS);
        new Chart(ctx, {
          type: "doughnut",
          data: {
            labels: PAY_STATUS.map(s => s.label),
            datasets: [{
              data: PAY_STATUS.map(s => s.value),
              backgroundColor: PAY_STATUS.map(s => s.color),
              borderColor: "#ffffff",
              borderWidth: 3,
              radius: "76%",
              hoverOffset: 4
            }]
          },
          options: {
            responsive: true, maintainAspectRatio: false,
            cutout: "58%", layout: { padding: 8 },
            plugins: {
              legend: { display: false },
              tooltip: { callbacks: {
                  label: function(ctx){
                    const val = ctx.parsed;
                    const per = pct(val, ctx.dataset.data.reduce((a,b)=>a+(b||0),0));
                    return ctx.label + ` : ` + val.toLocaleString("ko-KR") + `건 ` + (per) + `%`;
                  }
                } 
              }
            }
          }
        });
      })();
    }
  });

  function getTotal(arr){ return arr.reduce((a,b)=> a + (b.value||0), 0); }
  function pct(v,total){ return total ? Math.round((v/total)*100).toFixed(1) : 0.0; }
  
</script>

<!-- SockJS / STOMP -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/sockjs-client/1.4.0/sockjs.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/stomp.js/2.3.3/stomp.min.js"></script>

<!-- 공통 상수 (EL) -->
<script>
const CTX   = "${pageContext.request.contextPath}";
const rawId = "${sessionScope.pharmMemberVO.userLoginId}";
const rawNm = "${sessionScope.pharmMemberVO.userNm}";
const USER_NO = "${sessionScope.pharmMemberVO.userNo}";
const USER_ID   = (rawId && rawId.trim()) ? rawId.trim() : "USER";
const USER_NAME = (rawNm && rawNm.trim()) ? rawNm.trim() : USER_ID;
const ROOM_ID   = "pharm::" + USER_ID; // 토픽ID
const CSRF_HEADER_NAME = "${_csrf.headerName}";
const CSRF_TOKEN = "${_csrf.token}";
</script>

<!-- 채팅 모달: 열기=히스토리 로드(REST), 종료=확인 후 서버 종료 -->
<script>
	//모달 열기 → WS 연결과 무관하게 히스토리만
	$(".chat_btn").on("click", async function(){
	  $(".chat_wrap").show();
	  await loadHistory();
	  if (window.pharmChat && typeof window.pharmChat.reset === "function") {
	    window.pharmChat.reset();   // 잠금 해제
	  }
	  $(".chat_wrap").show();
	  await loadHistory();          // 진행중 방 있으면 로드, 없으면 빈 화면
	});


  // 종료 확인 팝업
  $(".chat_close").on("click", function(){ $(".chat_close_popup").show(); });
  $(".chat_close_popup .no_btn").on("click", function(){ $(".chat_close_popup").hide(); });
  $(".chat_close_popup .ok_btn").on("click", async function(){
    $(".chat_close_popup").hide();
    try{
      const resp = await fetch(CTX + "/pharm/chat/room/end-active", {
        method: "POST",
        credentials: "include",
        headers: { "Content-Type":"application/json", [CSRF_HEADER_NAME]: CSRF_TOKEN },
        body: JSON.stringify({ loginId: USER_ID })
      });
      if(!resp.ok) console.warn("end-active HTTP", resp.status);
    }catch(e){ console.warn(e); }
    $(".chat_wrap").hide();
    // 화면 비우기
    const cont = document.querySelector(".chat_container");
    if(cont){ while(cont.firstChild) cont.removeChild(cont.firstChild); }
  });

  // 드래그 이동
  (function(){
    var wrap = document.querySelector(".chat_wrap");
    var handle = document.querySelector(".chat_top");
    if(!wrap || !handle) return;

    var cs = window.getComputedStyle(wrap);
    if(cs.position === "static"){ wrap.style.position = "fixed"; }
    if(!wrap.style.left) wrap.style.right = "40px";
    if(!wrap.style.top)  wrap.style.bottom  = "40px";

    var startX=0,startY=0,startLeft=0,startTop=0,dragging=false;
    function onDown(e){
      var p = e.touches ? e.touches[0] : e;
      var rect = wrap.getBoundingClientRect();
      startLeft = rect.left; startTop = rect.top;
      startX = p.clientX; startY = p.clientY; dragging = true;
      document.addEventListener("mousemove", onMove);
      document.addEventListener("mouseup", onUp);
      document.addEventListener("touchmove", onMove, { passive:false });
      document.addEventListener("touchend", onUp);
      wrap.classList.add("dragging");
      e.preventDefault();
    }
    function onMove(e){
      if(!dragging) return;
      var p = e.touches ? e.touches[0] : e;
      var dx = p.clientX - startX, dy = p.clientY - startY;
      var nextLeft = startLeft + dx, nextTop = startTop + dy;
      var vw = window.innerWidth, vh = window.innerHeight;
      var rect = wrap.getBoundingClientRect(), w = rect.width, h = rect.height;
      if(nextLeft < 0) nextLeft = 0;
      if(nextTop  < 0) nextTop  = 0;
      if(nextLeft > vw - w) nextLeft = vw - w;
      if(nextTop  > vh - h) nextTop  = vh - h;
      wrap.style.left = nextLeft + "px";
      wrap.style.top  = nextTop + "px";
      if(e.cancelable) e.preventDefault();
    }
    function onUp(){
      dragging = false;
      document.removeEventListener("mousemove", onMove);
      document.removeEventListener("mouseup", onUp);
      document.removeEventListener("touchmove", onMove);
      document.removeEventListener("touchend", onUp);
      wrap.classList.remove("dragging");
    }
    var mq = window.matchMedia("(max-width: 1000px)");
    function enable(){ handle.addEventListener("mousedown", onDown); handle.addEventListener("touchstart", onDown, { passive:false }); }
    function disable(){ handle.removeEventListener("mousedown", onDown); handle.removeEventListener("touchstart", onDown); onUp(); }
    function apply(){ if(mq.matches) disable(); else enable(); }
    apply();
    if(typeof mq.addEventListener==="function") mq.addEventListener("change", apply);
    else if(typeof mq.addListener==="function") mq.addListener(apply);
  })();

  // 히스토리 로드 (진행중 방의 최근 메시지)
  async function loadHistory(){
    const cont = document.querySelector(".chat_container");
    while(cont && cont.firstChild) cont.removeChild(cont.firstChild);
    try{
      const r = await fetch(CTX + "/pharm/chat/room/messages?page=1&size=50", { credentials:"include" });
      if(!r.ok) throw new Error("HTTP "+r.status);
      const data = await r.json(); // {items,total,page,size, roomYn?}
      (data.items||[]).forEach(function(m){
        var isMine = (m.senderName || "") === (USER_NAME || "");
        if(isMine) appendMine(m.senderName, m.content, m.ymd);
        else       appendIncoming(m.senderName, m.content, m.ymd);
      });
      // 서버가 roomYn을 내려줄 수 있으면 즉시 잠금
      if (data.roomYn && data.roomYn === 'N' && window.pharmChat && typeof window.pharmChat.setReadOnly === "function") {
        window.pharmChat.setReadOnly(true);
      }
      const box = document.querySelector(".chat_container");
      if(box) box.scrollTop = box.scrollHeight;
    }catch(e){ console.warn(e); }
  }
</script>

<!-- 실제 채팅(소켓): 구독은 페이지 로드시 즉시, 종료 수신 시 잠금/안내 -->
<script>
(function(){
  var $btnSend   = document.querySelector(".chat_input_btn");
  var $textarea  = document.querySelector(".chat_input textarea");
  var $container = document.querySelector(".chat_container");

  var stomp=null, connected=false, subscribed=false;
  var roomEnded = false; // 종료 플래그

  // ===== 공용 UI 함수 =====
  function setReadOnly(readonly){
    roomEnded = !!readonly;
    if ($textarea) {
      $textarea.disabled = readonly;
      $textarea.placeholder = readonly ? "종료된 채팅입니다." : "메시지 입력";
      if (readonly) { $textarea.value = ""; $textarea.blur(); }
    }
    if ($btnSend) {
      $btnSend.style.pointerEvents = readonly ? "none" : "";
      $btnSend.style.opacity = readonly ? "0.5" : "";
    }
  }
  function appendSystem(text){
    var con = document.createElement("span");
    con.className = "chat_con chat_sys";
    var box = document.createElement("span");
    box.className = "chat_box_container";
    var row = document.createElement("span");
    row.className = "chat_box_con";
    var msg = document.createElement("span");
    msg.className = "chat_box";
    msg.textContent = text || "";
    row.appendChild(msg); box.appendChild(row); con.appendChild(box);
    $container.appendChild(con);
    $container.scrollTop = $container.scrollHeight;
  }

  // ===== 소켓 연결/구독 =====
  function ensureConnect(cb){
    if(connected && stomp){ cb && cb(); return; }
    var sock = new SockJS(CTX + "/ws");
    stomp = Stomp.over(sock);
    stomp.debug = null;
    sock.onclose = function(){ connected=false; subscribed=false; };
    stomp.connect({}, function(){ connected=true; cb && cb(); }, function(){ connected=false; });
  }
  function ensureSubscribe(){
    if(subscribed || !connected) return;
    stomp.subscribe("/sub/chat/room." + ROOM_ID, function(frame){
      var msg={}; try{ msg=JSON.parse(frame.body||"{}"); }catch(e){}

      // 종료 알림 → 즉시 잠금 + 시스템 안내 (누가 종료했는지 분기)
      if (msg && msg.type === "ROOM_ENDED") {
        setReadOnly(true);
        var endedBy = Number(msg.endedByUserNo || 0);
        appendSystem(endedBy === (USER_NO|0) ? "채팅을 종료했습니다." : "상대방이 채팅을 종료했습니다.");
        return;
      }

      // 에코 방지: 내가 보낸 메시지는 스킵
      if( (msg.actorUserNo|0) === (USER_NO|0) ) return;

      appendIncoming(msg.sender || "상대", msg.content || "", msg.ymd || "");
    });
    subscribed = true;
  }

  // 페이지 로드시 즉시 연결/구독 → 모달과 무관하게 종료 신호를 받도록
  ensureConnect(function(){ ensureSubscribe(); });

  // ===== DOM 헬퍼/렌더 =====
  function el(tag, cls, text){
    var e = document.createElement(tag);
    if(cls) e.className = cls;
    if(text != null) e.textContent = text;
    return e;
  }
  function appendMine(name, text, ymd){
    var con  = el("span","chat_con chat_my");
    var wrap = el("span","chat_box_container");
    var row  = el("span","chat_box_con");
    var box  = el("span","chat_box");
    box.textContent = text || "";
    row.appendChild(box); wrap.appendChild(row); con.appendChild(wrap);
    if(ymd){ con.appendChild(el("span","chat_time", ymd)); }
    $container.appendChild(con);
    $container.scrollTop = $container.scrollHeight;
  }
  function appendIncoming(name, text, ymd){
    var con   = el("span","chat_con chat_adm");
    var nm    = el("span","chat_name", name||"상대");
    var wrap  = el("span","chat_box_container");
    var row   = el("span","chat_box_con");
    var box   = el("span","chat_box");
    box.textContent = text || "";
    row.appendChild(box); wrap.appendChild(row);
    con.appendChild(nm); con.appendChild(wrap);
    if(ymd){ con.appendChild(el("span","chat_time", ymd)); }
    $container.appendChild(con);
    $container.scrollTop = $container.scrollHeight;
  }

  // ===== 전송 (종료 상태면 완전 차단) =====
  function sendMessage(){
    if (roomEnded) return; // ★ 차단
    var text = ($textarea.value || "").trim();
    if(!text) return;

    ensureConnect(function(){
      ensureSubscribe();

      // 즉시 렌더
      var now = new Date();
      var ymd = now.getFullYear()+"-"+String(now.getMonth()+1).padStart(2,"0")+"-"+String(now.getDate()).padStart(2,"0")
              +" "+String(now.getHours()).padStart(2,"0")+":"+String(now.getMinutes()).padStart(2,"0");
      appendMine(USER_NAME, text, ymd);

      stomp.send("/pub/chat/message", {}, JSON.stringify({
        roomId: ROOM_ID,
        actorUserNo: USER_NO,
        sender: USER_NAME,
        content: text
      }));
      $textarea.value = "";
      $textarea.focus();
    });
  }

  // 이벤트 바인딩
  if($btnSend && !$btnSend.dataset.bound){
    $btnSend.addEventListener("click", function(e){
      if (roomEnded) { e.preventDefault(); return; }
      sendMessage();
    });
    $btnSend.dataset.bound="1";
  }
  if($textarea && !$textarea.dataset.bound){
    $textarea.addEventListener("beforeinput", function(e){ if(roomEnded) e.preventDefault(); });
    $textarea.addEventListener("paste", function(e){ if(roomEnded) e.preventDefault(); });
    $textarea.addEventListener("keydown", function(e){
      if (roomEnded) { e.preventDefault(); return; }
      if(e.key === "Enter" && !e.shiftKey){ e.preventDefault(); sendMessage(); }
    });
    $textarea.dataset.bound="1";
  }

	  // 전역 접근(옵션): 히스토리 로드에서 roomYn 보고 잠글 때 사용
	  window.pharmChat = window.pharmChat || {};
	  window.pharmChat.setReadOnly = setReadOnly;
	  window.pharmChat.appendSystem = appendSystem;
	 // ★ 재오픈용 리셋: 잠금 해제 + 내부 플래그 초기화
	 window.pharmChat.reset = function(){
	   setReadOnly(false);   // 입력 활성화
	   roomEnded = false;    // 내부 종료 플래그 해제
	 };
  
})();
</script>

</html>
