// 1,234,567원 ->1234567
function formattedStrToNumber(formattedStr) {
    try {
        const regex = /^\d{1,3}(,\d{3})*원$/;
        if (typeof formattedStr === "number") {
            return formattedStr;
        }
        if (regex.test(formattedStr)) {
            const parsed = parseInt(formattedStr.replaceAll(",", "").replace(/[^\d.-]/g, ""), 10);
            return isNaN(parsed) ? null : parsed;
        }
        if (formattedStr == "" || formattedStr == null) {
            throw new Error("필수 입력 값으로 빈 값이 입력되었습니다.");
        }
        throw new Error("변환할 수 없는 문자열이 입력되었습니다.");
    } catch (error) {
        console.error(`입력된 값 : ${formattedStr == null ? "NULL" : formattedStr == "" ? "EMPTY_SPACE" : formattedStr}`);
        console.log(error.stack);
    }
}
// 1234567 -> 1,234,567원
function numberToFormattedStr(value) {
    try {
        if (isNaN(value)) {
            throw new Error("숫자타입을 입력해야 합니다.")
        }
        if (typeof value === "string") {
            throw new Error("매개변수로 문자열이 입력되었습니다.");
        }
        if (typeof value === "number") {
            return value.toLocaleString('ko-KR') + "원";
        }
        if (value == "" || value == null) {
            throw new Error("필수 입력 값으로 빈 값이 입력되었습니다.");
        }
        throw new Error("숫자, 문자가 아닌 매개변수가 입력되었습니다.");
    } catch (e) {
        console.error(`입력된 값 : ${value == null ? "NULL" : value == "" ? "EMPTY_SPACE" : value}`);
        console.log(e.stack);
    }
}
// 검색어를 포함하는 약품 목록 검색 결과 렌더링
function renderOrderingDrugInfoContainer(dataList) {
    /* 
        dataList: [
            prductVO:{
                prductMakr, // 제조사
                prductNm, // 제품명
                prductNo, // 제품번호
                prductSlePc, // 판매가
                mdcinSn, // 품목일련번호(MDCIN.prductNo = PRDUCT.prductNo)
                mdcinOrderMxmmQy, // 발주 가능 최대 수량
                totalQy // 총 재고 수량
            }
        ],
    }*/
    const $orderingDrugInfoContainer = $("#ordering_drug_info_container");
    $orderingDrugInfoContainer.empty();
    if (Array.isArray(dataList)) {
        dataList.forEach(prductVO => {
            console.log("조회된 prductVO : ", prductVO);
            const row = `
                <span class="ordering_drug_info_con">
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
                            data-prduct-sle-pc="${prductVO.prductSlePc}"
                            data-mdcin-sn="${prductVO.mdcinSn}"
                            data-mdcin-order-mxmm-qy="${prductVO.mdcinOrderMxmmQy}"
                            data-total-qy="${prductVO.totalQy}"                         
                        >
                            <span>
                                선택
                            </span>
                        </span>
                    </span>
                </span>
            `
            $orderingDrugInfoContainer.append(row);
        })
    } else {
        console.log("dataList : ", dataList);
        const noDataRow = `
           <span class="ordering_drug_info_con">
                <span class="ordering_drug_info_left">
                    <span class="ordering_drug_info_name">
                        ${dataList}
                    </span>
                </span>
            </span>
        `;
        const defaultRow = `
        <span class="ordering_drug_info_con">
                <span class="ordering_drug_info_left">
                    <span class="ordering_drug_info_name">
                        의약품을 검색해주세요.
                    </span>
                </span>
            </span>
        `;

        $orderingDrugInfoContainer.append(noDataRow);
        setTimeout(function () {
            $orderingDrugInfoContainer.html("");
            $orderingDrugInfoContainer.append(defaultRow);
        }, 3000);
    }
};
// 선택한 약품 발주 목록에 렌더링
function renderOrderingFormListContainer(prductInfo) {
    // const prductInfo = {
    //         prductNo,
    //         prductMakr,
    //         prductNm,
    //         prduct_sle_pc,
    //         mdcinSn,
    //         mdcinOrderMxmmQy,
    //         totalQy
    //     }
    const $orderingFormListContainer = $(".ordering_form_list_container");
    let flag = true;
    const newMdcinSn = prductInfo.mdcinSn;
    console.log("newMdcinSn : ", newMdcinSn);
    const mdcinSns = $orderingFormListContainer.find(".ordering_form_list_num").map(function () {
        return $(this).text();
    }).get();
    for (const mdcinSn of mdcinSns) {
        console.log("mdcinSn : ", mdcinSn);
        if (mdcinSn.trim() === `[${newMdcinSn}]`) {
            flag = !flag;
            alert("이미 추가된 의약품입니다.");
            break;
        }
    }
    if (flag) {
        const localePc = prductInfo.prductSlePc.toLocaleString();
        let orderMxmmQy = 0;
        console.log("기본 발주 가능 최대 수량 mdcinOrderMxmmQy : ", prductInfo.mdcinOrderMxmmQy);
        console.log("재고 수량 totalQy : ", prductInfo.totalQy);
        // 발주 가능 최대 수량이 존재하면 발주 가능 최대 수량과 재고 수량 중 작은 값을 발주 가능 최대 수량값으로 설정
        if (prductInfo.mdcinOrderMxmmQy) {
            orderMxmmQy = prductInfo.mdcinOrderMxmmQy < prductInfo.totalQy ? prductInfo.mdcinOrderMxmmQy : prductInfo.totalQy;
        } else {
            orderMxmmQy = prductInfo.totalQy;
        }
        console.log("설정된 발주 가능 최대 수량 orderMxmmQy : ", orderMxmmQy);
        console.log("판매가 : ", prductInfo.prductSlePc);
        const orderMxmmQyFormatted = orderMxmmQy.toLocaleString();

        const row = `
            <span class="ordering_form_list_con">
                <input type="hidden" value="${prductInfo.prductNo}" class="prductInfo_prductNo"/>
                <span class="ordering_form_list_brand">
                    ${prductInfo.prductMakr}
                    <span class="ordering_form_list_delete">
                        <img src="${contextPath}/resources/pharmacist/img/icon/trash.svg" alt="삭제하기"/>
                    </span>
                </span>
                <span class="ordering_form_list_name">
                    <span class="ordering_form_list_num">
                        [${prductInfo.mdcinSn}]
                    </span>
                    ${prductInfo.prductNm}
                </span>
                <span class="ordering_form_list_qty_wrap">
                    <span class="ordering_form_list_qty_box">
                        <span class="ordering_form_list_qty_btn minus_btn disabled">-</span>
                        <input type="text" class="ordering_form_list_qty_num" value="1"/>
                        <span class="ordering_form_list_qty_btn plus_btn">+</span>
                    </span>
                    <span class="ordering_form_list_order_mxmm_qy">발주 가능 최대 수량 : ${orderMxmmQyFormatted}개</span>
                    <span class="ordering_form_list_price">${localePc}원</span>
                    <input type="hidden" value="${prductInfo.prductSlePc}" class="prductInfo_prductSlePc"/>
                </span>
            </span>
        `;
        $orderingFormListContainer.append(row);
    }
}
// 발주건 약품 목록 -,+ 버튼 비활성화 및 현재 약품 총 금액 변경하기
function orderingFormListQtyBtnClassModify($formListQtyNum) {
    const $formListCon = $formListQtyNum.closest(".ordering_form_list_con");    // 해당 약품 컨테이너 태그
    const $formListPrice = $formListCon.find(".ordering_form_list_price");      // 해당 약품 총 금액 태그
    const $formListOrderMxmmQy = $formListCon.find(".ordering_form_list_order_mxmm_qy");
    const $minusBtn = $formListCon.find(".minus_btn");
    const $plusBtn = $formListCon.find(".plus_btn");

    const qtyNum = $formListQtyNum.val();                               // 현재 약품 선택 개수

    const mxmmQtyNumFormatted = $formListOrderMxmmQy.text().split(":")[1].trim();
    const formListOrderMxmmQy = mxmmQtyNumFormatted ? parseInt(mxmmQtyNumFormatted.replaceAll(",", ""), 10) : null;  // 발주 가능 최대 수량

    // const formListOrderMxmmQyFormattedStr = $formListOrderMxmmQy.text();
    // console.log("formListOrderMxmmQyFormattedStr : ", formListOrderMxmmQyFormattedStr == null ? "null" : formListOrderMxmmQyFormattedStr == "" ? "empty" : formListOrderMxmmQyFormattedStr)
    // const formListOrderMxmmQy = formattedStrToNumber(formListOrderMxmmQyFormattedStr);  // 발주 가능 최대 수량

    // -,+ 버튼 활성화 / 비활성화 하기-----------------------------------------------------------------------
    if (qtyNum == 1) {
        $minusBtn.addClass("disabled");
    } else {
        $minusBtn.removeClass("disabled");
    }
    if (formListOrderMxmmQy !== null) {
        if (qtyNum == formListOrderMxmmQy) {
            $plusBtn.addClass("disabled");
        } else {
            $plusBtn.removeClass("disabled");
        }
    } else {
        $plusBtn.removeClass("disabled");
    }

    // 현재 약품 총 금액 변경하기 ---------------------------------------------------------------------------
    const prductSlePc = $formListCon.find(".prductInfo_prductSlePc").val(); // 현재 약품 개당 가격
    console.log("선택 약품 개당 가격 : ", prductSlePc);
    console.log("선택 약품 선택 개수 : ", qtyNum);

    const prductPrice = Number(prductSlePc) * Number(qtyNum);   // 현재 약품 총 금액, 형식 : 1234567
    const prductPriceFormatted = prductPrice.toLocaleString();  // 현재 약품 총 금액, 형식 : 1,234,567
    console.log("선택 약품 총 금액 : ", prductPrice);
    console.log("선택 약품 총 금액(로케일) : ", prductPriceFormatted);

    // 변경된 현재 약품 총 금액 반영
    $formListPrice.text(`${prductPriceFormatted}원`);

}
// 발주건 개수, 발주 목록 총 금액, 포인트, 총 결제 금액, 후불 금액 업데이트하기
function calculResultPriceAndPrductQy() {
    const $formListContainer = $(".ordering_form_list_container");
    const $formNum = $(".ordering_form_num");                           // 발주건 (약품 종류 개수) <span>
    const $formResultPrice = $("#ordering_form_result_price");          // 의약품 총 금액 <span>
    const $paymentResultPrice = $("#ordering_payment_result_price");    // 총 금액 <span>
    const $paymentInputPoint = $("#ordering_payment_input_point");          // 포인트 입력 <input>
    const $usePoint = $(".use_point");                                      // 사용한 포인트 <span>
    const $setlePcPoint = $("#setle_pc_point");                         // 사용 포인트 <input:hidden>
    const $lastPrice = $(".last_price");                                // 총 결제 금액 <span>
    const $paymentNotpayPrice = $(".ordering_payment_notpay_price");    // 후불 금액 <span>
    // 발주 신청 대기 중인 약품들의 약품별 총 금액('1,234,567원')의 배열 가져오기
    const formListPriceFormattedTextArr = $formListContainer.find(".ordering_form_list_price").map(function () {
        return $(this).text();
    }).get();

    // 약품별 금액 배열에서 의약품 총 금액과 전체 약품 종류 개수 추출
    let resultPrice = 0;                                                                // 의약품 총 금액 = 총 금액
    let prductTypeCount = 0;

    for (const formListPriceFormattedText of formListPriceFormattedTextArr) {
        const formListPriceTextArr = formListPriceFormattedText.match(/[0-9,]+/);
        const prductTotalPrice = Number(formListPriceTextArr[0].replaceAll(",", ""));
        resultPrice += prductTotalPrice;
        prductTypeCount++;
    }
    const point = $setlePcPoint.val();

    const usePoint = parseInt(point != "" ? point : 0); // 사용 포인트 1234567
    // 총 결제 금액(= 후불 금액) = 총 금액 - 사용 포인트
    const totalPrice = resultPrice - usePoint;      // 총 결제 금액(= 후불 금액) 1234567
    if (totalPrice < 0) {
        if (resultPrice) {
            $setlePcPoint.val(resultPrice);
        } else {
            $setlePcPoint.val("");
        }
        // point = $setlePcPoint.val();
        calculResultPriceAndPrductQy();
        return;
    }

    const resultPriceFormatted = resultPrice.toLocaleString();          // 의약품 총 금액, 총 금액 1,234,567
    const totalPriceFormatted = totalPrice.toLocaleString();            // 총 결제 금액(= 후불 금액) 1,234,567

    const pointFormattedStr = point == "" ? "" : parseInt(point).toLocaleString() + " pt";              // 포인트사용 1,234,567 pt
    const resultPriceFormattedStr = `${resultPriceFormatted}원`;                                        // 의약품 총 금액, 총 금액 1,234,567원
    const pointUseFormattedStr = point == "" ? "-0pt" : "-" + parseInt(point).toLocaleString() + "pt";  // 포인트 -1,234,567pt
    const totalPriceFormattedStr = `${totalPriceFormatted}원`;                                          // 총 결제 금액(= 후불 금액) 1,234,567원

    $formNum.text(`발주건 (${prductTypeCount})`);                        // 발주건 (1234567)
    $paymentInputPoint.val(pointFormattedStr);                          // 포인트사용 1,234,567 pt
    $formResultPrice.text(resultPriceFormattedStr);                     // 의약품 총 금액 1,234,567원
    $paymentResultPrice.text(resultPriceFormattedStr);                  // 총 금액 1,234,567원
    $usePoint.text(pointUseFormattedStr);                               // 포인트 -1,234,567pt
    $lastPrice.text(totalPriceFormattedStr);                            // 총 결제 금액 1,234,567원
    $paymentNotpayPrice.text(totalPriceFormattedStr);                  // 후불 금액 1,234,567원
}

