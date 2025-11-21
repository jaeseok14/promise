// 출고지 선택 버튼 클릭 (팝업 열기)
$(".delivery_btn").click(async function () {
    /** (span) .storage_popup_top 팝업 타이틀  ('약품명' 출고지 설정) */
    const $storagePopupTitle = $(".storage_popup_title");
    /** (input:hidden) 팝업 .storage_popup_top 제품번호 */
    const $storagePopupPrductNo = $("#storage_popup_prduct_no");

    /** (span) 팝업 .storage_popup_qty_wrap 전체 출고 수량 (개) */
    const $storagePopupTotalQty = $(".storage_popup_total_qty");
    /** (span) 팝업 .storage_popup_qty_wrap 재고 지정 출고 수량 (개) */
    const $storagePopupDlivyQty = $(".storage_popup_dlivy_qty");
    /** (span) 팝업 .storage_popup_qty_wrap 재고 미지정 출고 수량 (개) */
    const $storagePopupRemainQty = $(".storage_popup_remain_qty");

    // 팝업 데이터 초기화
    clearPopupData();

    // 팝업 초기 데이터 세팅
    /** 출고지 선택 버튼에서 추출한 제품번호 */
    const prductNo = $(this).data("prduct-no");
    /** 출고 상세 목록에서 추출한 제품명 */
    const prductNm = $(this).siblings('.delivery_info').find('.delivery_name').contents().filter(function () {
        return this.nodeType === 3;
    }).text().trim();
    /** 만들어진 팝업 타이틀 */
    const popupTitle = "'" + prductNm + "' 출고지 설정";
    /** (hidden) 출고 상세 목록에서 추출한 '전체 출고 요청 수량' */
    const bcncOrderQy = $(this).siblings('.delivery_info').find('.dlivy_dlivy_qty').val();
    /** (hidden) 출고 상세 목록에서 추출한 '재고 미지정 출고 요청 수량' */
    const dlivyRemainQty = $(this).siblings('.delivery_info').find('.dlivy_remain_qty').val();

    // .storage_popup_top 데이터 세팅
    $storagePopupTitle.text(popupTitle);
    $storagePopupPrductNo.val(prductNo);

    // .storage_popup_qty_wrap 데이터 세팅
    $storagePopupTotalQty.text(bcncOrderQy);    // 불변값 세팅

    // 팝업 .storage_popup_select_wrap 초기값 렌더링
    if (bcncOrderQy === dlivyRemainQty) { // 상세화면에 기존 재고 지정 수량이 없으면
        // 가장 빠른 유효기간 순으로 출고수량이 할당된 재고목록 .storage_popup_select_wrap 렌더링
        const dataList = await getInvntryListByDlivyQyForEarliestExpiry({ prductNo: prductNo, requiredQy: dlivyRemainQty });
        renderAllocatedInvntryList(dataList);
    } else {    // 기존 재고 지정 수량이 존재하면
        // 세션스토리지에 저장된 출고지 재고 목록 .storage_popup_select_wrap 렌더링
        const dataList = JSON.parse(sessionStorage.getItem('allocatedInvntryList?prductNo=' + prductNo));
        renderAllocatedInvntryList(dataList);
    }
    // 재고 지정/미지정 수량 이벤트 핸들러 호출
    handleSelectCount();

    // 창고목록 이벤트 핸들러(창고목록 비동기 조회 및 렌더링 함수) 호출
    const wrhousNo = await handleWrhousList({ prductNo });

    // 재고목록 이벤트 핸들러 호출
    handleInvntryList({ wrhousNo, prductNo });

    // 출고지 선택 팝업 열기
    $(".storage_popup").show();
});
// X버튼 출고지 선택 팝업 닫기
$(".storage_popup_close").click(function () {
    $(".storage_popup").hide();
    clearPopupData();
});
// 출고지 선택 팝업-창고 탭 클릭 -> 창고번호와 제품번호로 비동기요청 -> 응답 데이터 렌더링
$(".storage_popup_tab_wrap").on("click", ".storage_popup_tab", async function () {
    // 클릭한 탭 활성화
    $(".storage_popup_tab").removeClass("storage_popup_tab_on");
    $(this).addClass("storage_popup_tab_on");

    // 매개변수 세팅
    const prductNo = $("#storage_popup_prduct_no").val();
    const wrhousNo = $(this).data("wrhous-no");

    // 재고목록 이벤트 핸들러 호출
    handleInvntryList({ wrhousNo, prductNo });
});
// 선택 재고 목록 X버튼 클릭 -> 선택 재고 목록에서 해당 항목 제거 및 재고 지정/미지정 수량 이벤트 핸들러 호출
$("#storage_popup_select_wrap").on("click", ".storage_popup_select_delete", function () {
    $(this).closest(".storage_popup_select").remove();
    handleSelectCount();
});
// 출고수량 입력 후 선택 버튼 클릭 -> 선택 재고 목록에 항목 추가 및 재고 지정/미지정 수량 이벤트 핸들러 호출
$("#delivery_check_tbody").on("click", ".td_btn button", function () {
    const $tr = $(this).closest("tr");
    const lotNo = Number($(this).data("lot-no"));
    const wrhousNm = $(".storage_popup_tab_on").find(".storage_popup_name").text();
    const wrhousngNo = $(this).data("wrhousng-no");
    const choosedQy = Number($tr.find(".td_choosed_qy").val());
    const storagePopupRemainQty = Number($(".storage_popup_remain_qty").text());
    // 출고수량 입력값 검증
    if (!choosedQy || choosedQy <= 0) {
        alert("출고 수량을 입력해주세요.");
        return;
    } else if (choosedQy > Number($tr.find(".td_qty").eq(0).text())) {
        alert("출고 수량이 보유 수량보다 클 수 없습니다.");
        return;
    } else if (choosedQy > storagePopupRemainQty) {
        alert("선택 출고 수량 합계는 전체 출고 수량을 초과할 수 없습니다.");
        return;
    }
    // 기존 선택된 재고 목록에서 중복된 lotNo이면 수량만 변경
    $("#storage_popup_select_wrap .storage_popup_select").each(function () {
        const existingLotNo = Number($(this).find(".storage_popup_select_lot_no").val());
        if (existingLotNo === lotNo) {
            $(this).find(".storage_popup_select_choosed_qy").val(choosedQy);
            $(this).find(".storage_popup_select_sub").text(wrhousNm + " / " + lotNo + " / " + choosedQy + "개");
            return false; // 루프 종료
        }
    });
    // 기존 선택된 재고 목록에서 중복된 lotNo가 아니면 항목 추가
    let html = '';
    html += `
        <span class="storage_popup_select">
            <input type="hidden" class="storage_popup_select_lot_no" value="${lotNo}" />
            <input type="hidden" class="storage_popup_select_choosed_qy" value="${choosedQy}" />
            <span class="storage_popup_select_sub">${wrhousNm} / ${lotNo} / ${choosedQy}개</span>
            <span class="storage_popup_select_delete">
                <span>
                    <img src="${contextPath}/resources/admin/img/icon/cancle_w.svg" alt="취소">
                </span>
            </span>
        </span>
    `;
    $("#storage_popup_select_wrap").append(html);

    // 재고 지정/미지정 수량 이벤트 핸들러 호출
    handleSelectCount();
});
// 설정하기 버튼 출고지 선택 내용 반영 및 팝업 닫기
$(".storage_popup_btn").click(function () {
    $(".storage_popup").hide();
    // 세션스토리지 저장 : 선택된 출고지 재고 목록
    const prductNo = $("#storage_popup_prduct_no").val();
    const dataList = [];
    /** 해당 약품 선택된 재고 개수 합 */
    let choosedQySum = 0;
    $("#storage_popup_select_wrap .storage_popup_select").each(function () {
        const lotNo = $(this).find(".storage_popup_select_lot_no").val();
        const choosedQy = $(this).find(".storage_popup_select_choosed_qy").val();
        const wrhousNm = $(this).find(".storage_popup_select_wrhous_nm").val();
        const wrhousNo = $(this).find(".storage_popup_select_wrhous_no").val();
        dataList.push({ lotNo: lotNo, choosedQy: choosedQy, wrhousNm: wrhousNm, wrhousNo: wrhousNo });
        choosedQySum += Number(choosedQy);
    });
    console.log('UI_Events.$(".storage_popup_btn").click(function () {}) dataList : ');
    console.log(dataList);
    /*
    allocatedInvntryList = {
        lotNo,
        choosedQy,
        wrhousNm,
        wrhousNo,
    }
    */
    sessionStorage.setItem('allocatedInvntryList?prductNo=' + prductNo, JSON.stringify(dataList));
    // 세션 스토리지에 저장된 재고 목록에서 출고수량 입력된 항목 추출해서 상세화면에 반영
    console.log('$(".storage_popup_btn").click(function () {}) -> renderDeliveryInfo(', prductNo, ')');
    renderDeliveryInfo(prductNo);
    // 발주 요청 수량 체크
    changeUiByDlivyQtyCheck();

    // 출고상세 영역, 출고확인 영역
    // const $deliveryCon = $(".delivery_container").find(".dlivy_prduct_no").filter(function () {
    //     return $(this).val() === prductNo;
    // }).closest(".delivery_con");
    // const storagePopupRemainQty = Number($deliveryCon.find(".storage_popup_remain_qty").text());
    // $(".dlivy_remain_qty").val(Number($("#storage_popup_remain_qty").val())); // 재고 미지정 수량
    // 선택된 창고의 재고 정보 상세화면에 반영
    // 선택된 출고지 재고 목록 세션스토리지에 저장
    clearPopupData();
});
// 출고요청 버튼 클릭 -> 출고요청 처리
$("#ordering_return_btn").on("click", async function () {
    const dlivyNo = Number($("#dlivyNo").val());
    const $deliveryStorageInfoWrap = $(".delivery_storage_info_wrap");
    const dlivyDetailList = [];
    $deliveryStorageInfoWrap.find(".delivery_storage_info").each(function () {
        const lotNo = $(this).find(".delivery_storage_lot_no").val();
        const dlivyQy = Number($(this).find(".delivery_storage_info_num").text());
        const bcncOrderNo = $("#bcncOrderNo").val();
        dlivyDetailList.push({
            lotNo,
            bcncOrderNo,
            dlivyQy
        });
    });
    const jsonData = {
        dlivyNo: dlivyNo,
        dlivyDetailList: dlivyDetailList,
    }
    const result = await updateDlivy(jsonData);
    if (result === "success") {
        alert("출고요청 성공!");
        location.reload();
    } else {
        alert("출고요청 실패!\n관리자에게 문의하세요.");
    }
});
// 배송상태 옵션 목록 열기/닫기
$("#delivery_status").on("click", ".input_con_select", function () {
    $(this).closest(".input_con_select_wrap").find(".input_con_option_wrap").slideToggle();
});

