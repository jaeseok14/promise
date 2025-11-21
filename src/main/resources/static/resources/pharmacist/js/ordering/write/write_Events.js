$(function () {
	// 간편 결제 탭 드러내기
    $(".prepayment_tab_wrap").show();
 	// Toss UI 포함 div 영역 보이기 (예: #tossPaymentContainer)
    $("#payment-method, #agreement").show();
 	// Toss 위젯 UI 재렌더
    widgets.renderPaymentMethods({ selector: "#payment-method", variantKey: "DEFAULT" });
    widgets.renderAgreement({ selector: "#agreement", variantKey: "AGREEMENT" });
    // 팝업의 버튼 클릭: 팝업 숨기기
    $(".popup_btn").click(function () {
        $(".ordering_write_cancle_popup").hide();
        $(".ordering_write_confirm_popup").hide();
        $(".ordering_result_success_popup").hide();
        $(".ordering_result_error_popup").hide();
    });
    // 우상단 버튼-------------------------------------------------------------------------------------------
    // 우상단 취소 버튼 클릭: 삭제 또는 저장(현재 작성 중인 발주 신청 내용) 팝업 보여줌
    $(".ordering_cancle_btn").click(function () {
        $(".ordering_write_cancle_popup").show();
    });
    // 삭제 버튼 클릭: 발주 관리 내역으로 이동
    $(".delete_btn").click(function () {
        location.href = "/pharmacist/ordering/management";
    });

    // 저장 버튼 클릭: 거래처 장바구니에 저장
    $(".save_btn, .ordering_save_btn").click(async function () {
        const result = await insertBcncCart();
        if (result) {
            const now = new Date();
            $("#save_dt").text(now);
            $(".save_error").hide();
            $(".save_dt_wrap").show();
        } else {
            $(".save_dt_wrap").hide();
            $(".save_error").show();
        }
    });

    // 불러오기 버튼 클릭: 거래처 장바구니에서 불러와 데이터 채우기
    $(".ordering_load_btn").on("click", async function () {
        const result = await getAndRenderingBcncCart();
        if (!result) {
            alert("불러올 데이터가 없습니다.");
        }
    });

    // 의약품 검색 및 발주 목록--------------------------------------------------------------------------------

    // 약품명 검색 돋보기 아이콘 클릭: 
    $("#ordering_write_search_btn").click(async function () {
        await handleDrugSearchEvent();
    });
    // 엔터 입력시 약품 검색
    $("#ordering_write_search_prduct_nm").on("keydown", async function (e) {
        if (e.key === "Enter") {
            await handleDrugSearchEvent();
        }
    })
    // 검색 목록에서 약품 선택 시 발주건 목록에 추가하기
    $("#ordering_drug_info_container").on("click", ".ordering_drug_info_select_btn", function () {
        const prductNo = $(this).data("prduct-no");
        const prductMakr = $(this).data("prduct-makr");
        const prductNm = $(this).data("prduct-nm");
        const prductSlePc = $(this).data("prduct-sle-pc");
        const mdcinSn = $(this).data("mdcin-sn");
        const mdcinOrderMxmmQy = $(this).data("mdcin-order-mxmm-qy");
        const totalQy = $(this).data("total-qy");
        const prductInfo = {
            prductNo,
            prductMakr,
            prductNm,
            prductSlePc,
            mdcinSn,
            mdcinOrderMxmmQy,
            totalQy
        }
        renderOrderingFormListContainer(prductInfo);

        calculResultPriceAndPrductQy();
    });
    // 발주건 목록에서 휴지통 클릭 시 해당 목록 제거(remove)
    $(".ordering_form_list_container").on("click", ".ordering_form_list_delete", function () {
        $(this).closest(".ordering_form_list_con").remove();
        calculResultPriceAndPrductQy();
    })
    // 발주건 목록에서 +,- 클릭 시 수량 바꾸기
    $(".ordering_form_list_container").on("click", ".ordering_form_list_qty_btn", function () {
        const $qtyWrap = $(this).closest(".ordering_form_list_qty_wrap");
        const $qtyNum = $qtyWrap.find(".ordering_form_list_qty_num");
        const $mxmmQty = $qtyWrap.find(".ordering_form_list_order_mxmm_qy");

        let qtyVal = parseInt($qtyNum.val());

        const mxmmQtyNumFormatted = $mxmmQty.text().match(/[0-9,]+/);
        const mxmmQtyNum = mxmmQtyNumFormatted ? mxmmQtyNumFormatted[0].replaceAll(",", "") : null;

        if ($(this).hasClass("minus_btn")) { // 마이너스 버튼 클릭 시
            qtyVal = Math.max(1, qtyVal - 1);
        } else { // 플러스 버튼 클릭 시
            if (mxmmQtyNum !== null) {
                qtyVal = Math.min(mxmmQtyNum, qtyVal + 1);
            } else {
                qtyVal = qtyVal + 1;
            }
        }
        $qtyNum.val(qtyVal);
        orderingFormListQtyBtnClassModify($qtyNum);
        calculResultPriceAndPrductQy();
    })
    // 발주건 목록에서 수량 직접 변경 시 유효성 검사하기
    $(".ordering_form_list_container").on("focusout", ".ordering_form_list_qty_num", function () {
        const $qtyWrap = $(this).closest(".ordering_form_list_qty_wrap");
        const $qtyNum = $qtyWrap.find(".ordering_form_list_qty_num");
        const $mxmmQty = $qtyWrap.find(".ordering_form_list_order_mxmm_qy");

        const qtyNum = $qtyNum.val().trim();

        const mxmmQtyNumFormatted = $mxmmQty.text().split(":")[1].trim();
        const mxmmQtyNum = mxmmQtyNumFormatted ? parseInt(mxmmQtyNumFormatted.replaceAll(",", ""), 10) : null;

        console.log("수량 직접 변경 유효성 검사 전 orderingFormListQtyNum : ", qtyNum);
        console.log("수량 직접 변경 유효성 검사 orderMxmmQy : ", mxmmQtyNum);
        // 숫자인지 검사
        if (!/^\d+$/.test(qtyNum)) {
            alert("숫자만 입력 가능합니다.");
            const valNum = qtyNum.match(/\d+/);
            if (valNum) {
                if (valNum > 0) {
                    $qtyNum.val(valNum);
                } else {
                    $qtyNum.val(1);
                    $qtyNum.focus();
                }
            } else {
                $qtyNum.val(1);
                $qtyNum.focus();
            }
            return;
        }
        // 발주 가능 최대 수량보다 적은지 검사
        if (qtyNum > mxmmQtyNum) {
            alert("발주 가능 최대 수량을 초과할 수 없습니다.");
            $qtyNum.val(mxmmQtyNum);
            $qtyNum.focus();
            return;
        }
        // 1이면 -버튼 비활성화, 1보다 크면 -버튼 활성화, 발주 가능 최대 수량과 같으면 +버튼 비활성화, 작으면 +버튼 활성화
        orderingFormListQtyBtnClassModify($qtyNum);
        calculResultPriceAndPrductQy();
    })

    // 발주 방식, 포인트 사용, 결제 방식 선택--------------------------------------------------------------------
    // 단건발주 선택 클릭: 결제일자 선택버튼 숨기기
    $(".type_tab").click(function () {
        $(".ordering_payment_type_tab").removeClass("type_tab_on");
        $(this).addClass("type_tab_on");
        $(".auto_ordering_select").text("결제 일자");
        $("#atmc_order_begin_de").val("");
        $(".auto_ordering_select_wrap").hide();
        // 일반 결제 활성화
        // $(".prepayment").removeClass("disabled");
    });
    // 자동발주 선택 클릭: 결제일자 선택버튼 보이기
    $(".auto_type_tab").click(function () {
        $(".ordering_payment_type_tab").removeClass("type_tab_on");
        $(this).addClass("type_tab_on");
        $(".auto_ordering_select_wrap").show();
        // 후불결제 자동 선택 및 일반 결제 비활성화
        // $(".prepayment_tab_wrap").hide();
        // $(".prepayment_tab").removeClass("prepayment_tab_on");
        // $(".ordering_payment_pay_tab").removeClass("pay_tab_on");
        // $(".pay_tab").addClass("pay_tab_on");
        // $(".prepayment").addClass("disabled");
    });
    // 자동발주 결제 일자 옵션 선택 목록 열기/닫기
    $(".auto_ordering_select").click(function () {
        $(".auto_ordering_option_wrap").slideToggle();
    });
    // 자동발주 결제 일자 옵션 선택 클릭 시 텍스트 반영 + 목록 닫기
    $(".auto_ordering_option").click(function () {
        var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
        $(".auto_ordering_select").text(selectedText); // 선택된 텍스트로 변경
        $("#atmc_order_begin_de").val(selectedText);   // 선택된 텍스트 input tag에 담기
        $(".auto_ordering_option_wrap").slideUp(); // 옵션 목록 닫기
    });
    // 포인트 클릭 이벤트
    $("#ordering_payment_input_point").on("click focus", function () {
        const $paymentInputPoint = $("#ordering_payment_input_point");
        const pointFormatted = $paymentInputPoint.val();
        const point = pointFormatted == "" ? "" : parseInt(pointFormatted.replaceAll(",", ""));
        $paymentInputPoint.val(point);
        $paymentInputPoint.select();
    });
    // 포인트 포커스아웃 이벤트
    $("#ordering_payment_input_point").on("focusout", function () {
        const $paymentInputPoint = $("#ordering_payment_input_point");
        const $paymentMyPoint = $("#ordering_payment_my_point");
        const $setlePcPoint = $("#setle_pc_point");
        const $usePoint = $(".use_point");
        const point = $paymentInputPoint.val();
        const myPoint = $paymentMyPoint.val();
        // 100원보다 적으면 알림
        if (point != "" && parseInt(point) < 100) {
            $paymentInputPoint.val("");
            alert("포인트는 100원 이상부터 사용가능합니다.");
            $paymentInputPoint.focus();
            return;
        }
        // 숫자가 아니면 알림
        if (point != "" && !/^\d+$/.test(point)) {
            if (parseInt(point, 10)) {
                $paymentInputPoint.val(parseInt(point, 10));
            } else {
                $paymentInputPoint.val("");
            }
            alert("포인트는 숫자만 입력해주세요.");
            $paymentInputPoint.focus();
            return;
        }
        // 보유 포인트보다 많은 값 입력 시 보유 포인트로 깎기
        if (parseInt(point) > parseInt(myPoint)) {
            $paymentInputPoint.val(myPoint);
            alert("보유한 포인트만 사용할 수 있습니다.");
            $paymentInputPoint.focus();
            return;
        }
        $setlePcPoint.val(point);   // 유효성 검사 통과한 값 input:hidden에 저장

        calculResultPriceAndPrductQy();
    });
    // 일반결제 버튼 클릭: 간편결제 선택 버튼 보이기
    $(".prepayment").click(function () {
        // 후불 금액 숨기기
        $(".ordering_payment_notpay_wrap").hide();
        // 일반 결제 탭 활성화
        $(".ordering_payment_pay_tab").removeClass("pay_tab_on");
        $(this).addClass("pay_tab_on");
        // 간편 결제 탭 드러내기
        $(".prepayment_tab_wrap").show();
        // Toss UI 포함 div 영역 보이기 (예: #tossPaymentContainer)
        $("#payment-method, #agreement").show();
        // Toss 위젯 UI 재렌더
        widgets.renderPaymentMethods({ selector: "#payment-method", variantKey: "DEFAULT" });
        widgets.renderAgreement({ selector: "#agreement", variantKey: "AGREEMENT" });
    });
    // 후불결제 버튼 클릭: 간편결제 선택 버튼 숨기기
    $(".pay_tab").click(function () {
        // 후불 금액 드러내기
        $(".ordering_payment_notpay_wrap").show();
        // 후불결제 탭 활성화
        $(".ordering_payment_pay_tab").removeClass("pay_tab_on");
        $(this).addClass("pay_tab_on");
        // 일반결제 탭 숨기기
        $(".prepayment_tab_wrap").hide();
        $(".prepayment_tab").removeClass("prepayment_tab_on");
    });
    // 간편결제 선택 클릭: UI 활성화
    $(".prepayment_tab").click(function () {
        $(".prepayment_tab").removeClass("prepayment_tab_on");
        $(this).addClass("prepayment_tab_on");
    });

    // 발주 진행 --------------------------------------------------------------------------------------------
    // 발주 진행 버튼 클릭: 발주 확인 팝업 보이기
    $(".ordering_payment_btn").click(function () {
        $(".ordering_write_confirm_popup").show();
    });
    // 유효성 검사 및 발주, 팝업 노출(담당자 승인 후 출고 진행됩니다.)
    $(".confirm_btn").click(async function () {
        if ($(".pay_tab_on").text().trim() === "일반결제") {
            const orderingFormData = htmlToJson("sessionSave");
            const bcncOrderVO = htmlToJson("ordering");
            sessionStorage.setItem("orderingFormData", JSON.stringify(orderingFormData));
            sessionStorage.setItem("bcncOrderVO", JSON.stringify(bcncOrderVO));
            requestPayment();
            return;
        }
        $(".ordering_write_confirm_popup").hide();
        $("#loadingPopup").show();
        try {
            const result = await orderingWrite();
            console.log("result", result);
            if (result != undefined) {
                setTimeout(function () {
                    $("#loadingPopup").hide();
                    if (result == "success") {
                        $(".ordering_result_success_popup").show();
                    } else {
                        $(".ordering_result_error_popup").show();
                    }
                }, 300);
            }
        } catch (e) {
            $("#loadingPopup").hide();
        }
    });
    //발주 성공 팝업 확인 버튼 클릭 시 발주관리 화면으로 이동
    $(".ordering_success").on("click", function () {
        location.href = "/pharmacist/ordering/management";
    });
})

// 약품 목록 검색 함수
async function handleDrugSearchEvent() {
    const prductNm = $("#ordering_write_search_prduct_nm").val();
    console.log("돋보기 아이콘 클릭 prductNm : " + prductNm);
    if (prductNm.length < 2) {
        renderOrderingDrugInfoContainer("약품명은 2자 이상 입력하여 검색해주세요!");
        return;
    }
    const result = await getAndRenderPrductList(prductNm);
    console.log("getAndRenderPrductList 결과 : ", result);
    // result : dataList, noContent, serverError 중 1가지
    renderOrderingDrugInfoContainer(result);
}