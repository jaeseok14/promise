<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<!DOCTYPE html>

<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>
<html>
<!-- head태그 -->
<head>
  <%@include file="/WEB-INF/views/pharmModule/head.jsp" %>
  <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
  <!-- Toss Payments v2 (Widgets) -->
  <script src="https://js.tosspayments.com/v2/standard"></script>
</head>

<body>
<span class="wrap">
  <!-- header -->
  <%@include file="/WEB-INF/views/pharmModule/header.jsp" %>

  <span class="bottom_wrap">
    <span class="point_wrap">
      <span class="point_inner">

        <!-- ===== 상단 네비/현재 포인트 (원래 구조 그대로) ===== -->
        <span class="point_top">
          <span class="sub_title_wrap">
            <span class="sub_title sub_title1 sub_title_on">포인트충전</span>
            <span class="sub_title sub_title2">포인트내역</span>
          </span>
          <span class="mypoint">
            <span class="mypoint_name">내 포인트</span>
            <span class="mypoint_num">
			  <c:out value="${point}"/>
			</span>
          </span>
        </span>

        <!-- ===== 섹션1: 충전 ===== -->
        <span class="point_section point_section1">
          <span class="sub_text">충전하신 포인트는 발주 진행 시 결제수단으로 사용됩니다. 자동발주를 이용하실 경우, 매월 지정된 결제일에 충전된 포인트에서 자동으로 차감됩니다.</span>

          <span class="point_charge_wrap">
            <span class="point_charge_input">
			 <input id="chargeInput" type="text" placeholder="충전할 금액을 입력해주세요">            
			</span>
            <span class="point_charge_tab_wrap">
              <span class="point_charge_tab" data-plus="100000">+10만</span>
              <span class="point_charge_tab" data-plus="500000">+50만</span>
              <span class="point_charge_tab" data-plus="1000000">+100만</span>
              <span class="point_charge_tab" data-plus="5000000">+500만</span>
              <span class="point_charge_tab" data-plus="10000000">+1000만</span>
            </span>
          </span>

          <!-- 토스 결제 UI/약관 mount 지점 (문서 그대로) -->
          <div id="payment-method"></div>
          <div id="agreement" style="margin-top:10px;"></div>

         <button type="button" class="point_charge_btn" id="payBtn" style="position:relative; z-index:1;">충전하기</button>
        </span>

        <!-- ===== 섹션2: 내역 (원래 더미 그대로) ===== -->
        <span class="point_section point_section2" style="display:none;">
          <span class="point_list_tab_wrap">
            <span class="point_list_tab point_list_tab1 point_list_tab_on">전체</span>
            <span class="point_list_tab point_list_tab2">충전</span>
            <span class="point_list_tab point_list_tab3">사용</span>
            <span class="point_list_tab point_list_tab4">환불/취소</span>
          </span>

          <span class="point_list_wrap">
            <span class="point_list point_minus">
              <span class="point_list_left">
                <span class="point_list_date">2025년 8월 24일 15:35</span>
                <span class="point_list_name">환불/취소</span>
              </span>
              <span class="point_list_right">
                <span class="point_list_price">-1,000,000pt</span>
              </span>
            </span>
            <span class="point_list point_add">
              <span class="point_list_left">
                <span class="point_list_date">2025년 8월 23일 15:35</span>
                <span class="point_list_name">포인트 충전</span>
              </span>
              <span class="point_list_right">
                <span class="point_list_price">+1,000,000pt</span>
              </span>
            </span>
            <span class="point_list point_minus">
              <span class="point_list_left">
                <span class="point_list_date">2025년 8월 21일 15:35</span>
                <span class="point_list_name">발주</span>
              </span>
              <span class="point_list_right">
                <span class="point_list_price">-100,000pt</span>
              </span>
            </span>
            <span class="point_list point_minus">
              <span class="point_list_left">
                <span class="point_list_date">2025년 8월 20일 15:35</span>
                <span class="point_list_name">포인트 충전</span>
              </span>
              <span class="point_list_right">
                <span class="point_list_price">+100,000pt</span>
              </span>
            </span>
          </span>

          <span class="sub_pagination_wrap">
            <span class="sub_pagination_inner">
              <span class="sub_page_prev"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/prev.svg" alt="이전"></span>
              <span class="sub_page sub_page_on">1</span>
              <span class="sub_page">2</span>
              <span class="sub_page">3</span>
              <span class="sub_page">4</span>
              <span class="sub_page">5</span>
              <span class="sub_page_next"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/next.svg" alt="다음"></span>
            </span>
          </span>
        </span>

      </span>
    </span>
  </span>
