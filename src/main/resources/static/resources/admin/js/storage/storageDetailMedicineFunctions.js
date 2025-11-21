/* 약품 정보 함수 ------------------------------------------------------------------------------*/
// 페이지 정보 초기화 함수
function initPage() {
    $("#page").val(1);
}
function getPage() {
    return $("#page").val();
}
function setPage(pageNo) {
    $("#page").val(pageNo);
}

function getSearchType() {
    return $("#stype").val();
}
function getSearchWord() {
    return $("#sword").val();
}

// 섹터별 약품 목록 렌더링 함수
function medicineList({ sectorSn, stype = "약품명", sword = "", page = 1 }) {
    if (!stype) {
        stype = "약품명";
    }
    if (!sword) {
        sword = "";
    }
    if (!page) {
        page = 1;
        initPage();
    }
    console.log("medicineList(sectorSn: " + sectorSn + ")실행!")

    $.ajax({
        url: `/admin/storage/api/medicines?sectorSn=${sectorSn}&stype=${stype}&sword=${sword}&page=${page}`,
        type: "GET",
        dataType: "json",
        success: function (result) {
            const $productArea = $("#productArea");
            const $pagingArea = $("#pagingArea");
            // result : pagingVO
            // result.dataList : prduct 목록
            // 목록 초기화
            $productArea.empty();
            $pagingArea.empty();
            console.log("result : ", result);
            // 응답 목록 출력
            // result가 정의됐고 dataList가 배열인지 확인
            if (result && Array.isArray(result.dataList)) {
                result.dataList.forEach(item => {
                    const row = `
                        <tr>
                            <td class="td_check"><input type="checkbox"></td>
                            <td class="td_id">${item.prductNo}</td>
                            <td class="td_name td_name_left">${item.prductNm}</td>
                            <td class="td_orderer">${item.totalQy}</td>
                            <td class="td_view stock_list_view" data-sectorSn="${sectorSn}" data-prductNo="${item.prductNo}">
                                <img src="${contextPath}/resources/admin/img/icon/search.svg" alt="상세보기">
                            </td>
                        </tr>
                    `;
                    $productArea.append(row);
                })
                const html = result.pagingHTML;
                $pagingArea.html(html);
            } else {
                const noDataRow = `
                    <tr>
                        <td class="td_name" colspan="6">등록된 의약품이 존재하지 않습니다.</td>
                    </tr>
                `;
                $productArea.append(noDataRow);
            }
        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);
        }
    })
}
// 팝업-새 약품 추가: 위치명 목록 조회 함수
function getSectorListForStockPopupOption() {
    const wrhousNo = $("#wrhousNo").val();
    $.ajax({
        url: "/admin/storage/api/sectors?wrhousNo=" + wrhousNo,
        type: "GET",
        dataType: "json",
        success: function (result) {
            // result -> SectorVO의 list
            const $stockPopupOptionWrap = $("#stock_popup_option_wrap");
            $stockPopupOptionWrap.html("");
            if (result != null && result != undefined) {
                console.log("탭 개수 : ", result.length);
                let flag = true;
                // $sectorContainer 목록 채우기
                result.forEach(item => {
                    const row = `
                        <span class="zone_popup_option">
                            ${item.sectorNm} (유형: ${item.sectorTyVO.sectorTyNm}, 최저 온도: ${item.sectorTyVO.lwetTp}℃, 최고 온도: ${item.sectorTyVO.topTp}℃, 면적: ${item.sectorAr} )
                            <input type="hidden" class="stock_popup_sectorSn" value="${item.sectorSn}" />
                        </span>
                    `;
                    $stockPopupOptionWrap.append(row);
                });
            } else {
                const noDataRow = `
                    <span class="zone_popup_option">
                        창고에 위치를 추가해주세요
                    </span>
                `;
                $stockPopupOptionWrap.append(noDataRow);
            }
        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);
            alert("위치 추가가 완료되지 않았습니다.\n\n다시 시도해주세요.")
        }
    })

}
// 팝업-새 약품 추가: 약품명 입고 약품 목록 조회 함수
function getWrhousngMdcinList(prductNm) {
    const $zonePopupSearchContainer = $(".zone_popup_search_container");
    $.ajax({
        url: "/admin/storage/api/wrhousng?prductNm=" + prductNm,
        type: "GET",
        dataType: "json",
        success: function (result) {
            // result : WrhousNgVO 목록
            $zonePopupSearchContainer.empty();
            if (result && Array.isArray(result)) {
                result.forEach(item => {
                    const maxLength = 28;
                    const prductNm = item.prductNm;
                    const truncatedNm = prductNm.length > maxLength ? prductNm.substring(0, maxLength) : prductNm;
                    const row = `
                    <span class="zone_popup_search_con">
                        <input type="hidden" value="${item.wrhousngNo}" class="zone_popup_search_no" />
                        <span class="zone_popup_search_id">[${item.prductNo}]</span>
                        <span class="zone_popup_search_trName">${truncatedNm}</span>
                        <input type="hidden" class="zone_popup_search_name" value="${prductNm}"/>
                        <span class="zone_popup_search_btn">선택하기</span>
                    </span>
                    `;
                    $zonePopupSearchContainer.append(row);
                });
            } else {
                const noDataRow = `
                    <span class="zone_popup_search_con">
                        <span class="zone_popup_search_id">Not Found</span>
                        <span class="zone_popup_search_name">일치하는 입고 약품명이 없습니다.</span>
                    </span>
                `;
                $zonePopupSearchContainer.append(noDataRow);
            }
        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);
        }
    })
}
// 팝업-새 약품 추가, 팝업-재고: 약품 재고 추가 함수
function addMedicineStock(prefix) {
    const spInvntryUseTmlmtDe = $("#stock_popup_invntryUseTmlmtDe_show").val();
    let cleanInvntryUseTmlmtDe = spInvntryUseTmlmtDe.replace(/-/g, "");
    $("#stock_popup_invntryUseTmlmtDe").val(cleanInvntryUseTmlmtDe);
    const slpInvntryUseTmlmtDe = $("#stock_list_popup_invntryUseTmlmtDe_show").val();
    cleanInvntryUseTmlmtDe = slpInvntryUseTmlmtDe.replace(/-/g, "");
    $("#stock_list_popup_invntryUseTmlmtDe").val(cleanInvntryUseTmlmtDe);

    const wrhousngNo = $(`#${prefix}_wrhousngNo`).val();
    const invntryUseTmlmtDe = $(`#${prefix}_invntryUseTmlmtDe`).val();
    const invntryQy = $(`#${prefix}_invntryQy`).val();
    const prductNo = $(`#${prefix}_prductNo`).val();
    const sectorSn = $(`#${prefix}_sectorSn`).val();

    // 유효성 검사
    if (!sectorSn) {
        alert("약품 추가 위치를 선택하세요.");
        return;
    }
    if (!prductNo) {
        alert("약품을 선택하세요.");
        return;
    }
    if (!invntryUseTmlmtDe) {
        alert("유통기한 일자를 선택하세요.");
        return;
    }
    if (!invntryQy) {
        alert("추가 수량을 입력하세요.");
        return;
    }
    const qyPattern = /^\d+$/;
    if (!qyPattern.test(invntryQy)) {
        alert("수량은 숫자만 입력하세요.");
        $(`#${prefix}_invntryQy`).focus();
        return;
    }
    // jsonData 객체 생성
    const jsonData = {
        wrhousngNo,
        invntryUseTmlmtDe,
        invntryQy,
        prductNo,
        sectorSn
    }
    // 비동기 insert 요청
    $.ajax({
        url: "/admin/storage/api/stock",
        type: "POST",
        contentType: "application/json;charset=utf-8",
        data: JSON.stringify(jsonData),
        dataType: "json",
        headers: {
            [csrfHeaderName]: csrfToken
        },
        success: function (result) {
            // result : 성공 시 "OK"
            if (result === "OK") {
                const stype = $("#stype").text();
                const sword = $("#sword").val();
                const page = Number($(".page_on").text());
                medicineList({ sectorSn, stype, sword, page });
                let hideFlag = true;
                if (prefix == "stock_list_popup") {
                    hideFlag = false;
                    getInvntryList(sectorSn, prductNo);
                }
                console.log("hideFlag : ", hideFlag);
                initPopup(hideFlag);
                alert("약품을 추가했습니다.");
            } else {
                alert("약품 추가 실패.\n다시 시도해주세요.");
            }
        },
        error: function (error, status, thrown) {
            alert("약품 추가를 실패했습니다.\n다시 시도해주세요!");
            console.log(error);
            console.log(status);
            console.log(thrown);
        }
    })
}