// 배송상태 옵션 클릭 시 텍스트 반영 + 목록 닫기
$("#delivery_status").on("click", ".input_con_option", function () {
    const $inputConSelectWrap = $(this).closest(".input_con_select_wrap");
    var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
    $inputConSelectWrap.find(".input_con_select").text(selectedText); // 선택된 텍스트로 변경
    $(".input_con_option_wrap").slideUp(); // 옵션 목록 닫기
});

// 저장 버튼 클릭
$("#save_btn").on("click",async function () {
    const dlivyNo = $("#dlivyNo").val().trim();
    const dlvySttus = $('.input_con_select').contents().filter(function () {
        return this.nodeType === 3;
    }).text().trim();
    const dlvyInvcNo = $("#dlvy_invc_no").val();
	if(dlvySttus != "배송전" && !dlvyInvcNo){
		alert("송장번호 생략은 배송전에만 가능합니다!");
		$("#dlvy_invc_no").focus();
		return;
	}
	const pattern =  /^\d{4}-\d{4}-\d{4}$/;
	if(dlvyInvcNo && !pattern.test(dlvyInvcNo)){
		alert("송장번호는 12자리 숫자 중간에 '-'를 삽입한 형태로 입력해주세요.\n\n예시 : 1234-1234-1234 ");
		$("#dlvy_invc_no").focus();
		return;
	}
    const jsonData = {
        dlivyNo,
        dlvySttus,
        dlvyInvcNo
    }
    const result = await updateDlvySttus(jsonData);
	if(result ==="success"){
		alert("배송정보 수정 완료.");
		location.reload();
	} else {
		alert("배송정보 수정 실패! 관리자에게 문의하세요.")
	}
});
/**
 * 창고목록 비동기 조회 및 렌더링 함수 
 * @argument: 제품번호,
 * @returns : 창고목록 ? 첫번째 창고번호 : null */
