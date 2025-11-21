<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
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
                <span class="section_title" style="padding-right: 10px;" >매출관리</span>
                
                
                
			     <!-- 사용자 구분 -->
				<span class="filter_input_con filter_user filter_user_on" style="padding: 0 10px;">
				    약사
				</span>
				<span class="filter_input_con filter_user" style="padding: 0 10px;">
				    일반 사용자
				</span>


                <span class="section_btn_wrap">
                
                
         
               
                
<!--                     <button type="button" class="export_btn"> -->
<%--                         <span class="export_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/download.svg" alt="Excel 다운로드"></span> --%>
<!--                         <span class="export_name">Excel 다운로드</span> -->
<!--                     </button> -->
                </span>
            </span>

            <!-- filter -->
            <span class="section_filter_wrap">
                <span class="section_filter_top">
                    <span class="main_tab_wrap">
                        <span class="main_tab day_tab main_tab_on">
                            <span class="tab_name">일별 매출</span>
                        </span>
                        <span class="main_tab month_tab">
                            <span class="tab_name">월별 매출</span>
                        </span>
                        <span class="main_tab year_tab">
                            <span class="tab_name">년별 매출</span>
                        </span>
                    </span>
                </span>
                <span class="filter_input_wrap">
                    <span class="filter_input_container day_filter">
                        <span class="filter_input_con"><input type="text" id="datepicker1" placeholder="시작일"></span>
                        <span class="filter_input_con">
                            <span class="date_line">-</span>
                        </span>
                        <span class="filter_input_con"><input type="text" id="datepicker2" placeholder="종료일"></span>
                        <span class="filter_input_con">
                            <span class="date_search_btn">조회</span>
                        </span>
                    </span>     
                    <span class="filter_input_container month_filter">
                        <span class="filter_input_con filter_month">1월</span>
                        <span class="filter_input_con filter_month">2월</span>
                        <span class="filter_input_con filter_month">3월</span>
                        <span class="filter_input_con filter_month">4월</span>
                        <span class="filter_input_con filter_month">5월</span>
                        <span class="filter_input_con filter_month">6월</span>
                        <span class="filter_input_con filter_month">7월</span>
                        <span class="filter_input_con filter_month">8월</span>
                        <span class="filter_input_con filter_month">9월</span>
                        <span class="filter_input_con filter_month">10월</span>
                        <span class="filter_input_con filter_month">11월</span>
                        <span class="filter_input_con filter_month">12월</span>
                    </span>     
                    <span class="filter_input_container year_filter">
                        <span class="filter_input_con"><input type="text" placeholder="시작년도"></span>
                        <span class="filter_input_con">
                            <span class="date_line">-</span>
                        </span>
                        <span class="filter_input_con"><input type="text" placeholder="종료년도"></span>
                        <span class="filter_input_con">
                            <span class="date_search_btn">조회</span>
                        </span>
                    </span>             
                </span>
            </span>
			                 
			            
		    <!-- 일별 -->
			<span class="section_table_wrap day_table">
			  <table class="section_table" cellspacing="0" cellpadding="0">
			    <thead>
			      <tr>
			        <td>주문일</td>
			        <td>주문수</td>
			        <td>금액</td>
			        <td>결제수단</td>
			        <td>포인트 사용</td>
			        <td>주문취소</td>
			        <td class="td_view">상세</td>
			      </tr>
			    </thead>
			    <tbody id="dayTbody"><!-- Ajax 채움 --></tbody>
			  	 <tfoot>
				  <tr class="row-total">
				    <td>합계</td>
				    <td id="dTotalCnt">0</td>     
				    <td id="dTotalAmt">0</td>
				    <td>-</td>
				    <td id="dTotalPoint">0</td>  
				    <td id="dTotalCancel">0</td>
				  </tr>
				</tfoot>
			  </table>
			</span>
			
			<!-- 월별 -->
			<span class="section_table_wrap month_table">
			  <table class="section_table" cellspacing="0" cellpadding="0">
			    <thead>
			      <tr>
			        <td>주문월</td>
			        <td>주문수</td>
			        <td>금액</td>
			        <td>결제수단</td>
			        <td>포인트 사용</td>
			        <td>주문취소</td>
			      </tr>
			    </thead>
			    <tbody id="monthTbody"><!-- Ajax 채움 --></tbody>
			     <tfoot>
				  <tr class="row-total">
				    <td>합계</td>
				    <td id="mTotalCnt">0</td>     
				    <td id="mTotalAmt">0</td>
				    <td>-</td>
				    <td id="mTotalPoint">0</td>  
				    <td id="mTotalCancel">0</td>
				  </tr>
				</tfoot>
			  </table>
			</span>
			
			<!-- 년별 -->
			<span class="section_table_wrap year_table">
			  <table class="section_table" cellspacing="0" cellpadding="0">
			    <thead>
			      <tr>
			        <td>주문년도</td>
			        <td>주문수</td>
			        <td>금액</td>
			        <td>결제수단</td>
			        <td>포인트 사용</td>
			        <td>주문취소</td>
			      </tr>
			    </thead>
			    <tbody id="yearTbody"><!-- Ajax 채움 --></tbody>
			   <tfoot>
				  <tr class="row-total">
				    <td>합계</td>
				    <td id="yTotalCnt">0</td>     
				    <td id="yTotalAmt">0</td>
				    <td>-</td>
				    <td id="yTotalPoint">0</td>  
				    <td id="yTotalCancel">0</td>
				  </tr>
				</tfoot>
			</span>

				
				
            </span>
        </span>
    </span>


