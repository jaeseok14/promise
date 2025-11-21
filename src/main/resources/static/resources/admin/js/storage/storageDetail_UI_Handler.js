/* 창고 정보  영역 클릭 이벤트 -------------------------------------------------------------------------------*/

/* Start : 창고 사용여부 옵션 클릭 ---------------------------------------------------------------- */
// 창고 사용여부 옵션 목록 열기/닫기
$(".input_con_select").on("click", function () {
    $(".input_con_option_wrap").slideToggle();
});

// 창고 사용여부 옵션 클릭 시 텍스트 반영 + 목록 닫기
// $(".input_con_option").on("click",function () {
//     var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
//     $(".input_con_select").text(selectedText); // 선택된 텍스트로 변경
//     $(".input_con_option_wrap").slideUp(); // 옵션 목록 닫기
// });
$(".input_con_option").on("click", function () {
    var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
    var imgHtml = $(".input_con_select img").prop("outerHTML"); // 기존 이미지 태그 추출
    $(".input_con_select").html(selectedText + imgHtml); // 텍스트 + 이미지로 변경
    $(".input_con_option_wrap").slideUp(); // 옵션 목록 닫기
});

// 창고 사용여부 옵션 외 클릭 시 목록 닫기
$(document).on('click', function (e) {
    if (!$(e.target).closest('.input_con_select, .input_con_option_wrap').length) { // 클릭한 곳이 .input_con_select나 .input_con_option_wrap 내부가 아니면
        $('.input_con_option_wrap').slideUp();
    }
});

// 창고 사용여부 옵션 ESC키로 목록 닫기
$(document).on('keydown', function (e) {
    if (e.key === 'Escape') $('.input_con_option_wrap').slideUp();
});
/* End : 창고 사용여부 옵션 목록 클릭 ------------------------------------------------------*/

/* Start : 관리자 클릭 -> 비동기 조회 후 선택---------------------------------------------------------------------------*/
// 초기: 모두 숨김 (혹시 열려있을 수 있으니)
$('.manager_change_wrap').hide();

// .manager_change 클릭 → 같은 블록의 .manager_change_wrap 열기/닫기
$(document).on("click", ".manager_change", function (e) {
    e.stopPropagation(); // 바깥 클릭 핸들러로 전파 방지
    console.log("창고 관리자 클릭!");
    getAdminList();
    const $block = $(this).closest('.input_con');
    const $panel = $block.find('.manager_change_wrap');

    // 다른 패널은 닫고
    $('.manager_change_wrap').not($panel).hide();

    // 내 패널만 토글
    $panel.toggle();
});

// 패널 내부 클릭 시 바깥 클릭으로 닫히지 않게
$(document).on('click', '.manager_change_wrap', function (e) {
    e.stopPropagation();
});

// 항목 클릭 → 이름 넣고 패널 닫기
$(document).on('click', '.manager_change_con', function (e) {
    e.preventDefault();
    e.stopPropagation();

    const name = $(this).find('.manager_change_name').text().trim();
    const userNo = $(this).find(".manager_change_userNo").val();
    let userMbtlnum = $(this).find(".manager_change_tel").val();
    userMbtlnum = userMbtlnum.substring(0, 3) + "-" + userMbtlnum.substring(3, 7) + "-" + userMbtlnum.substring(7);
    console.log("userNo : ", userNo);
    console.log("userMbtlnum : ", userMbtlnum);
    console.log("name : ", name);
    $("#userNo").val(userNo);
    $("#userMbtlnum").val(userMbtlnum);

    const $block = $(this).closest('.input_con');
    $block.find('.manager_change input[type="text"]').val(name);
    $block.find('.manager_change_wrap').hide();
});

// 바깥 아무 곳이나 클릭하면 패널 닫기
$(document).on('click', function () {
    $('.manager_change_wrap').hide();
});
/* End : 관리자 클릭 -> 비동기 조회 후 선택---------------------------------------------------------------------------*/

/* 창고 보유 약품 영역 클릭 이벤트 --------------------------------------------------------------------------*/