</span>

<style>
  
  #payment-method,
  #agreement {
    position: relative;  
    width: 100%;
    display: inline-block;
  }

  
  .point_charge_btn,
  .point_charge_tab,
  .sub_title,
  .point_list_tab,
  .sub_page {
    position: relative;  
    z-index: 2;           
  }

  /* 충전하기 버튼은 확실히 최상단 */
  #payBtn {
    position: relative;
    z-index: 9999;
    pointer-events: auto;
  }
</style>

<script>
  // ===== 탭/토글 (원래 동작 유지) =====
  $(".point_section1").show();
  $(".sub_title1").click(function(){
    $(".sub_title").removeClass("sub_title_on"); $(this).addClass("sub_title_on");
    $(".point_section").hide(); $(".point_section1").show();
  });
  $(".sub_title2").click(function(){
    $(".sub_title").removeClass("sub_title_on"); $(this).addClass("sub_title_on");
    $(".point_section").hide(); $(".point_section2").show();
    $(".point_list_tab").removeClass("point_list_tab_on");
    $(".point_list_tab1").addClass("point_list_tab_on");
  });
  $(".point_charge_type").click(function(){
    $(".point_charge_type").removeClass("point_charge_type_on"); $(this).addClass("point_charge_type_on");
  });
  $(".point_list_tab").click(function(){
    $(".point_list_tab").removeClass("point_list_tab_on"); $(this).addClass("point_list_tab_on");
  });
  $(".sub_page").click(function(){
    $(".sub_page").removeClass("sub_page_on"); $(this).addClass("sub_page_on");
  });

  // ===== 금액 입력 보조 =====
  var chargeInput = document.getElementById("chargeInput");
  var cleanNumber = function(v){ return Number(String(v).replace(/[^\d]/g,"") || 0); };
  document.querySelectorAll(".point_charge_tab").forEach(function(el){
    el.addEventListener("click", function(){
      var plus = Number(el.getAttribute("data-plus") || "0");
      var now  = cleanNumber(chargeInput.value);
      chargeInput.value = (now + plus).toLocaleString();
      

      widgets.setAmount({ currency: "KRW", value: cleanNumber(chargeInput.value) });
    });
  });

  // ===== Toss Widgets 초기화 =====
  var clientKey    = "test_gck_docs_Ovk5rk1EwkEbP0W43n07xlzm"; 
  var tossPayments = TossPayments(clientKey);

  // 회원이면 임의 customerKey, 비회원이면 ANONYMOUS
  var widgets = tossPayments.widgets({ customerKey: ("user-" + Date.now().toString(36)) });

  // 오리진+컨텍스트 (절대 URL, 템플릿 리터럴 금지!)
  var ctxRaw  = "<c:out value='${pageContext.request.contextPath}'/>";
  var ctxSafe = (ctxRaw && ctxRaw !== "/" ? ctxRaw : "");
  var origin  = window.location.protocol + "//" + window.location.host;
  var baseUrl = origin + ctxSafe;

  var successUrl = baseUrl + "/pharmacist/pharmpoint/point/success";
  var failUrl    = baseUrl + "/pharmacist/pharmpoint/point/fail";

  console.log("[TOSS][urls]", { origin: origin, ctxRaw: ctxRaw, ctxSafe: ctxSafe, baseUrl: baseUrl, successUrl: successUrl, failUrl: failUrl });

  // 기본 렌더 (문서 예제와 동일)
  (async function initTossUI(){
    // 초기 금액(없으면 0)
    var initAmount = cleanNumber(chargeInput.value) || 0;

    await widgets.setAmount({ currency: "KRW", value: initAmount });

    await Promise.all([
      widgets.renderPaymentMethods({ selector: "#payment-method", variantKey: "DEFAULT" }),
      widgets.renderAgreement({ selector: "#agreement", variantKey: "AGREEMENT" })
    ]);

    // 금액 입력 변경 시 업데이트
    chargeInput.addEventListener("input", function(){
      var val = cleanNumber(chargeInput.value) || 0;
      // 천단위 표시만 유지
      chargeInput.value = (val ? val.toLocaleString() : "");
      widgets.setAmount({ currency: "KRW", value: val });
    });
  })();

  document.getElementById("payBtn").addEventListener("click", async function(){
	     try {
	       const amount = cleanNumber(chargeInput.value) || 0;
	       if (amount <= 0) { alert("충전 금액을 입력해주세요."); return; }
	       await widgets.setAmount({ currency: "KRW", value: amount });
	       const orderId = "POINT_" + Date.now().toString(36) + "_" + Math.random().toString(36).slice(2,8);
	       await widgets.requestPayment({ orderId, orderName: "포인트 충전", successUrl, failUrl });
	       // 여기까지 오면 Toss로 리다이렉트됨
	     } catch (err) {
	       const code = err?.code || err?.name || "UNKNOWN";
	       const msg  = err?.message || "결제 진행이 불가합니다.";
	       // 대표 에러 힌트
	       // NOT_SELECTED_PAYMENT_METHOD: 결제수단을 먼저 선택하세요
	       // AGREEMENT_REQUIRED: 약관에 동의하세요
	       // INVALID_AMOUNT: 금액이 0원이거나 범위 오류
	       alert(`결제창을 열 수 없습니다.\n사유: ${msg}\n코드: ${code}`);
	       console.error("[TOSS] requestPayment error:", err);
	     }
	   });


  (function handleResultOnSameJsp(){
    var path = window.location.pathname || "";
    if (path.indexOf("/pharmacist/pharmpoint/point/success") === 0) {
      // 성공: 토스가 쿼리로 붙여준 값 확인 → 서버 승인(confirm) 호출
      var sp         = new URLSearchParams(window.location.search);
      var paymentKey = sp.get("paymentKey");
      var orderId    = sp.get("orderId");
      var amount     = Number(sp.get("amount") || "0");

      var CSRF_TOKEN  = document.querySelector('meta[name="_csrf"]') ? document.querySelector('meta[name="_csrf"]').content : null;
      var CSRF_HEADER = document.querySelector('meta[name="_csrf_header"]') ? document.querySelector('meta[name="_csrf_header"]').content : null;

      fetch(ctxSafe + "/pharmacist/pharmpoint/confirm", {
        method: "POST",
        headers: (function(){
          var h = { "Content-Type":"application/json" };
          if (CSRF_TOKEN && CSRF_HEADER) h[CSRF_HEADER] = CSRF_TOKEN;
          return h;
        })(),
        body: JSON.stringify({ paymentKey: paymentKey, orderId: orderId, amount: amount })
      }).then(function(res){ return res.json().then(function(j){ return { ok: res.ok, json: j }; }); })
        .then(function(ret){
          if(!ret.ok){
            var msg  = ret.json && ret.json.message ? ret.json.message : "승인 실패";
            var code = ret.json && ret.json.code ? ret.json.code : "UNKNOWN";
            alert("결제 승인 실패: " + msg + " (" + code + ")");
            window.location.replace(failUrl + "?code=" + encodeURIComponent(code) + "&message=" + encodeURIComponent(msg));
            return;
          }
          // 성공 처리
          alert("결제가 정상 승인되었습니다.\n금액: " + amount.toLocaleString() + "원");
          // 충전 화면으로 복귀
          window.location.replace(baseUrl + "/pharmacist/pharmpoint/point");
        })
        .catch(function(){
          alert("네트워크 오류로 승인 처리에 실패했습니다.");
          window.location.replace(failUrl + "?code=NETWORK&message=" + encodeURIComponent("네트워크 오류"));
        });
    } else if (path.indexOf("/pharmacist/pharmpoint/point/fail") === 0) {
      // 실패: code/message 보여주고 충전화면으로 돌아가기
      var sp  = new URLSearchParams(window.location.search);	
      var cd  = sp.get("code") || "UNKNOWN";
      var msg = sp.get("message") || "결제가 취소되었거나 실패하였습니다.";
      alert("결제 실패\n코드: " + cd + "\n사유: " + msg);
      window.history.replaceState(null, "", baseUrl + "/pharmacist/pharmpoint/point"); // 주소 정리
    }
  })();
</script>

</body>
</html>