</body>
<style>
.filter_user.filter_user{
    padding: 0 15px;
    height: 35px;
    line-height: 33px;
    border: 1px solid #ddd;
    border-radius: 7px;
    font-size: 12px;
    color: #999;
    margin-right: 5px;
    cursor: pointer;

}
.filter_user.filter_user_on {
  font-weight: bold;
  background-color: #183152;
  border-color: #183152;
  color: #fff;
}
.filter_month.filter_month_on {
  font-weight: bold;
}


</style>
<script>
// JSP에서 contextPath만 1번 주입
const contextPath = '${pageContext.request.contextPath}';
let selectedUserType = "약사"; // 기본값

/* ====================== 유틸 ====================== */
// 쿼리스트링 읽기
function getParam(name){
  var m = new RegExp('[?&]' + name + '=([^&]*)').exec(window.location.search);
  return m ? decodeURIComponent(m[1].replace(/\+/g, ' ')) : null;
}

// 숫자 포매터
function numberWithCommas(x){
  x = (x == null ? 0 : x);
  return x.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",");
}
function safeNum(v){ return (v==null?0:v); }

// 디폴트 날짜(이번달 1일 ~ 오늘) 세팅
function ensureDefaultDates(){
  var s = $('#datepicker1').val();
  var e = $('#datepicker2').val();
  if(!s || !e){
    var now = new Date();
    var yyyy = now.getFullYear();
    var mm = String(now.getMonth()+1).padStart(2,'0');
    var dd = String(now.getDate()).padStart(2,'0');
    var start = yyyy + '-' + mm + '-01';
    var end   = yyyy + '-' + mm + '-' + dd;
    if(!s) $('#datepicker1').val(start);
    if(!e) $('#datepicker2').val(end);
  }
}

// 현재 활성 탭 판단
function isDayTab(){   return $('.day_tab').hasClass('main_tab_on'); }
function isMonthTab(){ return $('.month_tab').hasClass('main_tab_on'); }
function isYearTab(){  return $('.year_tab').hasClass('main_tab_on'); }

// 응답에서 "전체합계" 한 줄 분리
function pickOverall(rows){
  var total = null;
  var data  = [];
  if (rows && rows.length){
    rows.forEach(function(r){
      if(r && r.payMethod === '전체합계'){ total = r; }
      else { data.push(r); }
    });
  }
  if(!total){ total = {orderCnt:0, payAmt:0, pointAmt:0, cancelAmt:0}; }
  return { total: total, data: data };
}