// 섹터 탭메뉴 클릭: 섹터 탭 활성화
$("#zone_tab_container").on("click", ".zone_tab_con", function () {
    $(".zone_tab_con").removeClass("zone_tab_con_on");
    $(this).addClass("zone_tab_con_on");
    const sectorSn = $(this).find(".sectorSn").val(); // 선택된 섹터의 sectorSn 값 가져오기
    let stype = $("#stype").text();
    let sword = $("#sword").val();

    console.log("섹터 순번 : ", sectorSn, "검색 타입 : ", stype, "검색어 : ", sword); // 디버깅용
    medicineList({ sectorSn, stype, sword }); // 섹터 탭 클릭 시 약품 목록 함수 호출
});

/* Start : 섹터별 보유 약품 목록 검색 ---------------------------------------------------------------------------*/
// 보유 약품 목록 검색 옵션 목록 열기/닫기
$(".search_select").on("click", function () {
    $(".search_option_wrap").slideToggle();
});
// 검색 옵션 목록 클릭 시 텍스트 반영 + 목록 닫기
$(".search_option").on("click", function () {
    var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
    $(".search_select").text(selectedText); // 선택된 텍스트로 변경
    $(".search_option_wrap").slideUp(); // 옵션 목록 닫기
});
// 검색 버튼(돋보기 아이콘) 클릭: 검색 비동기 요청 호출
$(".search_btn").on("click", function () {
    const sectorSn = $(".zone_tab_con_on").find(".sectorSn").val(); // 선택된 섹터의 sectorSn 값 가져오기
    let stype = $("#stype").text(); // 검색 타입
    let sword = $("#sword").val(); // 검색어
    // 검색된 목록 비동기 요청
    medicineList({ sectorSn, stype, sword });
});
// 엔터키 눌렀을 때도 검색 버튼 클릭 이벤트 발생
$("#sword").on("keypress", function (e) {
    if (e.key === "Enter") {
        $(".search_btn").trigger("click");
    }
});

$("#pagingArea").on("click", ".section_page", function () {
    const sectorSn = $(".zone_tab_con_on").find(".sectorSn").val(); // 선택된 섹터의 sectorSn 값 가져오기
    let stype = $("#stype").text(); // 검색 타입
    let sword = $("#sword").val(); // 검색어
    const page = $(this).data("page");
    $("#page").val(page);
    medicineList({ page, sectorSn, stype, sword });
})
/* End : 섹터별 보유 약품 목록 검색 ---------------------------------------------------------------------------*/

/* Start : 섹터탭 수정 ---------------------------------------------------------------------------*/
// 섹터탭 수정 버튼 클릭: 섹터 수정 팝업 드러내기 & 데이터 채우기
$("#zone_tab_container").on("click", ".zone_setting", function (e) {
    $(".zone_popup").show();
    $(".zone_popup_delete").show();

    // 팝업 내부 위치 추가 텍스트를 위치 수정으로 변경
    $(".zone_popup_title").contents().filter(function () {
        return this.nodeType === 3; // 텍스트 노드 필터링
    }).each(function () {
        if ($(this).text().trim() === "위치 추가") {
            $(this).replaceWith("위치 수정");
        }
    });

    // 섹터 탭에서 팝업으로 텍스트 붙여넣기
    const $zoneTabCon = $(this).closest(".zone_tab_con");
    // console.log($zoneTabCon.length);    // 디버깅
    const sectorSn = $zoneTabCon.find(".sectorSn").val();
    const sectorNm = $zoneTabCon.find(".zone_tab_name").contents().filter(function () {
        return this.nodeType === 3; // 텍스트 노드 필터링
    }).text().trim();
    const sectorTyNm = $zoneTabCon.find(".sector_type").text();
    const sectorAr = $zoneTabCon.find(".sector_area").text();
    const temp = $zoneTabCon.find(".sector_temp").text();
    // console.log("temp : ", temp);
    const lwetTp = temp.split("~")[0];
    const topTp = temp.split("~")[1].split("℃")[0];
    $("#zone_popup_sectorSn").val(sectorSn);
    // console.log("위치수정 섹터순번 : ", $("#popup_sectorSn").val());
    $("#zone_popup_sectorNm").val(sectorNm);

    const selectedText = sectorTyNm + " ( 최저 온도: " + lwetTp + "℃, 최고 온도: " + topTp + "℃ )";
    const imgHtml = $(".zone_popup_select img").prop("outerHTML"); // 기존 이미지 태그 추출
    $(".zone_popup_select").html(selectedText + imgHtml);

    $("#zone_popup_sectorAr").val(sectorAr);
    $("#zone_popup_lwetTp").val(lwetTp);
    $("#zone_popup_topTp").val(topTp);
});

