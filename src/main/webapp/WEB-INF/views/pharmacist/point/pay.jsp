<!-- (필수) Toss Payments v2 Widgets SDK -->
<script src="https://js.tosspayments.com/v2/standard"></script>

<!-- 금액 입력 -->
<input id="chargeInput" type="text" placeholder="충전할 금액을 입력해주세요">

<!-- 위젯 mount 지점 -->
<div id="payment-method"></div>
<div id="agreement" style="margin-top:10px;"></div>

<button id="payBtn">충전하기</button>

<script>
  // 금액 정리 함수
  const cleanNumber = (v) => Number(String(v).replace(/[^\d]/g, "") || 0);
  const chargeInput = document.getElementById("chargeInput");

  // (테스트) 클라이언트 키
  const clientKey = "test_gck_docs_Ovk5rk1EwkEbP0W43n07xlzm";
  const tossPayments = TossPayments(clientKey);

  // 고객 식별
  const widgets = tossPayments.widgets({ customerKey: ("user-" + Date.now().toString(36)) });

  // 성공/실패 리다이렉트 URL (절대경로) 외부 api 이용시 절대경로 사용
  const origin  = location.protocol + "//" + location.host;
  const ctxSafe = "<c:out value='${pageContext.request.contextPath}'/>" || "";
  const baseUrl = origin + (ctxSafe === "/" ? "" : ctxSafe);

  const successUrl = baseUrl + "/pharmacist/pharmpoint/point/success";
  const failUrl    = baseUrl + "/pharmacist/pharmpoint/point/fail";

  // 위젯 최초 렌더
  (async () => {
    await widgets.setAmount({ currency: "KRW", value: 0 });
    await Promise.all([
      widgets.renderPaymentMethods({ selector: "#payment-method", variantKey: "DEFAULT" }),
      widgets.renderAgreement({ selector: "#agreement", variantKey: "AGREEMENT" })
    ]);
  })();

  // 금액 입력마다 위젯 금액 반영 
  chargeInput.addEventListener("input", async () => {
    const val = cleanNumber(chargeInput.value);
    chargeInput.value = val ? val.toLocaleString() : "";
    await widgets.setAmount({ currency: "KRW", value: val });
  });

  // 결제 버튼 → requestPayment
  document.getElementById("payBtn").addEventListener("click", async () => {
    const amount = cleanNumber(chargeInput.value);
    if (amount <= 0) { alert("충전 금액을 입력해주세요."); return; }

    // 마지막으로 위젯 금액 확정
    await widgets.setAmount({ currency: "KRW", value: amount });

    const orderId = "POINT_" + Date.now().toString(36) + "_" + Math.random().toString(36).slice(2,8);

    await widgets.requestPayment({
      orderId,
      orderName: "포인트 충전",
      successUrl,
      failUrl
    });
  });

  // 성공/실패 리다이렉트 도착 시 승인 API 호출/알림 처리
  (function handleResultOnSameJsp(){
    const path = location.pathname || "";
    if (path.indexOf("/pharmacist/pharmpoint/point/success") === 0) {
      const sp         = new URLSearchParams(location.search);
      const paymentKey = sp.get("paymentKey");
      const orderId    = sp.get("orderId");
      const amount     = Number(sp.get("amount") || "0");

      fetch(ctxSafe + "/pharmacist/pharmpoint/confirm", {
        method: "POST",
        headers: { "Content-Type":"application/json" },
        body: JSON.stringify({ paymentKey, orderId, amount })
      })
      .then(r => r.json().then(j => ({ ok:r.ok, json:j })))
      .then(ret => {
        if(!ret.ok){
          const msg  = (ret.json && ret.json.message) || "승인 실패"; 
          const code = (ret.json && ret.json.code) || "UNKNOWN";
          alert("결제 승인 실패: " + msg + " (" + code + ")");
          location.replace(failUrl + "?code=" + encodeURIComponent(code) + "&message=" + encodeURIComponent(msg));
          return;
        }
        alert("결제가 정상 승인되었습니다.\n금액: " + amount.toLocaleString() + "원");
        location.replace(baseUrl + "/pharmacist/pharmpoint/point");
      })
      .catch(() => {
        alert("네트워크 오류로 승인 처리에 실패했습니다.");
        location.replace(failUrl + "?code=NETWORK&message=" + encodeURIComponent("네트워크 오류"));
      });
    } else if (path.indexOf("/pharmacist/pharmpoint/point/fail") === 0) {
      const sp  = new URLSearchParams(location.search);
      const cd  = sp.get("code") || "UNKNOWN";
      const msg = sp.get("message") || "결제가 취소되었거나 실패하였습니다.";
      alert("결제 실패\n코드: " + cd + "\n사유: " + msg);
      history.replaceState(null, "", baseUrl + "/pharmacist/pharmpoint/point");
    }
  })();
</script>




=================================================================================



백에서 쓸 시크릿 키
${toss.secret-key:test_gsk_docs_OaPz8L5KdmQXkzRz3y47BMw6}