// 현재 탭 재조회
function reloadCurrentTab(){
  if (isDayTab()){
    loadDaySales();
  } else if (isMonthTab()){
    var now = new Date();
    var idx = $('.month_filter .filter_month.filter_month_on').index();
    var year = now.getFullYear();
    var month = (idx >= 0 ? idx+1 : now.getMonth()+1);
    selectMonthAndLoad(year, month);
  } else if (isYearTab()){
    var y = new Date().getFullYear();
    loadYearSales((y - 5) + "-01-01", y + "-12-31");
  }
}

/* ====================== 초기 탭/토글 세팅 ====================== */
// 탭 토글 초기화
$(".main_tab").removeClass("main_tab_on");
$(".day_tab").addClass("main_tab_on");
$(".filter_input_container, .section_table_wrap").hide();
$(".day_filter, .day_table").show();

// URL에 ?userType=... 있으면 반영
(function applyUserTypeFromQS(){
  var ut = getParam('userType');
  if(ut === '약사' || ut === '일반 사용자'){
    selectedUserType = ut;
    $('.filter_user').removeClass('filter_user_on').each(function(){
      if($(this).text().trim() === selectedUserType){
        $(this).addClass('filter_user_on');
      }
    });
  }
})();

/* ====================== 탭 이벤트 ====================== */
// 탭: 일별
$(".day_tab").on("click", function(){
  $(".main_tab").removeClass("main_tab_on");
  $(this).addClass("main_tab_on");
  $(".filter_input_container, .section_table_wrap").hide();
  $(".day_filter, .day_table").show();
  loadDaySales();
});

// 탭: 월별 
$(".month_tab").on("click", function(){
  $(".main_tab").removeClass("main_tab_on");
  $(this).addClass("main_tab_on");
  $(".filter_input_container, .section_table_wrap").hide();
  $(".month_filter, .month_table").show();

  var now = new Date();
  selectMonthAndLoad(now.getFullYear(), now.getMonth() + 1);
});

// 탭: 년별
$(".year_tab").on("click", function(){
  $(".main_tab").removeClass("main_tab_on");
  $(this).addClass("main_tab_on");
  $(".filter_input_container, .section_table_wrap").hide();
  $(".year_filter, .year_table").show();

  var y = new Date().getFullYear();
  loadYearSales((y - 5) + "-01-01", y + "-12-31");
});

/* ====================== 상단 필터 ====================== */
// 사용자 토글(약사 / 일반 사용자)
$('.filter_user').on('click', function(){
  $('.filter_user').removeClass('filter_user_on');
  $(this).addClass('filter_user_on');
  selectedUserType = $(this).text().trim();   // "약사" | "일반 사용자"
  reloadCurrentTab();
});

// 월 버튼 클릭
$(".month_filter .filter_month").not(".disabled").on("click", function(){
  var idx = $(this).index() + 1; // 1~12
  selectMonthAndLoad(new Date().getFullYear(), idx);
});

// 일별 조회 버튼
$('.day_filter .date_search_btn').on('click', function(){
  loadDaySales();
});

// 엔터로 조회 (시작/종료일)
$('#datepicker1,#datepicker2').on('keydown', function(e){
  if(e.key === 'Enter'){ loadDaySales(); }
});

/* ====================== 공통 함수 (템플릿 리터럴 금지!) ====================== */
function selectMonthAndLoad(year, month){
  $(".month_filter .filter_month").removeClass("filter_month_on")
    .eq(month - 1).addClass("filter_month_on");

  var mm = String(month).padStart(2, '0');
  var start = year + "-" + mm + "-01";
  var lastDay = new Date(year, month, 0).getDate();
  var end = year + "-" + mm + "-" + String(lastDay).padStart(2, '0');

  loadMonthSales(start, end);
}

// 상세로 이동할 때 userType 같이 전달
function saleDetail(dateKey){
  location.href = "/admin/saleDayList?date=" + encodeURIComponent(dateKey)
                + "&userType=" + encodeURIComponent(selectedUserType);
}