// 팝업: 섹터 추가 / 수정 영역 클릭 이벤트 -=-=-=-=-=-=-=-=-=-==-=-=-=-==-=-=-=-==-=-=-=-=-=-=-=-=-=-=-=-==-=-=-=-=-=-=-=-=-=-

/* Start : 섹터 유형 옵션 선택 -> html 채우기 ---------------------------------------------------------------------------*/
// 위치(섹터) 유형 옵션 클릭: 옵션 목록 열기 / 닫기
$("#zone_popup_sectorTyNm").on("click", function () {
    getSectorTyListForZonePopupOption();  // 섹터 유형 목록 비동기 요청, 응답을 zone_popup_option_wrap 내부에 출력하는 함수
    $("#zone_popup_option_wrap").slideToggle();
});
// 위치(섹터) 유형 옵션 클릭: 텍스트 반영 + 목록 닫기
$("#zone_popup_option_wrap").on("click", ".zone_popup_option", function () {
    // 선택한 위치 유형 이름 표시
    var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
    var imgHtml = $("#zone_popup_sectorTyNm img").prop("outerHTML"); // 기존 이미지 태그 추출
    $("#zone_popup_sectorTyNm").html(selectedText + imgHtml); // 텍스트 + 이미지로 변경

    // 선택한 위치 유형 정보 팝업 반영
    const zonePopupSectorTyNo = $(this).find(".zone_popup_sectorTyNo").val();
    const zonePopupLwetTp = $(this).find(".zone_popup_lwetTp").val();
    const zonePopupTopTp = $(this).find(".zone_popup_topTp").val();
    $("#zone_popup_sectorTyNo").val(zonePopupSectorTyNo);
    $("#zone_popup_lwetTp").val(zonePopupLwetTp);
    $("#zone_popup_topTp").val(zonePopupTopTp);
    $("#zone_popup_option_wrap").slideUp(); // 옵션 목록 닫기
});

// 위치(섹터) 유형 옵션 외 클릭 시 목록 닫기
$(document).on('click', function (e) {
    if (!$(e.target).closest('#zone_popup_sectorTyNm, #zone_popup_option_wrap').length) { // 클릭한 곳이 .input_con_select나 .input_con_option_wrap 내부가 아니면
        $('#zone_popup_option_wrap').slideUp();
    }
});

// 위치(섹터) 유형 옵션 ESC키로 목록 닫기
$(document).on('keydown', function (e) {
    if (e.key === 'Escape') $('#zone_popup_option_wrap').slideUp();
});
/* End : 섹터 유형 옵션 선택 -> html 채우기 ---------------------------------------------------------------------------*/

// 섹터탭 저장 버튼 클릭: 위치 수정 함수 호출
$("#sectorBtn").on("click", function () {
    // 위치 추가냐 위치 수정이냐에 따라 다른 함수 호출하도록
    const $zonePopup = $("#sectorBtn").closest(".zone_popup");
    const zonePopupTitle = $zonePopup.find(".zone_popup_title").text().trim();
    console.log("zonePopupTitle : ", zonePopupTitle);
    if (zonePopupTitle === "위치 추가") {
        // 위치(섹터) 추가 함수 호출
        addSector();
    } else {
        // 섹터 수정 함수 호출
        updSector();
    }
});
/* End : 섹터탭 수정 ---------------------------------------------------------------------------*/

// 위치 추가 버튼 클릭: 위치 추가 팝업 드러내기
$(".storage_btn2").on("click", function () {
    // 팝업 내부 위치 수정 텍스트를 위치 추가로 변경
    $(".zone_popup_title").contents().filter(function () {
        return this.nodeType === 3; // 텍스트 노드 필터링
    }).each(function () {
        if ($(this).text().trim() === "위치 수정") {
            $(this).replaceWith("위치 추가");
        }
    });
    $(".zone_popup_delete").hide();
    $(".zone_popup").show();
});