async function handleWrhousList({ prductNo }) {
    // 제품번호로 창고 목록 비동기 요청 - return : 창고목록
    const wrhousList = await getWrhousListByPrductNo({ prductNo });
    // 창고 목록 렌더링 및 첫번째 창고 UI 활성화 - return = 창고목록 ? 첫번째 창고번호 : null
    return renderWrhousList(wrhousList);
}
/**
 * 재고 목록 비동기 조회 및 렌더링 함수
 * @param {number} wrhousNo
 * @param {string} prductNo
 * @returns null
 */
async function handleInvntryList({ wrhousNo, prductNo }) {
    // 창고번호와 제품번호로 재고 목록 비동기 요청 - return = 재고목록
    const invntryList = await getInvntryListByWrhousNo({ prductNo: prductNo, wrhousNo: wrhousNo });
    // 재고 목록 렌더링
    renderInvntryList({ invntryList });
}
/**
 * .storage_popup_select_wrap에서 데이터 추출해서 
 * .storage_popup_qty_wrap 데이터 세팅하는 함수*/
function handleSelectCount() {
    /** (span) 팝업 .storage_popup_qty_wrap 선택된 재고 목록 영역 */
    const $selectedWrap = $("#storage_popup_select_wrap");
    /** (span) 팝업 .storage_popup_qty_wrap 전체 출고 수량 (개) */
    const $storagePopupTotalQty = $(".storage_popup_total_qty");
    /** (span) 팝업 .storage_popup_qty_wrap 재고 지정 출고 수량 (개) */
    const $storagePopupDlivyQty = $(".storage_popup_dlivy_qty");
    /** (span) 팝업 .storage_popup_qty_wrap 재고 미지정 출고 수량 (개) */
    const $storagePopupRemainQty = $(".storage_popup_remain_qty");

    // 데이터 추출
    /** 팝업 약품 전체 출고 수량 */
    const totalQy = Number($storagePopupTotalQty.text());

    /** 팝업 약품 함수 호출 시점 재고 지정 출고 수량 */
    let totalSelectedQy = 0;
    $selectedWrap.find(".storage_popup_select").each(function () {
        const choosedQy = Number($(this).find(".storage_popup_select_choosed_qy").val());
        totalSelectedQy += choosedQy;
    });
    /** 팝업 약품 함수 호출 시점 재고 미지정 출고 수량 */
    const dlivyRemainQty = totalQy - totalSelectedQy;

    // 데이터 세팅
    $storagePopupDlivyQty.text(totalSelectedQy);
    $storagePopupRemainQty.text(dlivyRemainQty);
}