function renderOrderingForm(orderingFormData) {
    if (!orderingFormData) { return; }
    // const orderingFormData = {
    //     bcnc_order_requst_cn: bcnc_order_requst_cn, // 요청사항
    //     type_tab_on: type_tab_on, // 발주 방식
    //     auto_ordering_select: auto_ordering_select, // 자동 발주 선택 시 결제일자
    //     ordering_payment_input_point: ordering_payment_input_point, // 사용한 포인트 값 1,234,567 pt
    //     setle_pc_point: setle_pc_point, // 사용한 포인트 값 1234567
    //     bcncOrderDetailList: bcncOrderDetailList, // 발주 목록
    // };

    // 요청사항 textarea 복원
    const bcnc_order_requst_cn = document.querySelector("#bcnc_order_requst_cn");
    if (bcnc_order_requst_cn) {
        bcnc_order_requst_cn.value = orderingFormData.bcnc_order_requst_cn || "";
    }

    // 발주 방식 탭 활성화 (type_tab_on 텍스트 기준)
    const orderTypeElements = document.querySelectorAll(".ordering_payment_type_tab.type_tab, .ordering_payment_type_tab.auto_type_tab");
    orderTypeElements.forEach(el => {
        if (el.textContent.trim() === orderingFormData.type_tab_on) {
            el.classList.add("type_tab_on"); // 활성화 클래스 추가
        } else {
            el.classList.remove("type_tab_on"); // 비활성화 클래스 제거
        }
    });

    // 자동 발주 선택 시 결제일자 텍스트 복원 및 보이기
    const auto_ordering_select_el = document.querySelector(".auto_ordering_select");
    if (auto_ordering_select_el) {
        if (orderingFormData.type_tab_on === "자동발주") {
            auto_ordering_select_el.textContent = orderingFormData.auto_ordering_select || "";
            document.querySelector(".auto_ordering_select_wrap").style.display = "inline-block";
        }
    }

    // 사용한 포인트 값 input 복원
    const ordering_payment_input_point = document.querySelector("#ordering_payment_input_point");
    if (ordering_payment_input_point) {
        ordering_payment_input_point.value = orderingFormData.ordering_payment_input_point || "";
    }
    const setle_pc_point = document.querySelector("#setle_pc_point");
    if (setle_pc_point) {
        setle_pc_point.value = orderingFormData.setle_pc_point || "";
    }

    // 발주 목록 복원 (bcncOrderDetailList)
    document.querySelector(".ordering_form_list_container").innerHTML = ""; // 기존 목록 초기화
    if (!Array.isArray(orderingFormData.bcncOrderDetailList)) { return; }
    if (orderingFormData.bcncOrderDetailList.length === 0) { return; }
    // bcncOrderDetailList.push({
    //     prductNo,
    //     prductMakr,
    //     mdcinSn,
    //     prductNm,
    //     qty: Number(qty),
    //     maxQtyText,
    //     priceText,
    //     prductSlePc: Number(prductSlePc)
    // });
    let row = "";
    orderingFormData.bcncOrderDetailList.forEach(prductInfo => {
        row += `
            <span class="ordering_form_list_con">
                <input type="hidden" value="${prductInfo.prductNo}" class="prductInfo_prductNo"/>
                <span class="ordering_form_list_brand">
                    ${prductInfo.prductMakr}
                    <span class="ordering_form_list_delete">
                        <img src="${contextPath}/resources/pharmacist/img/icon/trash.svg" alt="삭제하기"/>
                    </span>
                </span>
                <span class="ordering_form_list_name">
                    <span class="ordering_form_list_num">
                        [${prductInfo.mdcinSn}]
                    </span>
                    ${prductInfo.prductNm}
                </span>
                <span class="ordering_form_list_qty_wrap">
                    <span class="ordering_form_list_qty_box">
                        <span class="ordering_form_list_qty_btn minus_btn disabled">-</span>
                        <input type="text" class="ordering_form_list_qty_num" value="${prductInfo.qty}"/>
                        <span class="ordering_form_list_qty_btn plus_btn">+</span>
                    </span>
                    <span class="ordering_form_list_order_mxmm_qy">${prductInfo.maxQtyText}</span>
                    <span class="ordering_form_list_price">${prductInfo.priceText}</span>
                    <input type="hidden" value="${prductInfo.prductSlePc}" class="prductInfo_prductSlePc"/>
                </span>
            </span>
        `;
    });
    document.querySelector(".ordering_form_list_container").innerHTML = row;
}