/* Start : 약품 재고 추가 / 재고 수정---------------------------------------------------------------------------*/
// 약품 추가 버튼 약품 관리 팝업 드러내기
$(".storage_btn1").on("click", function () {
    // 팝업 내부 약품 관리 텍스트를 약품 추가로 변경
    $(".zone_popup_title").contents().filter(function () {
        return this.nodeType === 3; // 텍스트 노드 필터링
    }).each(function () {
        if ($(this).text().trim() === "약품 관리") {
            $(this).replaceWith("약품 추가");
        }
    });
    initPopup();
    // 섹터순번, 섹터명 채우기
    const sectorSn = $(".zone_tab_con_on").find(".sectorSn").val();
    const sectorNm = $(".zone_tab_con_on").find(".zone_tab_name").contents().filter(function () {
        return this.nodeType === 3; // 텍스트 노드 필터링
    }).map(function () {
        return $(this).text().trim();
    }).get().join();
    console.log("sectorSn : ", sectorSn, ", sectorNm : ", sectorNm);
    $("#stock_popup_sectorSn").val(sectorSn);
    var imgHtml = $("#stock_popup_sectorNm img").prop("outerHTML");
    $("#stock_popup_sectorNm").html(sectorNm + imgHtml);

    // 로트번호 영역 숨기기
    $(".zone_popup_con_lotNo").hide();
    // 삭제 아이콘 숨기기
    $(".stock_popup_delete").hide();
    $(".stock_popup").show();
});
/* Start : 위치명 옵션 선택 ---------------------------------------------------------------------------*/
// 위치명 옵션 클릭: 옵션 목록 열기 / 닫기
$("#stock_popup_sectorNm").on("click", function () {
    getSectorListForStockPopupOption();  // 섹터 유형 목록 비동기 요청, 응답을 zone_popup_option_wrap 내부에 출력하는 함수
    $("#stock_popup_option_wrap").slideToggle();
});
// 위치(섹터) 옵션 클릭: 텍스트 반영 + 목록 닫기
$("#stock_popup_option_wrap").on("click", ".zone_popup_option", function () {
    // 선택한 위치 이름 표시
    var selectedText = $(this).text().split("(")[0].trim(); // 클릭한 옵션의 텍스트
    var imgHtml = $("#stock_popup_sectorNm img").prop("outerHTML"); // 기존 이미지 태그 추출
    $("#stock_popup_sectorNm").html(selectedText + imgHtml); // 텍스트 + 이미지로 변경

    // 선택한 위치 정보 팝업 반영
    const stockPopupSectorSn = $(this).find(".stock_popup_sectorSn").val();
    $("#stock_popup_sectorSn").val(stockPopupSectorSn);

    $("#stock_popup_option_wrap").slideUp(); // 옵션 목록 닫기
});

// 위치(섹터) 옵션 외 클릭 시 목록 닫기
$(document).on('click', function (e) {
    if (!$(e.target).closest('#stock_popup_select_wrap, #stock_popup_option_wrap').length) { // 클릭한 곳이 .input_con_select나 .input_con_option_wrap 내부가 아니면
        $('#stock_popup_option_wrap').slideUp();
    }
});

// 위치(섹터) 유형 옵션 ESC키로 목록 닫기
$(document).on('keydown', function (e) {
    if (e.key === 'Escape') $('#stock_popup_option_wrap').slideUp();
});
/* End : 위치명 옵션 선택 ---------------------------------------------------------------------------*/
$("#stock_popup_prductNm").on("mousedown", function () {
    if (!$(this).is(":focus")) {
        $("#stock_popup_prductNm").val("");
        $("#stock_popup_wrhousngNo").val("");
        $("#stock_popup_prductNo").val("");

    }
})


// 약품 추가 / 수정 팝업 저장 버튼: 약품 추가 비동기 요청
$("#stock_popup_btn").on("click", function () {
    // 팝업 내부 위치 수정 텍스트를 위치 추가로 변경
    $(".stock_popup").find(".zone_popup_title").contents().filter(function () {
        return this.nodeType === 3; // 텍스트 노드 필터링
    }).each(function () {
        if ($(this).text().trim() === "약품 관리") {
            updMedicineStock();
        } else if ($(this).text().trim() === "약품 추가") {
            addMedicineStock("stock_popup");
        }
    });
});