// 팝업-재고: 섹터-약품별 입고 정보 조회 함수
function getWrhousngVOList(sectorSn, prductNo) {
    const $stockListPopupOptionWrap = $("#stock_list_popup_option_wrap");

    $.ajax({
        url: `/admin/storage/api/wrhousngVOs?prductNo=${prductNo}&sectorSn=${sectorSn}`,
        type: "GET",
        dataType: "json",
        success: function (result) {
            // result : wrhousngVO 목록
            $stockListPopupOptionWrap.empty();
            if (result && Array.isArray(result)) {
                result.forEach(item => {
                    const wrhousngDe = item.wrhousngDt.substring(0, 11);

                    const row = `
                        <span class="zone_popup_option">
                            번호: [${item.wrhousngNo}], 일자: ${wrhousngDe}
                            <input type="hidden" class="stock_list_wrhousngNo" value="${item.wrhousngNo}"/>
                            <input type="hidden" class="stock_list_wrhousngDt" value="${wrhousngDe}"/>
                        </span>
                    `;
                    $stockListPopupOptionWrap.append(row);
                })
            } else {
                const noDataRow = `
                    <span class="zone_popup_option">
                        입고 번호 데이터가 존재하지 않습니다.
                    </span>
                `;
                $stockListPopupOptionWrap.append(noDataRow);
            }
        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);
        }

    })
}