/* ====================== Ajax 호출 ====================== */
// 일별 조회
function loadDaySales(){
  ensureDefaultDates();
  var start = $('#datepicker1').val();
  var end   = $('#datepicker2').val();

  console.debug('[SalesUI] /admin/sales/day params =', {start:start, end:end, userType:selectedUserType});

  $.getJSON('/admin/sales/day',
    { start: start, end: end, userType: selectedUserType }
  )
  .done(function(rows){
      console.debug('[SalesUI] /admin/sales/day result =', rows);
      var parts = pickOverall(rows || []);
      var $tb = $('#dayTbody').empty();

      if(!parts.data.length){
        $tb.append("<tr><td colspan='7' style='text-align:center'>데이터가 없습니다.</td></tr>");
      }else{
        parts.data.forEach(function(r){
          $tb.append(
            "<tr>" +
              "<td>" + r.dateKey + "</td>" +
              "<td>" + (r.orderCnt != null ? numberWithCommas(r.orderCnt) : "") + "</td>" +
              "<td>" + numberWithCommas(r.payAmt) + "</td>" +
              "<td>" + (r.payMethod || '-') + "</td>" +
              "<td>" + numberWithCommas(safeNum(r.pointAmt)) + "</td>" +
              "<td class='td_notpay'>" + numberWithCommas(r.cancelAmt) + "</td>" +
              "<td class='td_view'>" +
                "<button type='button' onclick='saleDetail(\"" + r.dateKey + "\")'>" +
                  "<img src='" + contextPath + "/resources/admin/img/icon/search.svg' alt='상세보기'>" +
                "</button>" +
              "</td>" +
            "</tr>"
          );
        });
      }

      // tfoot 합계
      $('#dTotalCnt').text( numberWithCommas(parts.total.orderCnt) );
      $('#dTotalAmt').text( numberWithCommas(parts.total.payAmt) );
      $('#dTotalPoint').text( numberWithCommas(safeNum(parts.total.pointAmt)) );
      $('#dTotalCancel').text( numberWithCommas(parts.total.cancelAmt) );
  })
  .fail(function(xhr){
      console.error('[SalesUI] /admin/sales/day error', xhr);
      $('#dayTbody').empty().append("<tr><td colspan='7' style='text-align:center;color:#c00'>조회 중 오류가 발생했습니다.</td></tr>");
  });
}

// 월별 조회
function loadMonthSales(start, end){
  console.debug('[SalesUI] /admin/sales/month params =', {start:start, end:end, userType:selectedUserType});

  $.getJSON('/admin/sales/month',
    { start: start, end: end, userType: selectedUserType }
  )
  .done(function(rows){
      console.debug('[SalesUI] /admin/sales/month result =', rows);
      var parts = pickOverall(rows || []);
      var $tb = $('#monthTbody').empty();

      if(!parts.data.length){
        $tb.append("<tr><td colspan='6' style='text-align:center'>데이터가 없습니다.</td></tr>");
      }else{
        parts.data.forEach(function(r){
          $tb.append(
            "<tr>" +
              "<td>" + r.dateKey + "</td>" +
              "<td>" + (r.orderCnt != null ? numberWithCommas(r.orderCnt) : "") + "</td>" +
              "<td>" + numberWithCommas(r.payAmt) + "</td>" +
              "<td>" + (r.payMethod || '-') + "</td>" +
              "<td>" + numberWithCommas(safeNum(r.pointAmt)) + "</td>" +
              "<td class='td_notpay'>" + numberWithCommas(r.cancelAmt) + "</td>" +
            "</tr>"
          );
        });
      }

      $('#mTotalCnt').text( numberWithCommas(parts.total.orderCnt) );
      $('#mTotalAmt').text( numberWithCommas(parts.total.payAmt) );
      $('#mTotalPoint').text( numberWithCommas(safeNum(parts.total.pointAmt)) );
      $('#mTotalCancel').text( numberWithCommas(parts.total.cancelAmt) );
  })
  .fail(function(xhr){
      console.error('[SalesUI] /admin/sales/month error', xhr);
      $('#monthTbody').empty().append("<tr><td colspan='6' style='text-align:center;color:#c00'>조회 중 오류가 발생했습니다.</td></tr>");
  });
}