// 약품 설정 버튼 약품 관리 팝업 드러내기
$("#productArea").on("click", ".stock_view", function () {
    // 팝업 내부 약품 추가 텍스트를 약품 관리로 변경
    $(".zone_popup_title").contents().filter(function () {
        return this.nodeType === 3; // 텍스트 노드 필터링
    }).each(function () {
        if ($(this).text().trim() === "약품 추가") {
            $(this).replaceWith("약품 관리");
        }
    });
    // 로트번호 영역 드러내기
    $(".zone_popup_con_lotNo").show();

    $(".stock_popup").show();
    $("#stock_popup_prductNm").val();
});
/* End : 약품 재고 추가 / 재고 수정---------------------------------------------------------------------------*/

/* Start : 추가할 약품 검색 -> html 채우기 ---------------------------------------------------------------------------*/
// ✅ 입력할 때만 열림 (focus 핸들러 제거)
$('.zone_popup_search_input input').on('input', function () {
    const $list = $('.zone_popup_search_container');
    const $items = $list.find('.zone_popup_search_con');
    let debounceTimer; // 타이머 변수

    clearTimeout(debounceTimer); // 이전 타이머 초기화

    debounceTimer = setTimeout(() => {
        const q = $(this).val().trim().toLowerCase();
        console.log("q : ", q);

        if (q.length) {
            // $items.each(function () {
            //     const name = $(this).find('.zone_popup_search_name').text().toLowerCase();
            //     const id = $(this).find('.zone_popup_search_id').text().toLowerCase();
            //     $(this).toggle(name.includes(q) || id.includes(q));
            // });
            getWrhousngMdcinList(q);
            $list.stop(true, true).slideDown(150);
        } else {
            // 빈 문자열이면 닫기
            $items.show();
            $list.stop(true, true).slideUp(150);
        }
    }, 400); // 400ms 지연
});

// 항목 클릭 → 텍스트 채우고 닫기
$(".zone_popup_search_container").on('click', ".zone_popup_search_con", function () {
    const $list = $('.zone_popup_search_container');
    const selectedWrhousngNo = $(this).find(".zone_popup_search_no").val();
    const selectedName = $(this).find('.zone_popup_search_name').val().trim();

    const selectedPrductNoStr = $(this).find(".zone_popup_search_id").text().trim();
    const start = selectedPrductNoStr.indexOf("[") + 1;
    const end = selectedPrductNoStr.indexOf("]");
    const selectedPrductNo = selectedPrductNoStr.substring(start, end);

    $("#stock_popup_wrhousngNo").val(selectedWrhousngNo);
    $("#stock_popup_prductNm").val(selectedName);
    $("#stock_popup_prductNo").val(selectedPrductNo);

    $list.stop(true, true).slideUp(150);
});

// 바깥 클릭/ESC로 닫기 (그대로 유지)
$(document).on('click', function (e) {
    const $list = $('.zone_popup_search_container');
    if (!$(e.target).closest('.zone_popup_search_input, .zone_popup_search_container').length) {
        $list.stop(true, true).slideUp(150);
    }
});
$(document).on('keydown', function (e) {
    const $list = $('.zone_popup_search_container');
    if (e.key === 'Escape') $list.stop(true, true).slideUp(150);
});
/* End : 약품 재고 추가 ---------------------------------------------------------------------------*/


// 팝업 닫기 버튼 팝업 숨기기
$(".zone_popup_btn_close").on("click", function () {
    initPopup();
    // $(".zone_popup").hide();
    // $(".stock_list_popup").hide();
    // $(".stock_popup").hide();

    // // 팝업 input tag 초기화
    // $(".popup_input_clear").val("");

    // // 위치 추가 / 수정 유형 선택 초기화
    // const selectedText = "위치 유형을 선택하세요.";
    // const imgHtml = $(".zone_popup_select img").prop("outerHTML"); // 기존 이미지 태그 추출
    // $(".zone_popup_select").html(selectedText + imgHtml);
});