// 약품 재고 수정 함수
function updMedicineStock() {
    const lotNo = $(`#stock_list_popup_lotNo`).val();
    const wrhousngNo = $(`#stock_list_popup_wrhousngNo`).val();

    const slpInvntryUseTmlmtDe = $("#stock_list_popup_invntryUseTmlmtDe_show").val();
    const invntryUseTmlmtDe = slpInvntryUseTmlmtDe.replace(/-/g, "");

    const invntryQy = $(`#stock_list_popup_invntryQy`).val();
    const prductNo = $(`#stock_list_popup_prductNo`).val();
    const sectorSn = $(`#stock_list_popup_sectorSn`).val();

    // 유효성 검사
    if (!wrhousngNo) {
        alert("입고 번호를 선택하세요");
        return;
    }
    if (!sectorSn) {
        alert("약품 추가 위치를 선택하세요.");
        return;
    }
    if (!prductNo) {
        alert("약품을 선택하세요.");
        return;
    }
    if (!invntryUseTmlmtDe) {
        alert("유통기한 일자를 선택하세요.");
        return;
    }
    if (!invntryQy) {
        alert("수량을 입력하세요.");
        return;
    }
    const qyPattern = /^\d+$/;
    if (!qyPattern.test(invntryQy)) {
        alert("수량은 숫자만 입력하세요.");
        $(`#${prefix}_invntryQy`).focus();
        return;
    }
    // jsonData 객체 생성
    const jsonData = {
        lotNo,
        wrhousngNo,
        invntryUseTmlmtDe,
        invntryQy,
        prductNo,
        sectorSn
    }

    $.ajax({
        url: "/admin/storage/api/invntry",
        type: "PUT",
        contentType: "application/json;charset=utf-8",
        data: JSON.stringify(jsonData),
        dataType: "json",
        headers: {
            [csrfHeaderName]: csrfToken,
        },
        success: function (result) {
            // result : 성공 시 "OK"
            if (result === "OK") {
                alert("재고를 수정했습니다.");
                getInvntryList(sectorSn, prductNo);
                const page = getPage();
                const stype = getSearchType();
                const sword = getSearchWord();
                medicineList({ sectorSn, page, stype, sword });
            } else {
                alert("수정 실패!\n다시 시도해주세요.");
            }
        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);
        }
    })
}


