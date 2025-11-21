<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

  <%@include file="/WEB-INF/views/adminModule/head.jsp" %>

<body>
  <span class="wrap">
    <%@include file="/WEB-INF/views/adminModule/header.jsp" %>

    <span class="section_wrap">
      <span class="section_title_wrap">
        <span class="section_title" id="pageTitle">매출현황</span>
        <span class="section_btn_wrap">
          <button type="button" class="export_btn" id="btnExport">
            <span class="export_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/download.svg" alt="Excel 다운로드"></span>
            <span class="export_name">Excel 다운로드</span>
          </button>
        </span>
      </span>

      <span class="section_table_wrap">
        <!-- content -->
        <table class="section_table" cellspacing="0" cellpadding="0">
          <colgroup>
            <col style="width:150px">
            <col>
            <col style="width:150px">
            <col style="width:150px">
            <col style="width:150px">
            <col style="width:150px">
            <col style="width:150px">
            <col style="width:150px">
            <col style="width:80px">
          </colgroup>
          <thead>
            <tr>
              <td>주문번호</td>
              <td>주문자</td>
              <td>주문합계</td>
              <td>카카오페이</td>
              <td>토스</td>
              <td>포인트입금</td>
              <td>기타</td>
              <td>주문취소</td>
              <td class="td_view">주문상세</td>
            </tr>
          </thead>
          <tbody id="orderTbody"><!-- Ajax 채움 --></tbody>
        </table>

        <span class="sale_total_wrap">
          <table class="section_table" cellspacing="0" cellpadding="0">
            <colgroup>
              <col style="width:150px">
              <col>
              <col style="width:150px">
              <col style="width:150px">
              <col style="width:150px">
              <col style="width:150px">
              <col style="width:150px">
              <col style="width:150px">
              <col style="width:80px">
            </colgroup>
            <tbody>
              <tr>
                <td>합계</td>
                <td id="sumCnt">0</td>
                <td id="sumOrder">0</td>
                <td id="sumKakao">0</td>
                <td id="sumToss">0</td>
                <td id="sumPoint">0</td>
                <td id="sumEtc">0</td>
                <td id="sumCancel" class="td_notpay">0</td>
                <td>-</td>
              </tr>
            </tbody>
          </table>
        </span>
      </span>
    </span>
  </span>
<script>
// 숫자 포맷
function fmt(n){ n = (n==null?0:n); return n.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ","); }

// ?date=YYYY-MM-DD 읽기 (없으면 오늘)
function getDateParam() {
  const qs = new URLSearchParams(location.search);
  const d = qs.get('date');
  if (d) return d;
  const t = new Date();
  return t.toISOString().slice(0,10);
}

// ?userType=약사|일반 사용자 (없으면 약사)
function getUserTypeParam(){
  const qs = new URLSearchParams(location.search);
  const u = qs.get('userType');
  return (u && u.trim().length > 0) ? u.trim() : '약사';
}

// "카카오페이:20,000 | 포인트결제:10,000 | ..." 형태 분해
function parseBreakdown(str){
  var out = { kakao:0, toss:0, point:0, etc:0 };
  if(!str) return out;
  str.split('|').forEach(function(seg){
    var s = seg.trim();
    if(!s) return;
    var kv = s.split(':');
    if(kv.length < 2) return;
    var name = kv[0].trim();
    var val  = Number((kv[1]||'0').replace(/,/g,''));
    if (/카카오/i.test(name)) out.kakao += val;
    else if (/토스|toss/i.test(name)) out.toss += val;
    else if (/포인트/i.test(name)) out.point += val;
    else out.etc += val;
  });
  return out;
}

/* // 🔧 여기만 변경
function orderDetail(userOrderNo){
  location.href = "${pageContext.request.contextPath}/admin/orderDetail?userOrderNo=" + encodeURIComponent(userOrderNo);
}
 */
function orderDetail(userOrderNo){
	  const userType = getUserTypeParam(); // ?userType=약사 | 일반 ...
	  const url = (userType === '약사')
	    ? "${pageContext.request.contextPath}/admin/orderingDetail/" + encodeURIComponent(userOrderNo)       // 예) /admin/orderingDetail/110429
	    : "${pageContext.request.contextPath}/admin/orderDetail?userOrderNo="  + encodeURIComponent(userOrderNo); // 일반 회원 주문 상세
	  location.href = url;
	}

$(function(){
  const date = getDateParam();
  const userType = getUserTypeParam(); 
  $('#pageTitle').text(date + ' 매출현황');

  // 엑셀 다운로드(엔드포인트는 프로젝트에 맞게)
  $('#btnExport').on('click', function(){
    location.href = "/admin/sales/day/detail/export?date=" + encodeURIComponent(date)
                  + "&userType=" + encodeURIComponent(userType);   
  });

  // 데이터 로드: 주문별 1행(집계+payBreakdown)
  $.getJSON('/admin/sales/day/detail', 
    { date: date, userType: userType },
    function(rows){
      const $tb = $('#orderTbody').empty();

      let tCnt=0, tOrder=0, tKakao=0, tToss=0, tPoint=0, tEtc=0, tCancel=0;

      if(!rows || rows.length === 0){
        $tb.append('<tr><td colspan="9" style="text-align:center">데이터가 없습니다.</td></tr>');
      } else {
        rows.forEach(function(r){
          const bd = parseBreakdown(r.payBreakdown);
          let etc = bd.etc;
          if (r.nonPointAmt != null) {
            etc = Math.max(0, (r.nonPointAmt||0) - bd.kakao - bd.toss);
          }
          const orderSum = (r.orderSum || r.payAmt || (bd.kakao + bd.toss + bd.point + etc));
          const cancel   = (r.cancelAmt || 0);

          tCnt++; tOrder += orderSum; tKakao += bd.kakao; tToss += bd.toss; tPoint += bd.point; tEtc += etc; tCancel += cancel;

          $tb.append(
            '<tr>'
            + '<td>'+ (r.orderNo||'') +'</td>'
            + '<td>'+ (r.buyerNm||'-') +'</td>'
            + '<td>'+ fmt(orderSum) +'</td>'
            + '<td>'+ fmt(bd.kakao) +'</td>'
            + '<td>'+ fmt(bd.toss) +'</td>'
            + '<td>'+ fmt(bd.point) +'</td>'
            + '<td>'+ fmt(etc) +'</td>'
            + '<td class="td_notpay">'+ fmt(cancel) +'</td>'
            + '<td class="td_view"><button type="button" onclick="orderDetail(\''+ (r.orderNo||'') +'\')">'
            +   '<img src="' + '${pageContext.request.contextPath}' + '/resources/admin/img/icon/search.svg" alt="상세보기">'
            + '</button></td>'
            + '</tr>'
          );
        });
      }

      // 합계 반영
      $('#sumCnt').text(fmt(tCnt));
      $('#sumOrder').text(fmt(tOrder));
      $('#sumKakao').text(fmt(tKakao));
      $('#sumToss').text(fmt(tToss));
      $('#sumPoint').text(fmt(tPoint));
      $('#sumEtc').text(fmt(tEtc));
      $('#sumCancel').text(fmt(tCancel));
  });
});
</script>

</body>
</html>