/* Start : 팝업 삭제 버튼 -> 적절한 데이터 삭제 ---------------------------------------------------------------------------*/
// 위치 수정 삭제 버튼 삭제 확인 팝업 드러내기
$("#zone_popup_delete").on("click", function () {
    const zonePopupSectorSn = $("#zone_popup_sectorSn").val();
    $("#zone_popup_del_id").val(zonePopupSectorSn);
    $("#zone_popup_del").show();
});
// 약품 관리 삭제 버튼 삭제 확인 팝업 드러내기
$(".stock_popup_delete").on("click", function () {
    const stockPopupPrductNo = $("#stock_popup_prductNo").val();
    $("#zone_popup_del_id").val("prductNo-" + stockPopupPrductNo);
    $(".zone_popup_del").show();
});
// 삭제 확인 팝업 아니요/예 버튼 삭제 확인 팝업 숨기기
$(".zone_popup_del_btn").on("click", function () {
    $(".zone_popup_del").hide();
    $(".zone_popup").hide();
    $(".stock_popup").hide();
    $(".stock_popup").hide();
});
// 삭제 확인 예 클릭 시 삭제
$("#zone_popup_del_btn").on("click", function () {
    const zonePopupDelId = $("#zone_popup_del_id").val();
    delSector(zonePopupDelId);
});
/* End : 팝업 삭제 버튼 -> 적절한 데이터 삭제 ---------------------------------------------------------------------------*/

// 재고 검색 버튼 재고 관리 팝업 드러내기
$("#productArea").on("click", ".stock_list_view", function () {
    initPopup();
    const sectorSn = $(".zone_tab_con_on").find(".sectorSn").val();
    const sectorNm = $(".zone_tab_con_on").find(".zone_tab_name").contents().filter(function () {
        return this.nodeType === 3; // 텍스트 노드 필터링
    }).map(function () {
        return $(this).text().trim();
    }).get().join();
    const prductNo = $(this).closest("tr").find(".td_id").text().trim();
    const prductNm = $(this).closest("tr").find(".td_name").text().trim();

    $("#stock_list_popup_sectorSn").val(sectorSn);
    $("#stock_list_popup_sectorNm").val(sectorNm);
    $("#stock_list_popup_prductNo").val(prductNo);
    $("#stock_list_popup_prductNm").val(prductNm);
    getWrhousngVOList(sectorSn, prductNo);
    getInvntryList(sectorSn, prductNo);
    // $("#stock_list_wrhousngDt").val(wrhousngDt);
    // $("#stock_list_lotNo").val(lotNo);
    // $("#stock_list_wrhousngNo").val(wrhousngNo);
    // $("#stock_list_invntryUseTmlmtDe").val(invntryUseTmlmtDe);
    // $("#stock_list_invntryQy").val(invntryQy);
    $(".stock_list_popup").show();
});
/* Start : 재고 관리 팝업 입고 번호 클릭 -> 목록 토글 ---------------------------------------------------------------------------*/
// 입고 번호 옵션 클릭: 옵션 목록 열기 / 닫기
$("#stock_list_popup_wrhousngNo_span").on("click", function () {
    // 섹터 유형 목록 비동기 요청, 응답을 zone_popup_option_wrap 내부에 출력하는 함수
    $("#stock_list_popup_option_wrap").slideToggle();
});
// 입고 번호 옵션 클릭: 텍스트 반영 + 목록 닫기
$("#stock_list_popup_option_wrap").on("click", ".zone_popup_option", function () {
    // 선택한 입고 번호 이름 표시
    var selectedText = $(this).find(".stock_list_wrhousngNo").val(); // 클릭한 옵션의 텍스트
    var imgHtml = $("#zone_popup_sectorTyNm img").prop("outerHTML"); // 기존 이미지 태그 추출
    $("#stock_list_popup_wrhousngNo_span").html(selectedText + imgHtml); // 텍스트 + 이미지로 변경

    // 선택한 입고 번호 정보 팝업 반영
    const stockListWrhousngDt = $(this).find(".stock_list_wrhousngDt").val();
    $("#stock_list_popup_wrhousngNo").val(selectedText);
    $("#stock_list_popup_wrhousngDt").val(stockListWrhousngDt);

    $("#stock_list_popup_option_wrap").slideUp(); // 옵션 목록 닫기
});