// 년별 조회
function loadYearSales(start, end){
  console.debug('[SalesUI] /admin/sales/year params =', {start:start, end:end, userType:selectedUserType});

  $.getJSON('/admin/sales/year',
    { start: start, end: end, userType: selectedUserType }
  )
  .done(function(rows){
      console.debug('[SalesUI] /admin/sales/year result =', rows);
      var parts = pickOverall(rows || []);
      var $tb = $('#yearTbody').empty();

      if(!parts.data.length){
        $tb.append("<tr><td colspan='6' style='text-align:center'>데이터가 없습니다.</td></tr>");
      }else{
        parts.data.forEach(function(r){
          $tb.append(
            "<tr>" +
              "<td>" + r.dateKey + "</td>" +
              "<td>" + (r.orderCnt != null ? numberWithCommas(r.orderCnt) : "") + "</td>" +
              "<td>" + numberWithCommas(r.payAmt) + "</td>" +
              "<td>" + (r.payMethod || '-') + "</td>" +
              "<td>" + numberWithCommas(safeNum(r.pointAmt)) + "</td>" +
              "<td class='td_notpay'>" + numberWithCommas(r.cancelAmt) + "</td>" +
            "</tr>"
          );
        });
      }

      $('#yTotalCnt').text( numberWithCommas(parts.total.orderCnt) );
      $('#yTotalAmt').text( numberWithCommas(parts.total.payAmt) );
      $('#yTotalPoint').text( numberWithCommas(safeNum(parts.total.pointAmt)) );
      $('#yTotalCancel').text( numberWithCommas(parts.total.cancelAmt) );
  })
  .fail(function(xhr){
      console.error('[SalesUI] /admin/sales/year error', xhr);
      $('#yearTbody').empty().append("<tr><td colspan='6' style='text-align:center;color:#c00'>조회 중 오류가 발생했습니다.</td></tr>");
  });
}

/* ====================== 초기 로드 ====================== */
$(function(){
  ensureDefaultDates();
  loadDaySales();
});



$('.export_btn').on('click', function(){
	  var url;
	  if (isDayTab()){
	    ensureDefaultDates();
	    var start = $('#datepicker1').val();
	    var end   = $('#datepicker2').val();
	    url = contextPath + '/admin/sales/day/export'
	        + '?start=' + encodeURIComponent(start)
	        + '&end=' + encodeURIComponent(end)
	        + '&userType=' + encodeURIComponent(selectedUserType);
	  } else if (isMonthTab()){
	    var now = new Date();
	    var idx = $('.month_filter .filter_month.filter_month_on').index();
	    var y = now.getFullYear(), m = (idx>=0?idx+1:now.getMonth()+1);
	    var mm = String(m).padStart(2,'0');
	    var start = y + '-' + mm + '-01';
	    var end   = y + '-' + mm + '-' + String(new Date(y,m,0).getDate()).padStart(2,'0');
	    url = contextPath + '/admin/sales/month/export'
	        + '?start=' + encodeURIComponent(start)
	        + '&end=' + encodeURIComponent(end)
	        + '&userType=' + encodeURIComponent(selectedUserType);
	  } else if (isYearTab()){
	    var y1 = $('.year_filter input').eq(0).val().trim();
	    var y2 = $('.year_filter input').eq(1).val().trim();
	    var nowY = new Date().getFullYear();
	    var fromY = y1 || (nowY-5), toY = y2 || nowY;
	    url = contextPath + '/admin/sales/year/export'
	        + '?start=' + fromY + '-01-01'
	        + '&end=' + toY + '-12-31'
	        + '&userType=' + encodeURIComponent(selectedUserType);
	  }
	  if (url) location.href = url;
	});

</script>





</html>