// 팝업-재고: 재고 삭제 함수
function delInvntry(lotNo, wrhousngNo) {
    console.log(`delInventory(${lotNo},${wrhousngNo})실행`);
    const sectorSn = $("#stock_list_popup_sectorSn").val();
    const prductNo = $("#stock_list_popup_prductNo").val();
    const stype = $("#stype").val();
    const sword = $("#sword").val();
    const page = $("#page").val();

    const jsonData = {
        lotNo,
        wrhousngNo
    }

    $.ajax({
        url: "/admin/storage/api/invntry",
        type: "DELETE",
        contentType: "application/json;charset=utf-8",
        data: JSON.stringify(jsonData),
        dataType: "json",
        headers: {
            [csrfHeaderName]: csrfToken,
        },
        success: function (result) {
            // result : 성공 시 "OK"
            if (result === "OK") {
                alert("삭제 완료했습니다.");
                getInvntryList(sectorSn, prductNo);
                medicineList({ sectorSn, stype, sword, page });
            } else {
                alert("삭제 실패.\n다시 시도해주세요.")
            }
        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);
        }
    });
}

// 팝업-재고: 섹터-약품별 재고 목록 렌더링 함수
function getInvntryList(sectorSn, prductNo) {
    console.log(`getInvntryList(${sectorSn},${prductNo})실행!`);
    const $stockListPopupTbody = $('#stock_list_popup_tbody');
    $.ajax({
        url: `/admin/storage/api/invntries?sectorSn=${sectorSn}&prductNo=${prductNo}`,
        method: 'GET',
        dataType: 'json',
        success: function (result) {
            // result : InvntryVO 목록
            if (result && Array.isArray(result)) {
                $stockListPopupTbody.empty();
                result.forEach(item => {
                    console.log(item.wrhousngDt);
                    const wrhousngDe = item.wrhousngDt.substring(0, 11);
                    const invntryUseTmlmtDe = item.invntryUseTmlmtDe;
                    const fmtInvntryUseTmlmtDe = invntryUseTmlmtDe.replace(/(\d{4})(\d{2})(\d{2})/, "$1-$2-$3");
                    const row = `
                    <tr>
                        <td class="td_date td_number td_lotNo">${item.lotNo}</td>
                        <td class="td_date td_number td_wrhousngNo">${item.wrhousngNo}</td>
                        <td class="td_date td_center td_wrhousngDe">${wrhousngDe}</td>
                        <td class="td_date td_center td_invntryUseTmlmtDe">${fmtInvntryUseTmlmtDe}</td>
                        <td class="td_name td_invntryQy">${item.invntryQy}</td>
                        <td class="td_view stock_list_upd">
                            <img src="${contextPath}/resources/admin/img/icon/drug.svg" alt="수정">
                        </td>
                        <td class="td_view stock_list_del" data-lot-no="${item.lotNo}" data-wrhousng-no="${item.wrhousngNo}">
                            <img src="${contextPath}/resources/admin/img/icon/trash.svg" alt="삭제">
                        </td>
                    </tr>
                `;
                    $stockListPopupTbody.append(row);
                });
            } else {
                const noDataRow = `
                    <tr>
                        <td class="td_name" colspan="6">재고를 추가해주세요.</td>
                    </tr>
                `;
                $stockListPopupTbody.append(noDataRow);
            }
        },
        error: function (thrown, status, error) {
            console.log(error);
            console.log(status);
            console.log(thrown);
        }
    });
}



// 약품 일괄 등록 버튼 함수