/** 팝업 내부 창고 목록 렌더링 */
function renderWrhousList(wrhousList) {
    const storagePopupTabWrap = $(".storage_popup_tab_wrap");
    storagePopupTabWrap.empty(); // 기존 내용 초기화
    let html = '';
    console.log("UI_Rendering.renderWrhousList(wrhousList) wrhousList: ");
    console.log(wrhousList);
    if (wrhousList && Array.isArray(wrhousList) && wrhousList.length > 0) {
        let wrhousNo = wrhousList[0].wrhousNo; // 첫번째 창고번호
        wrhousList.forEach((wrhous, index) => {
            html += `
            <span class="storage_popup_tab ${index == 0 ? 'storage_popup_tab_on' : ''}" data-wrhous-no="${wrhous.wrhousNo}">
                <input type="hidden" class="storage_popup_no" value="${wrhous.wrhousNo}"/>
                <span class="storage_popup_name">${wrhous.wrhousNm}</span>
                <span class="storage_popup_addr">${wrhous.wrhousBassAdres}</span>
            </span>
        `;
        });
        storagePopupTabWrap.html(html);
        console.log("UI_Rendering.renderWrhousList() storagePopupTabWrap.html(): ");
        console.log(storagePopupTabWrap.html());
        console.log("UI_Rendering.renderWrhousList() return wrhousNo : ");
        console.log(wrhousNo);
        return wrhousNo;
    } else {
        html = `
            <span class="storage_popup_tab storage_popup_tab_on">
                <span class="storage_popup_name">창고 없음</span>
                <span class="storage_popup_addr">재고 보유 창고가 존재하지 않습니다.</span>
            </span>
        `;
        storagePopupTabWrap.html(html);
        console.log("UI_Rendering.renderWrhousList() storagePopupTabWrap.html(): ");
        console.log(storagePopupTabWrap.html());
        console.log("return : null");
        return null;
    }

}
/** 팝업 내부 재고 목록 렌더링 */
function renderInvntryList({ invntryList }) {
    /*
    `
        <span class="storage_popup_select">
            <input type="hidden" class="storage_popup_select_lot_no" value="${invntryVO.lotNo}" />
            <input type="hidden" class="storage_popup_select_choosed_qy" value="${invntryVO.allocQy}" />
            <span class="storage_popup_select_sub">${invntryVO.wrhousNm} / ${invntryVO.lotNo} / ${invntryVO.allocQy}개</span>
            <span class="storage_popup_select_delete">
                <span>
                    <img src="${contextPath}/resources/admin/img/icon/cancle_w.svg" alt="취소">
                </span>
            </span>
        </span>
    `;
    dataList:[
        {
            lotNo,
            invntryUseTmlmtDe,
            invntryQy
        }
    ]
    */
    // 기존 선택된 재고 목록이 있다면 td_choosed_qy에 선택 개수 반영
    const choosedList = [];
    $(".storage_popup_select").each(function () {
        const lotNo = Number($(this).find(".storage_popup_select_lot_no").val());
        const choosedQy = Number($(this).find(".storage_popup_select_choosed_qy").val());
        choosedList.push({ lotNo: lotNo, choosedQy: choosedQy });
    });
    console.log('renderInvntryList() choosedList : ', choosedList);
    // td_choosed_qy에 기존 선택 개수 반영
    if (choosedList.length > 0) {
        invntryList.forEach(invntry => {
            const matched = choosedList.find(item => item.lotNo === invntry.lotNo);
            if (matched) {
                console.log('속성 추가 전 invntryList : ', invntryList);
                invntry.choosedQy = matched.choosedQy;
                console.log('invntryList : ', invntryList);
            } else {
                invntry.choosedQy = "";
            }
        });
    }
    console.log('renderInvntryList() invntryList : ', invntryList);
    const deliveryCheckTbody = $("#delivery_check_tbody");
    deliveryCheckTbody.empty(); // 기존 내용 초기화
    let html = '';
    if (invntryList && Array.isArray(invntryList) && invntryList.length > 0) {
        invntryList.forEach(invntry => {
            const useTmlmtDeFormatted = invntry.invntryUseTmlmtDe ? invntry.invntryUseTmlmtDe.substring(0, 4) + "-" + invntry.invntryUseTmlmtDe.substring(4, 6) + "-" + invntry.invntryUseTmlmtDe.substring(6, 8) : "";
            html += `
                <tr>
                    <td class="td_name">${invntry.lotNo} / ${useTmlmtDeFormatted}</td>
                    <td class="td_qty">${invntry.invntryQy}</td>
                    <td class="td_qty">
                        <input type="hidden" value="${invntry.lotNo}" class="td_lot_no"/>
                        <input type="text" placeholder="수량기입" value="${invntry.choosedQy ? invntry.choosedQy : ""}" class="td_choosed_qy">
                    </td>
                    <td class="td_btn">
                        <button type="button " data-lot-no="${invntry.lotNo}" data-wrhousng-no="${invntry.wrhousngNo}">
                            <img src="${contextPath}/resources/admin/img/icon/delivery.svg" alt="출고선택">
                        </button>
                    </td>
                </tr>
            `;
        });
    } else {
        html = `
            <tr>
                <td colspan="4" class="td_name">재고가 존재하지 않습니다.</td>
            </tr>
        `;
    }
    deliveryCheckTbody.html(html);
}
/** 팝업 진입시 팝업 내부 선택된 재고 목록 렌더링 */
function renderAllocatedInvntryList(dataList) {
    /* dataList: [
        {
            allocQy, // 또는 choosedQy
            cstdyMth: 0,
            invntryQy,
            invntryUseTmlmtDe,
            lotNo,
            prductNo : null,
            sectorSn : 0,
            wrhousNm,
            wrhousNo,
            wrhousngDt : null,
            wrhousngNo : 0
        }
    ]*/
    console.log("UI_Rendering.renderAllocatedInvntryList(dataList) dataList : ");
    console.log(dataList);
    const storagePopupSelectWrap = $("#storage_popup_select_wrap");
    storagePopupSelectWrap.empty();
    let html = '';
    if (dataList && Array.isArray(dataList) && dataList.length > 0) {
        dataList.forEach(invntryVO => {
            html += `
                <span class="storage_popup_select">
                    <input type="hidden" class="storage_popup_select_choosed_qy" value="${invntryVO.allocQy ? invntryVO.allocQy : invntryVO.choosedQy}" />
                    <input type="hidden" class="storage_popup_select_invntry_qy" value="${invntryVO.invntryQy}" />
                    <input type="hidden" class="storage_popup_select_lot_no" value="${invntryVO.lotNo}" />
                    <input type="hidden" class="storage_popup_select_wrhous_nm" value="${invntryVO.wrhousNm}" />
                    <input type="hidden" class="storage_popup_select_wrhous_no" value="${invntryVO.wrhousNo}" />
                    <span class="storage_popup_select_sub">${invntryVO.wrhousNm} / ${invntryVO.lotNo} / ${invntryVO.allocQy}개</span>
                    <span class="storage_popup_select_delete">
                        <span>
                            <img src="${contextPath}/resources/admin/img/icon/cancle_w.svg" alt="취소">
                        </span>
                    </span>
                </span>
            `;
            storagePopupSelectWrap.html(html);
        });
    }
    console.log("UI_Rendering.renderAllocatedInvntryList() storagePopupSelectWrap.html() : ");
    console.log(storagePopupSelectWrap.html());
}
/** 팝업 데이터 초기화 */
function clearPopupData() {
    // 창고 탭 초기화
    $(".storage_popup_title").text("");
    $("#storage_popup_prduct_no").val("");
    $("#storage_popup_remain_qty").val("");
    $("#storage_popup_tab_wrap").html("");
    const tbodyHtml = `
            <tr>
                <td colspan="4" class="td_name">재고가 존재하지 않습니다.</td>
            </tr>
        `;
    $("#delivery_check_tbody").html(tbodyHtml);
    $("#storage_popup_select_wrap").html("");
}
/** 설정하기 버튼 클릭하면 출고상세, 출고확인 렌더링 */
function renderDeliveryInfo(prductNo) {
    /** <input:hidden> ".dlivy_prduct_no" 값이 매개변수와 같은 .deliveryCon 요소 */
    const $deliveryCon = $(".delivery_container").find(".delivery_con").filter(function () {
        return $(this).find(".dlivy_prduct_no").val() === prductNo;
    });
    /** <input:hidden> ".dlivy_check_prductNo" 값이 매개변수와 같은 tr 요소 */
    const $tr = $("#dlivy_check_tbody").find("tr").filter(function () {

        return $(this).find(".dlivy_check_prductNo").val() === prductNo;
    });

    // 세션스토리지에서 정보 가져오기
    /**
     * allocatedInvntryList = {
     *      choosedQy,
     *      lotNo,
     *      wrhousNm,
     *      wrhousNo,
     * }
     */
    const jsonData = sessionStorage.getItem('allocatedInvntryList?prductNo=' + prductNo);
    const allocatedInvntryList = jsonData ? JSON.parse(jsonData) : [];
    console.log('UI_Rendering.renderDeliveryInfo(prductNo) prductNo : ', prductNo, ' allocatedInvntryList : ');
    console.log(allocatedInvntryList);

    // 출고상세에 선택된 재고 목록 정보 렌더링
    const deliveryStorageInfoWrap = $deliveryCon.find(".delivery_storage_info_wrap");
    deliveryStorageInfoWrap.empty();
    let totalAllocQy = 0;
    allocatedInvntryList.forEach(item => {
        totalAllocQy += Number(item.choosedQy);
        let html = `
            <span class="delivery_storage_info">
                <input type="hidden" class="delivery_storage_lot_no" value="${item.lotNo}"/>
                <input type="hidden" class="delivery_storage_wrhous_no" value="${item.wrhousNo}"/>
                <input type="hidden" class="delivery_storage_wrhous_nm" value="${item.wrhousNm}"/>
                <span class="delivery_storage_info_name">${item.wrhousNm}</span>
                <span class="delivery_storage_info_num">${item.choosedQy}</span>
            </span>
        `;
        deliveryStorageInfoWrap.append(html);
    });

    // 출고확인에 선택된 재고 목록 총 수량 렌더링
    $tr.find(".dlivy_qty").text(totalAllocQy);
}
/** 출고상세 UI 변경 */
function changeUiByDlivyQtyCheck() {
    /** 출고상세 컨테이너 */
    const $deliveryContainer = $(".delivery_container");
    /** 출고확인 컨테이너 */
    const $dlivyCheckTbody = $("#dlivy_check_tbody");
    /** 배송상태 컨테이너 */
    const $deliveryStatusContainer = $("#delivery_status");

    // 출고상세 UI 변경
    $deliveryContainer.find(".delivery_con").each(function () {
        /** 의약품별 재고 선택 정보 / 출고 정보 영역 */
        const $deliveryStorageInfoWrap = $(this).find(".delivery_storage_info_wrap");
        /** 해당 의약품 재고 선택 수량 합계 / 출고 수량 합계 */
        let dlivyTotalQy = 0;
        $deliveryStorageInfoWrap.find(".delivery_storage_info_num").each(function () {
            const val = Number($(this).text());
            if (!isNaN(val)) {
                dlivyTotalQy += val;
            }
        });
        /** 해당 의약품 전체 출고 요청 수량 */
        const dlivyQy = Number($(this).find(".delivery_num").text());
        // 재고 선택 수량 출고 수량에 비해 부족 여부 UI 반영
        if (!isNaN(dlivyTotalQy) && !isNaN(dlivyQy) && dlivyTotalQy === dlivyQy) {
            $(this).find(".delivery_info_notice").hide();
            $(this).removeClass("delivery_con_shortage");
        } else {
            $(this).find(".delivery_info_notice").show();
            $(this).addClass("delivery_con_shortage");
        }
    });

    // 출고확인 UI 변경
    // 출고확인 각 품목 UI 변경
    $dlivyCheckTbody.find("tr").each(function () {
        /** 해당 의약품 출고 요청 수량 */
        const bcncOrderQy = Number($(this).find(".td_qty").eq(0).text());
        /** 해당 의약품 출고 수량 td */
        const $dlivyQty = $(this).find(".dlivy_qty");
        /** 해당 의약품 재고 선택 수량 */
        const dlivyQy = Number($dlivyQty.text());
        // 재고 선택 수량 출고 수량에 비해 부족 여부 UI 반영
        if (!isNaN(bcncOrderQy) && !isNaN(dlivyQy) && bcncOrderQy === dlivyQy) {
            $dlivyQty.removeClass("not_qty");
        } else {
            $dlivyQty.addClass("not_qty");
        }
    });
    // 출고확인 전체 수량 체크 UI 변경
    if ($(".not_qty").length > 0) {     // 출고확인 전체 수량 체크 결과 하나라도 부족 시
        $(".delivery_check_table_notice").show();
    } else {                            // 출고확인 전체 수량 체크 결과 전체 통과 시
        $(".delivery_check_table_notice").hide();
    }
    // 출고요청 버튼 UI 변경
    if ($(".delivery_check_table_notice").is(":hidden")) {  // 수량 체크 UI 숨김 시
        $(".ordering_return_btn").removeClass("disabled");
    } else {                                                // 수량 체크 UI 노출 시
        $(".ordering_return_btn").addClass("disabled");
    }

    // 창고별 배송정보 추가
    $deliveryStatusContainer.empty();
    let html = '<span class="input_title">배송상태</span>';
    $deliveryStatusContainer.append(html);
    const wrhousList = [];
    $deliveryContainer.find(".delivery_storage_info").each(function () {
        const wrhousNo = Number($(".delivery_storage_wrhous_no").val());
        console.log('changeUiByDlivyQtyCheck().$(".delivery_storage_wrhous_nm").val()', $(".delivery_storage_wrhous_nm").val());
        const wrhousNm = $(".delivery_storage_wrhous_nm").val().trim();
        wrhousList.push({
            wrhousNo,
            wrhousNm
        });
    });
    wrhousList.forEach(item => {
        html = `
            <span class="input_container" >                              
                <span class="input_con input_con_half">
                    <span class="input_con_name">${item.wrhousNm}</span>
                    <span class="input_con_sub">
                        <span class="input_con_select_wrap">
                            <span class="input_con_select">배송전
                                <img src="${contextPath}/resources/admin/img/icon/toggle_arrow.svg"	alt="선택하기">
                            </span> 
                            <span class="input_con_option_wrap">
                                <span class="input_con_option">배송전</span>
                                <span class="input_con_option">배송중</span>
                                <span class="input_con_option">배송완료</span>
                            </span>
                        </span>
                    </span>
                </span>
                <span class="input_con input_con_half">
                    <span class="input_con_name">송장번호</span>
                    <span class="input_con_sub"><input type="text" placeholder="송장번호"></span>
                </span>           
            </span>
        `;
        $deliveryStatusContainer.append(html);
    });
}