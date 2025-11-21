$(function () {
    initMap(); // 초기 지도 렌더링 함수 호출
    sectorList(); // 섹터 목록 렌더링 함수 호출
});
// 초기 렌더링 -----------------------------------------------------------------------
// 지도 렌더링 함수
function initMap() {
    const wrhousNm = $("#wrhousNm").val(); // 창고명
    const wrhousBassAdres = $("#wrhousBassAdres").val(); // 창고 기본 주소
    console.log(wrhousNm);
    console.log(wrhousBassAdres);
    // 카카오 지도 API 사용
    const mapContainer = document.querySelector("#daumRoughmapContainer1754809605138"); // 지도를 표시할 div 
    mapOption = {
        center: new kakao.maps.LatLng(36.3364, 127.3936), // 지도의 중심좌표(대덕인재개발원)
        level: 3 // 지도의 확대 레벨
    };

    // 지도를 생성합니다    
    const map = new kakao.maps.Map(mapContainer, mapOption);

    // 주소-좌표 변환 객체를 생성합니다
    const geocoder = new kakao.maps.services.Geocoder();

    // 주소로 좌표를 검색합니다
    geocoder.addressSearch(wrhousBassAdres, function (result, status) {

        // 정상적으로 검색이 완료됐으면 
        if (status === kakao.maps.services.Status.OK) {

            var coords = new kakao.maps.LatLng(result[0].y, result[0].x);

            // 결과값으로 받은 위치를 마커로 표시합니다
            var marker = new kakao.maps.Marker({
                map: map,
                position: coords
            });

            // 인포윈도우로 장소에 대한 설명을 표시합니다
            var infowindow = new kakao.maps.InfoWindow({
                content: '<div style="width:150px;text-align:center;padding:6px 0;">' + wrhousNm + '</div>'
            });
            infowindow.open(map, marker);

            // 지도의 중심을 결과값으로 받은 위치로 이동시킵니다
            map.setCenter(coords);
        }
    });
}
// 섹터 목록 렌더링 함수
function sectorList(reRenderSectorSn) {
    console.log("sectorList()실행");
    const wrhousNo = $("#wrhousNo").val();

    $.ajax({
        url: "/admin/storage/api/sectors?wrhousNo=" + wrhousNo,
        type: "GET",
        // contentType: "application/json; charset=utf-8",
        // data: JSON.stringify({ wrhousNo: wrhousNo }),
        dataType: "json",
        success: function (result) {
            // result -> SectorVO의 list
            const $zoneTabContainer = $(".zone_tab_container");
            $zoneTabContainer.html("");
            if (result != null && result != undefined) {
                console.log("탭 개수 : ", result.length);
                let flag = true;
                // $sectorContainer 목록 채우기
                result.forEach(item => {
                    const row = `
                    <span class="zone_tab_con">
                        <input type="hidden" class="sectorSn" value="${item.sectorSn}" />
                        <span class="zone_tab_name">${item.sectorNm}<span
                            class="zone_setting">수정</span></span>
                        <span class="zone_tab_sub_wrap">
                            <input type="hidden" class="sectorTyNo" value="${item.sectorTyNo}" />
                            <span class="zone_tab_sub sector_type">${item.sectorTyVO.sectorTyNm}</span>
                            <span class="zone_tab_sub sector_area">${item.sectorAr}</span>
                            <span class="zone_tab_sub sector_temp">${item.sectorTyVO.lwetTp} ~ ${item.sectorTyVO.topTp}℃</span>
                        </span>
                    </span>
                    `;
                    $zoneTabContainer.append(row);
                });
                // 매개변수 혹은 가장 첫 번째 위치(섹터) 활성화
                const $zoneTabCons = $zoneTabContainer.children(".zone_tab_con");
                let sectorSn; // 초기 섹터의 sectorSn 값 가져오기

                if (!reRenderSectorSn) { // 매개변수가 존재하지 않으면 첫 섹터의 의약품 목록 활성화 렌더링
                    const $firstZoneTabCon = $zoneTabCons.first();
                    sectorSn = $firstZoneTabCon.find(".sectorSn").val();

                    $firstZoneTabCon.addClass("zone_tab_con_on");
                } else {
                    console.log("reRenderSectorSn : ", reRenderSectorSn);
                    $zoneTabCons.each(function () {
                        const $zoneTabCon = $(this);
                        const val = $zoneTabCon.find(".sectorSn").val();
                        console.log("val : ", val);
                        // 매개변수 값과 일치하는 sectorSn을 자식으로 갖는 zoneTabCon 클래스 추가
                        if (val.trim() === String(reRenderSectorSn).trim()) {
                            sectorSn = reRenderSectorSn;
                            $zoneTabCon.addClass("zone_tab_con_on");
                            return false;
                        }
                    })
                }
                // console.log("섹터 순번 : ", sectorSn);   // 디버깅용
                medicineList({ sectorSn }); // 초기 섹터의 약품 목록 렌더링
                initPage();
            } else {
                const noDataRow = `
                    <span class="zone_tab_con zone_tab_con_on">
                        <span class="zone_tab_name">데이터 없음</span>
                        <span class="zone_tab_sub_wrap">
                            <span class="zone_tab_sub sector_type">위치를 추가해주세요</span>
                        </span>
                    </span>
                `;
                $zoneTabContainer.append(noDataRow);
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

// 팝업 초기화 함수 ----------------------------------------------------------------
function initPopup(hide = true) {
    console.log(`initPopup(${hide})실행`);
    if (hide) {
        // 팝업 숨기기
        $(".zone_popup").hide();
        $(".stock_list_popup").hide();
        $(".stock_popup").hide();

        // 약품 추가 삭제 아이콘
        $(".stock_popup_delete").show();
    }

    // 팝업 input tag 초기화
    $(".popup_input_clear").val("");
    $(".stock_list_add").find("span").text("재고 추가");

    // 위치 추가 / 수정 유형 선택 초기화
    const selectedSectorTyText = "위치 유형을 선택하세요.";
    const selectedSectorNmText = "위치명을 선택하세요.";
    const selectedWrhousngNo = "입고 번호를 선택하세요."
    const imgHtml = $(".zone_popup_select img").prop("outerHTML"); // 기존 이미지 태그 추출
    $("#zone_popup_sectorTyNm").html(selectedSectorTyText + imgHtml);
    $("#stock_popup_sectorNm").html(selectedSectorNmText + imgHtml);
    $("#stock_list_popup_wrhousngNo_span").html(selectedWrhousngNo + imgHtml);
};


/* 창고 정보 함수 ------------------------------------------------------------------------------*/

// 창고 관리자 정보 비동기 조회 함수
function getAdminList() {
    console.log("getAdminList()실행!");
    const $managerChangeContainer = $(".manager_change_container");
    $.ajax({
        url: "/admin/storage/api/admins",
        type: "GET",
        dataType: "json",
        success: function (result) {
            // result : MberList
            console.log("result : ", result);
            if (result && Array.isArray(result)) {
                $managerChangeContainer.empty();
                result.forEach(item => {
                    const row = `
                    <span class="manager_change_con">
                        <input type="hidden" class="manager_change_userNo"value="${item.userNo}"/>
                        <input type="hidden" class="manager_change_tel"value="${item.userMbtlnum}"/>
                        <span class="manager_change_deptNm">${item.deptNm}</span>
                        <span class="manager_change_name">${item.userNm}</span>
                    </span>
                    `;
                    $managerChangeContainer.append(row);
                });
            } else {
                alert("관리자 명단을 조회할 수 없습니다!\n시스템 관리자에게 문의하세요.");
            }
        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);
            alert("관리자 명단을 조회할 수 없습니다.\n시스템 관리자에게 문의하세요.");
        }
    })
}

// 창고 정보 수정 함수
function updStorage() {
    console.log("updStorage()실행");
    const wrhousNo = $("#wrhousNo").val(); // 창고 번호
    console.log("wrhousNo : ", wrhousNo);
    const wrhousNm = $('#wrhousNm').val().trim(); // 창고명
    const userNo = $('#userNo').val(); // 관리자 번호, 선택된 option의 value 값
    const wrhousSttus = $("#wrhousSttus").text().trim(); // 창고 사용여부
    const wrhousAr = $('#wrhousAr').val().trim(); // 창고 면적
    const wrhousBassAdres = $('#wrhousAdres').val().split(", ")[0].trim()  // 창고 기본 주소
    const wrhousDetailAdres = $('#wrhousAdres').val().split(", ")[1].trim()  // 창고 기본 주소
    // 창고 우편번호 (주소 API로 변경 필요)
    const wrhousZip = $("#wrhousZip").val();
    console.log("wrhousZip : ", wrhousZip);
    const wrhousRm = $("#wrhousRm").text().trim(); // 창고 비고
    // 입력값 유효성 검사
    if (!wrhousNm) {
        alert('창고명을 입력해주세요.');
        $('#wrhousNm').focus();
        return;
    }
    const byteSize = str => new Blob([str]).size;
    if (byteSize(wrhousNm) > 50) {
        alert('창고명이 너무 깁니다.');
        $('#zone_popup_sectorNm').focus();
        return;
    }
    if (!userNo) {
        alert('창고 관리자를 선택해주세요.');
        return;
    }
    if (!wrhousAr) {
        alert('창고 면적을 입력해주세요.');
        $('#wrhousAr').focus();
        return;
    }
    if (!wrhousBassAdres) {
        alert('창고 주소를 입력해주세요.');
        $('#wrhousAdres').focus();
        return;
    }
    // AJAX 요청으로 데이터 전송
    const jsonData = {
        wrhousNo: wrhousNo,
        wrhousNm: wrhousNm,
        userNo: userNo,
        wrhousSttus: wrhousSttus,
        wrhousAr: wrhousAr,
        wrhousRm: wrhousRm,
        wrhousBassAdres: wrhousBassAdres,
        wrhousDetailAdres: wrhousDetailAdres,
        wrhousZip: wrhousZip
    };
    $.ajax({
        url: "/admin/storage/api/storage",
        type: "PUT",
        contentType: "application/json;charset=utf-8", // JSON 형식으로 전송
        data: JSON.stringify(jsonData),
        headers: {
            [csrfHeaderName]: csrfToken // CSRF 토큰 헤더에 추가
        },
        success: function (result) {
            console.log("result : ", result);
            if (result === "OK") {
                alert("창고 정보가 성공적으로 수정되었습니다.");
                location.reload(); // 성공 시 페이지 새로고침
            } else {
                alert("창고 정보 수정에 실패했습니다! 다시 시도해주세요.");
            }
        },
        error: function (error, status, thrown) {
            alert("창고 정보 수정에 실패했습니다. 다시 시도해주세요.");
            console.error("Error:", error);
            console.error("Error:", status);
            console.error("Error:", thrown);
        }
    })

}

// 창고 삭제 함수
function delStorage() {
    const wrhousNo = $("#wrhousNo").val(); // 창고 번호
    // AJAX 요청으로 데이터 전송
    $.ajax({
        url: "/admin/storage/api/storage",
        type: "DELETE",
        contentType: "application/json", // JSON 형식으로 전송
        data: JSON.stringify({ wrhousNo: wrhousNo }),
        headers: {
            [csrfHeaderName]: csrfToken // CSRF 토큰 헤더에 추가
        },
        success: function (result) {
            if (result === "OK") {
                alert("창고가 성공적으로 삭제되었습니다.");
                window.location.href = "/admin/storageList"; // 성공 시 창고 목록 페이지로 이동
            } else {
                alert("창고 삭제에 실패했습니다! 다시 시도해주세요.");
            }
        },
        error: function (xhr, status, error) {
            alert("창고 삭제에 실패했습니다. 다시 시도해주세요.");
            console.error("Error:", error);
        }
    })

}



/* 위치(섹터) 정보 함수 ------------------------------------------------------------------------------*/

// 위치 추가 -> 섹터 유형 목록 비동기 요청, 응답을 zone_popup_option_wrap 내부에 출력하는 함수
function getSectorTyListForZonePopupOption() {
    const $zone_popup_option_wrap = $("#zone_popup_option_wrap");
    $.ajax({
        url: "/admin/storage/api/sectorTys",
        type: "GET",
        dataType: "json",
        success: function (result) {
            // result == sectorTy의 목록
            // 섹터 유형 목록 초기화
            $zone_popup_option_wrap.html("");
            if (result != null) {
                // 섹터 유형 목록 출력
                result.forEach(item => {
                    const row = `
                    <span class="zone_popup_option">
                        ${item.sectorTyNm} ( 최저 온도: ${item.lwetTp}℃, 최고 온도: ${item.topTp}℃ )
                        <input type="hidden" value="${item.sectorTyNo}" class="zone_popup_sectorTyNo"/>
                        <input type="hidden" value="${item.lwetTp}" class="zone_popup_lwetTp"/>
                        <input type="hidden" value="${item.topTp}" class="zone_popup_topTp"/>
                    </span>
                    `;
                    $zone_popup_option_wrap.append(row);
                })
            } else {
                alert("위치 유형이 존재하지 않습니다.\n관리자에게 문의하세요.")
            }
        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);
        }
    })
}

// 위치(섹터) 추가 함수
function addSector() {
    console.log("addSector()실행!");
    const sectorNm = $("#zone_popup_sectorNm").val();
    const sectorTyNo = $("#zone_popup_sectorTyNo").val();
    const wrhousNo = $("#wrhousNo").val();
    const sectorAr = $("#zone_popup_sectorAr").val();
    // 입력값 유효성 검사
    if (!sectorNm) {
        alert('위치명을 입력해주세요.');
        $('#zone_popup_sectorNm').focus();
        return;
    }
    const byteSize = str => new Blob([str]).size;
    if (byteSize(sectorNm) > 20) {
        alert('위치명은 한글 6자 이하로 입력해주세요.');
        $('#zone_popup_sectorNm').focus();
        return;
    }
    if (!sectorTyNo) {
        alert('위치 유형을 선택해주세요.');
        return;
    }
    if (!sectorAr) {
        alert('위치 면적을 입력해주세요.');
        $('#zone_popup_sectorAr').focus();
        return;
    }

    const jsonData = {
        sectorNm,
        sectorTyNo,
        wrhousNo,
        sectorAr
    };

    $.ajax({
        url: "/admin/storage/api/sector",
        type: "POST",
        contentType: "application/json;charset=utf-8",
        data: JSON.stringify(jsonData),
        dataType: "json",
        headers: {
            [csrfHeaderName]: csrfToken,
        },
        success: function (result) {
            // result : 추가 성공 시 추가된 위치(섹터)의 sectorSn값
            console.log("result : ", result);
            if (result === "FAILED") {
                alert("위치 추가를 실패했습니다.\n다시 시도해주세요.");
            } else {
                const sectorSn = result;
                alert("위치를 추가하였습니다.");
                sectorList(sectorSn);
                initPopup();
            }

        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);

        }
    })

}

// 위치(섹터) 수정 함수
function updSector() {
    const sectorSn = $("#zone_popup_sectorSn").val();
    const sectorNm = $("#zone_popup_sectorNm").val();
    const sectorTyNo = $("#zone_popup_sectorTyNo").val();
    const sectorAr = $("#zone_popup_sectorAr").val();

    const jsonData = {
        sectorSn: sectorSn,
        sectorNm: sectorNm,
        sectorTyNo: sectorTyNo,
        sectorAr: sectorAr
    }
    $.ajax({
        url: "/admin/storage/api/sector",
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
                alert("위치 정보를 수정했습니다!");
                initPopup(); // 팝업 input 태그 초기화
                sectorList(sectorSn); // 위치(섹터) 목록 재 출력
            } else {
                alert("위치 정보 수정에 실패했습니다.\n다시 시도해주세요.");
            }
        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);
            alert("위치 수정에 실패했습니다.\n다시 시도해주세요.");
        }
    })
}

// 위치(섹터) 삭제 함수
function delSector(delId) {
    console.log("delSector(" + delId + ")실행!");
    const sectorSn = +delId;

    $.ajax({
        url: "/admin/storage/api/sector",
        type: "DELETE",
        contentType: "application/json;charset=utf-8",
        data: JSON.stringify({ sectorSn: sectorSn }),
        dataType: "json",
        headers: {
            [csrfHeaderName]: csrfToken,
        },
        success: function (result) {
            // result : 삭제 성공 시 "OK"
            if (result === "OK") {
                alert("삭제 성공!");
                initPopup();
                sectorList();
            } else {
                alert("위치 삭제 실패했습니다.\n다시 시도해주세요.")
            }
        },
        error: function (error, status, thrown) {
            console.log(error);
            console.log(status);
            console.log(thrown);
        }
    })
}

