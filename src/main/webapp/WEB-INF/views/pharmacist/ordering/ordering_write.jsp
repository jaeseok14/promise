<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <!-- head태그 -->
        <%@include file="/WEB-INF/views/pharmModule/head.jsp" %>
            <style>
                .ordering_form_list_qty_btn.disabled {
                    color: #ccc;
                    /* 회색 텍스트로 비활성화 느낌 */
                    pointer-events: none;
                    /* 클릭 이벤트 무시 */
                    cursor: default;
                    /* 기본 커서로 변경 */
                    opacity: 0.5;
                    /* 투명도 조절로 비활성화 효과 */
                    user-select: none;
                    /* 텍스트 선택 방지 */
                }

                .prepayment.disabled {
                    color: #ccc;
                    /* 회색 텍스트로 비활성화 느낌 */
                    pointer-events: none;
                    /* 클릭 이벤트 무시 */
                    cursor: default;
                    /* 기본 커서로 변경 */
                    opacity: 0.5;
                    /* 투명도 조절로 비활성화 효과 */
                    user-select: none;
                    /* 텍스트 선택 방지 */
                }

                #ordering_payment_input_point {
                    text-align: right;
                }

                #ordering_payment_input_point::placeholder {
                    text-align: center;
                }

                #ordering_payment_input_point:focus::placeholder {
                    color: transparent;
                }

                .save_dt_wrap,
                .save_error,
                .ordering_payment_notpay_wrap {
                    display: none;
                }

                /* 발주 신청 중 애니메이션 팝업 */
                .loading-overlay {
                    position: fixed;
                    top: 0;
                    left: 0;
                    bottom: 0;
                    right: 0;
                    background: rgba(0, 0, 0, 0.4);
                    display: flex;
                    justify-content: center;
                    align-items: center;
                    z-index: 2000;
                }

                .loading-content {
                    background: white;
                    padding: 25px 40px;
                    border-radius: 8px;
                    box-shadow: 0 0 15px rgba(0, 0, 0, 0.3);
                    text-align: center;
                    font-size: 1.1em;
                    color: #333;
                }

                /* 스피너 애니메이션 */
                .spinner {
                    margin: 0 auto 15px;
                    width: 40px;
                    height: 40px;
                    border: 5px solid #f3f3f3;
                    /* 연한 회색 */
                    border-top: 5px solid #007bff;
                    /* 파란색 */
                    border-radius: 50%;
                    animation: spin 1s linear infinite;
                }

                @keyframes spin {
                    0% {
                        transform: rotate(0deg);
                    }

                    100% {
                        transform: rotate(360deg);
                    }
                }
            </style>

            <body>

                <span class="wrap">
                    <!-- header -->
                    <%@include file="/WEB-INF/views/pharmModule/header.jsp" %>
                        <input type="hidden" value="${bcncVO.bcncNo}" id="bcnc_no" />
                        <!-- <input type="hidden" value="${bcncVO.bcncGradNo}" id="bcnc_grad_no" />
                        <input type="hidden" value="\${bcncVO.bcncUnclamtLmtt}" id="bcnc_unclamt_lmtt" /> -->
                        <span class="bottom_wrap">
                            <span class="ordering_write_wrap">
                                <span class="ordering_write_top">
                                    <span class="ordering_write_code">PHRAM-ORD-000004</span>
                                    <span class="ordering_write_title">발주신청서</span>
                                    <span class="ordering_write_btn_wrap">
                                        <span class="save_dt_wrap">
                                            저장 완료 시간 :
                                            <span class="" id="save_dt"></span>
                                        </span>
                                        <span class="save_error">저장을 실패했습니다. 계속 반복되면 관리자에게 문의하세요.</span>
                                        <!-- <span class="ordering_write_btn ordering_cancle_btn">취소</span> -->
                                        <span class="ordering_write_btn ordering_cancle_btn ordering_save_btn">발주 목록
                                            저장</span>
                                        <span class="ordering_write_btn ordering_load_btn">최근 저장한 발주 목록 불러오기</span>
                                    </span>
                                </span>
                            </span>

                            <span class="ordering_write_bottom">
                                <span class="ordering_half">
                                    <span class="ordering_write_search_wrap">
                                        <span class="ordering_write_search_box">
                                            <span class="ordering_write_search_input">
                                                <input type="text" placeholder="약품명을 검색해주세요"
                                                    id="ordering_write_search_prduct_nm" />
                                            </span>
                                            <span class="ordering_write_search_btn" id="ordering_write_search_btn">
                                                <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/search.svg"
                                                    alt="검색">
                                            </span>
                                        </span>
                                        <span class="ordering_drug_info_container" id="ordering_drug_info_container">
                                            <!-- <span class="ordering_drug_info_con">
                                            <span class="ordering_drug_info_left">
                                                <span class="ordering_drug_info_brand">
                                                    ${prductVO.prductMakr}
                                                </span>
                                                <span class="ordering_drug_info_name">
                                                    <span class="ordering_drug_info_num">
                                                        [${prductVO.mdcinSn}]
                                                    </span>
                                                    ${prductVO.prductNm}
                                                </span>
                                            </span>
                                            <span class="ordering_drug_info_right">
                                                <span class="ordering_drug_info_select_btn"
                                                    data-prduct-no="${prductVO.prductNo}"
                                                    data-prduct-makr="${prductVO.prductMakr}"
                                                    data-prduct-nm="${prductVO.prductNm}"
                                                    data-mdcin-sn="${prductVO.mdcinSn}">
                                                    <span>
                                                        선택
                                                    </span>
                                                </span>
                                            </span>
                                        </span> -->
                                            <span class="ordering_drug_info_con">
                                                <span class="ordering_drug_info_left">
                                                    <span class="ordering_drug_info_name">
                                                        의약품을 검색해주세요.
                                                    </span>
                                                </span>
                                            </span>
                                        </span>
                                    </span>
                                    <span class="ordering_form_wrap">
                                        <span class="ordering_form_inner">
                                            <span class="ordering_form_top">
                                                <span class="ordering_form_num">발주건 (0)</span>
                                                <!-- <span class="ordering_form_date">작성일자 2025년 8월 23일</span> -->
                                            </span>
                                            <span class="ordering_form_list_container">
                                                <!-- <span class="ordering_form_list_con">
                                                <span class="ordering_form_list_brand">한국존슨앤드존슨판매(유)<span
                                                        class="ordering_form_list_delete"><img
                                                            src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/trash.svg"
                                                            alt="삭제하기"></span></span>
                                                <span class="ordering_form_list_name"><span
                                                        class="ordering_form_list_num">[202201300]</span> 타이레놀산
                                                    500mg</span>
                                                <span class="ordering_form_list_qty_wrap">
                                                    <span class="ordering_form_list_qty_box">
                                                        <span class="ordering_form_list_qty_btn minus_btn">-</span>
                                                        <span class="ordering_form_list_qty_num">1</span>
                                                        <span class="ordering_form_list_qty_btn plus_btn">+</span>
                                                    </span>
                                                    <span class="ordering_form_list_price">100,000원</span>
                                                </span>
                                            </span> -->
                                            </span>
                                            <span class="ordering_form_result_wrap">
                                                <span class="ordering_form_result_name">총 금액</span>
                                                <span class="ordering_form_result_price"
                                                    id="ordering_form_result_price">0원</span>
                                            </span>
                                        </span>
                                    </span>
                                </span>
                                <span class="ordering_half">
                                    <span class="ordering_payment_wrap">
                                        <span class="ordering_payment_container">
                                            <span class="ordering_payment_con">
                                                <span class="ordering_form_textbox_wrap">
                                                    <span class="ordering_form_textbox_title">요청사항</span>
                                                    <span class="ordering_form_textbox">
                                                        <textarea placeholder="발주시 요청사항이 있으시면 남겨주세요"
                                                            id="bcnc_order_requst_cn"></textarea>
                                                    </span>
                                                </span>
                                            </span>
                                            <span class="ordering_payment_con">
                                                <span class="ordering_payment_title">발주방식</span>
                                                <input type="hidden" id="atmc_order_begin_de" />
                                                <span class="ordering_payment_tab_wrap">
                                                    <span class="ordering_payment_type_tab type_tab type_tab_on">단건발주</span>
                                                    <span class="ordering_payment_type_tab auto_type_tab">자동발주</span>
                                                </span>
                                                <span class="auto_ordering_select_wrap">
                                                    <span class="auto_ordering_select">결제일자</span>
                                                    <span class="auto_ordering_option_wrap">
                                                        <span class="auto_ordering_option">매월 1일</span>
                                                        <span class="auto_ordering_option">매월 15일</span>
                                                        <span class="auto_ordering_option">매월 말일</span>
                                                    </span>
                                                </span>
                                            </span>
                                            <span class="ordering_payment_con">
                                                <span class="ordering_payment_title">포인트사용
                                                    <span class="ordering_payment_my_point">
                                                        보유포인트
                                                        <fmt:formatNumber
                                                            value="${bcncVO.bcncPoint != null ? bcncVO.bcncPoint : 0}"
                                                            pattern="#,##0" />
                                                        pt
                                                    </span>
                                                    <input type="hidden" id="ordering_payment_my_point"
                                                        value="${bcncVO.bcncPoint != null ? bcncVO.bcncPoint : 0}" />
                                                </span>
                                                <span class="ordering_payment_input">
                                                    <input type="text" placeholder="사용하실 포인트를 입력해주세요" class="text"
                                                        id="ordering_payment_input_point" />
                                                    <input type="hidden" id="setle_pc_point" />
                                                </span>
                                                <span class="ordering_payment_notice">*포인트는 100원 단위부터 사용가능합니다</span>
                                            </span>
                                            <span class="ordering_payment_con">
                                                <span class="ordering_payment_title">결제방식</span>
                                                <span class="ordering_payment_tab_wrap">
                                                    <span class="ordering_payment_pay_tab prepayment pay_tab_on">일반결제</span>
                                                    <span class="ordering_payment_pay_tab pay_tab">후불결제</span>
                                                </span>
                                                <span class="prepayment_tab_wrap">
                                                    <!-- 일반결제 위젯 mount 지점 -->
                                                    <div id="payment-method"></div>
                                                    <div id="agreement" style="margin-top:10px;"></div>
                                                    <!-- <span class="prepayment_tab">카카오페이</span>
                                                    <span class="prepayment_tab">토스페이</span> -->
                                                </span>
                                            </span>
                                            <span class="ordering_payment_con">
                                                <span class="ordering_payment_result_container">
                                                    <span class="ordering_payment_result_con">
                                                        <span class="ordering_payment_result_name">총 금액</span>
                                                        <span class="ordering_payment_result_price"
                                                            id="ordering_payment_result_price">0원</span>
                                                    </span>
                                                    <span class="ordering_payment_result_con">
                                                        <span class="ordering_payment_result_name">포인트</span>
                                                        <span
                                                            class="ordering_payment_result_price use_point">-0pt</span>
                                                    </span>
                                                    <span class="ordering_payment_result_con">
                                                        <span class="ordering_payment_result_name">총 결제금액</span>
                                                        <span class="ordering_payment_result_price last_price">0원</span>
                                                    </span>
                                                </span>
                                                <span class="ordering_payment_notpay_wrap">
                                                    <span class="ordering_payment_notpay_name">후불 금액</span>
                                                    <span class="ordering_payment_notpay_price">0원</span>
                                                </span>
                                            </span>
                                        </span>
                                        <span class="ordering_payment_guide_wrap">
                                            <span class="ordering_payment_guide">단건 발주 시 포인트 또는 카드 결제로 결제가 가능합니다.</span>
                                            <span class="ordering_payment_guide">자동 발주(매월 1일/15일/말일)는 최초 결제만 포인트+카드 결제
                                                가능하며,
                                                이후 건은 포인트 결제만 진행됩니다.</span>
                                            <span class="ordering_payment_guide">보유 포인트가 부족하더라도 신청은 가능하나, 부족분은 미수금으로
                                                처리됩니다.</span>
                                            <span class="ordering_payment_guide">발생한 미수금은 한 달 이내에 반드시 결제 완료해야 하며, 기한 초과
                                                시 이후
                                                발주 진행에 제한이 있을 수 있습니다.</span>
                                        </span>
                                        <span class="ordering_payment_btn">발주진행</span>
                                    </span>
                                </span>
                            </span>
                        </span>
                </span>

                <!-- <span class="popup_wrap ordering_write_cancle_popup">
                    <span class="popup_text_wrap">
                        현재 작성중인 신청서를 저장하시겠습니까?
                    </span>
                    <span class="popup_btn_wrap">
                        <span class="popup_btn delete_btn">삭제</span>
                        <span class="popup_btn save_btn">저장</span>
                    </span>
                </span> -->
                <span class="popup_wrap ordering_write_confirm_popup">
                    <span class="popup_text_wrap">
                        현재 내용으로 발주 신청하시겠습니까?
                    </span>
                    <span class="popup_btn_wrap">
                        <span class="popup_btn cancle_btn">취소</span>
                        <span class="popup_btn confirm_btn">신청</span>
                    </span>
                </span>

                <span class="popup_wrap ordering_result_success_popup">
                    <span class="popup_text_wrap">발주가 정상적으로 신청되었습니다
                        담당자 승인 후 출고 진행됩니다</span>
                    <span class="popup_btn_wrap">
                        <span class="popup_btn popup_btn_full result_btn ordering_success">확인</span>
                    </span>
                </span>
                <span class="popup_wrap ordering_result_error_popup">
                    <span class="popup_text_wrap">
                        발주 신청에 실패했습니다.
                        지속적으로 오류 발생 시 관리자에게 문의하세요.</span>
                    <span class="popup_btn_wrap">
                        <span class="popup_btn popup_btn_full result_btn">확인</span>
                    </span>
                </span>
                <!-- 처리 중 로딩 팝업 -->
                <div id="loadingPopup" class="loading-overlay" style="display:none;">
                    <div class="loading-content">
                        <div class="spinner"></div>
                        <p>발주 신청을 처리 중입니다...</p>
                    </div>
                </div>

            </body>

            <!-- (필수) Toss Payments v2 Widgets SDK -->
            <script src="https://js.tosspayments.com/v2/standard"></script>
            <script>
                const contextPath = "${pageContext.request.contextPath}";
                const csrfHeaderName = "${_csrf.headerName}";
                const csrfToken = "${_csrf.token}";


                // 금액 정리 함수
                const cleanNumber = (v) => Number(String(v).replace(/[^\d]/g, "") || 0);
                const chargeInput = document.querySelector(".last_price");

                // (테스트) 클라이언트 키
                const clientKey = "test_gck_docs_Ovk5rk1EwkEbP0W43n07xlzm";
                const tossPayments = TossPayments(clientKey);

                // 고객 식별
                const widgets = tossPayments.widgets({ customerKey: ("user-" + Date.now().toString(36)) });

                // 성공/실패 리다이렉트 URL (절대경로) 외부 api 이용시 절대경로 사용
                const origin = location.protocol + "//" + location.host;
                const ctxSafe = "<c:out value='${pageContext.request.contextPath}'/>" || "";
                const baseUrl = origin + (ctxSafe === "/" ? "" : ctxSafe);

                const successUrl = baseUrl + "/pharmacist/ordering/write/success";
                const failUrl = baseUrl + "/pharmacist/ordering/write/fail";

                // 위젯 최초 렌더
                (async () => {
                    await widgets.setAmount({ currency: "KRW", value: 0 });
                    await Promise.all([
                        widgets.renderPaymentMethods({ selector: "#payment-method", variantKey: "DEFAULT" }),
                        widgets.renderAgreement({ selector: "#agreement", variantKey: "AGREEMENT" })
                    ]);
                })();

                // 금액 변경마다 위젯 금액 반영 
                const observer = new MutationObserver(async (mutations) => {
                    for (const mutation of mutations) {
                        if (mutation.type === "childList" || mutaion.type === "characterData") {
                            const val = cleanNumber(chargeInput.textContent);
                            await widgets.setAmount({ currency: "KRW", value: val });
                        }
                    }
                });
                observer.observe(chargeInput, { characterData: true, childList: true, subtree: true });
                // 결제 버튼 → requestPayment
                async function requestPayment() {
                    // 일반결제 시에만 진행
                    const prepaymentTab = document.querySelector(".pay_tab_on").textContent;
                    if (prepaymentTab !== "일반결제") {
                        return;
                    }
                    const amount = cleanNumber(chargeInput.textContent);
                    if (amount <= 0) { alert("결제 금액이 없습니다."); return; }

                    // 마지막으로 위젯 금액 확정
                    await widgets.setAmount({ currency: "KRW", value: amount });
                    console.log("requestPament(), successUrl: ", successUrl);
                    const orderId = "PAYMENT_" + Date.now().toString(36) + "_" + Math.random().toString(36).slice(2, 8);
                    // 현재 페이지 정보 sessionStorage에 저장
                    // 발주목록에 담은 약 정보, 요청사항, 발주 방식, 포인트 사용금액, 결제 방식(일반 결제)
                    await widgets.requestPayment({
                        orderId,
                        // 결제 상품 내역, 예시 : 타이레놀 외 2건
                        orderName: "일반결제",
                        successUrl, // GET 요청
                        failUrl,
                        customerEmail: "${bcncVO.member.userEmail}",
                        customerName: "${bcncVO.bcncParmacstNm}",
                    });
                }

                // 성공/실패 리다이렉트 도착 시 승인 API 호출/알림 처리
                (function handleResultOnSameJsp() {
                    const path = location.pathname || "";
                    if (path.indexOf("/pharmacist/ordering/write/success") === 0) {
                        const sp = new URLSearchParams(location.search);
                        const paymentKey = sp.get("paymentKey");
                        const orderId = sp.get("orderId");
                        const amount = Number(sp.get("amount") || "0");
                        console.log("결제 성공 리다이렉트 도착", { paymentKey, orderId, amount });

                        // fetch(ctxSafe + "/pharmacist/pharmpoint/confirm", {
                        //     method: "POST",
                        //     headers: { "Content-Type": "application/json" },
                        //     body: JSON.stringify({ paymentKey, orderId, amount })
                        // })
                        //     .then(r => r.json().then(j => ({ ok: r.ok, json: j })))
                        //     .then(ret => {
                        //         if (!ret.ok) {
                        //             const msg = (ret.json && ret.json.message) || "승인 실패";
                        //             const code = (ret.json && ret.json.code) || "UNKNOWN";
                        //             alert("결제 승인 실패: " + msg + " (" + code + ")");
                        //             location.replace(failUrl + "?code=" + encodeURIComponent(code) + "&message=" + encodeURIComponent(msg));
                        //             return;
                        //         }
                        //         alert("결제가 정상 승인되었습니다.\n금액: " + amount.toLocaleString() + "원");
                        //         location.replace(baseUrl + "/pharmacist/pharmpoint/point");
                        //     })
                        //     .catch(() => {
                        //         alert("네트워크 오류로 승인 처리에 실패했습니다.");
                        //         location.replace(failUrl + "?code=NETWORK&message=" + encodeURIComponent("네트워크 오류"));
                        //     });
                    } else if (path.indexOf(failUrl) === 0) {
                        const sp = new URLSearchParams(location.search);
                        const cd = sp.get("code") || "UNKNOWN";
                        const msg = sp.get("message") || "결제가 취소되었거나 실패하였습니다.";
                        alert("결제 실패\n코드: " + cd + "\n사유: " + msg);
                        const orderingFormData = sessionStorage.getItem("orderingFormData");
                        renderOrderingForm(orderingFormData);
                        sessionStorage.removeItem("orderingFormData");
                        history.replaceState(null, "", baseUrl + "/pharmacist/pharmpoint/point");
                    }
                })();
            </script>
            <script
                src="${pageContext.request.contextPath}/resources/pharmacist/js/ordering/write/write_API_Service.js"></script>
            <script
                src="${pageContext.request.contextPath}/resources/pharmacist/js/ordering/write/write_UI_Rendering.js"></script>
            <script
                src="${pageContext.request.contextPath}/resources/pharmacist/js/ordering/write/write_Events.js"></script>

        </html>