// 입고 정보 옵션 외 클릭 시 목록 닫기
$(document).on('click', function (e) {
    if (!$(e.target).closest('#stock_list_popup_wrhousngNo_span, #stock_list_popup_option_wrap').length) { // 클릭한 곳이 .input_con_select나 .input_con_option_wrap 내부가 아니면
        $('#stock_list_popup_option_wrap').slideUp();
    }
});

// 입고 정보 옵션 ESC키로 목록 닫기
$(document).on('keydown', function (e) {
    if (e.key === 'Escape') $('#stock_list_popup_option_wrap').slideUp();
});
/* End : 재고 관리 팝업 입고 번호 클릭 -> 목록 토글 ---------------------------------------------------------------------------*/




// 재고 삭제 버튼 삭제 확인 팝업 드러내기
$("#stock_list_popup_tbody").on("click", ".stock_list_del", function () {
    const lotNo = $(this).data("lotNo");
    const wrhousngNo = $(this).data("wrhousngNo");
    console.log(`휴지통 아이콘 클릭 시 lotNo=${lotNo}, wrhousngNo=${wrhousngNo}`);

    $("#stock_popup_del_lotNo").val(lotNo);
    $("#stock_popup_del_wrhousngNo").val(wrhousngNo);

    $("#stock_list_del_popup").show();
});
// 재고 삭제 확인 버튼: delInvntry(lotNo,wrhousngNo)
$("#stock_popup_del_btn").on("click", function () {
    const lotNo = $("#stock_popup_del_lotNo").val();
    const wrhousngNo = $("#stock_popup_del_wrhousngNo").val();
    console.log(`stock_list_del_popup의 lotNo=${lotNo}, wrhousngNo=${wrhousngNo}`);
    delInvntry(lotNo, wrhousngNo);
});

// 재고 수정 아이콘
$("#stock_list_popup_tbody").on("click", ".stock_list_upd", function () {
    const lotNo = $(this).closest("tr").find(".td_lotNo").text();
    const wrhousngNo = $(this).closest("tr").find(".td_wrhousngNo").text();
    const wrhousngDe = $(this).closest("tr").find(".td_wrhousngDe").text();
    const invntryUseTmlmtDe = $(this).closest("tr").find(".td_invntryUseTmlmtDe").text();

    const invntryQy = $(this).closest("tr").find(".td_invntryQy").text();

    $("#stock_list_popup_lotNo").val(lotNo);
    var imgHtml = $(".zone_popup_select img").prop("outerHTML"); // 기존 이미지 태그 추출
    $("#stock_list_popup_wrhousngNo_span").html(wrhousngNo + imgHtml);
    $("#stock_list_popup_wrhousngNo").val(wrhousngNo);
    $("#stock_list_popup_wrhousngDt").val(wrhousngDe);
    $("#stock_list_popup_invntryUseTmlmtDe_show").val(invntryUseTmlmtDe);
    $("#stock_list_popup_invntryUseTmlmtDe").val(invntryUseTmlmtDe.replace(/-/g, ""));
    $("#stock_list_popup_invntryQy").val(invntryQy);

    $(".stock_list_add").find("span").text("재고 수정");

});
// 재고관리 입력 초기화 버튼 클릭
$(".stock_list_popup_init").on("click", function () {
    $("#stock_list_popup_lotNo").val("");
    const selectedWrhousngNo = "입고 번호를 선택하세요."
    const imgHtml = $(".zone_popup_select img").prop("outerHTML"); // 기존 이미지 태그 추출
    $("#stock_list_popup_wrhousngNo_span").html(selectedWrhousngNo + imgHtml);
    $("#stock_list_popup_wrhousngDt").val("");
    $("#stock_list_popup_invntryUseTmlmtDe_show").val("");
    $("#stock_list_popup_invntryUseTmlmtDe").val("");
    $("#stock_list_popup_invntryQy").val("");

    $(".stock_list_add").find("span").text("재고 추가");
})

// // 재고 추가 버튼 재고 항목 추가
$(".stock_list_add").on("click", function () {
    if ($(this).find("span").text() == "재고 추가") {
        addMedicineStock('stock_list_popup');
    } else {
        updMedicineStock();
    }
});
