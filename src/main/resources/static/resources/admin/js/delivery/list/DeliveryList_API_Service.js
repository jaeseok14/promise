// header 기본 설정 fetch
async function safeFetchJsonResult(url, options = {}) {
    try {
        const response = await fetch(url, {
            ...options,
            headers: {
                ...options.headers,
                [csrfHeaderName]: csrfToken,
                "Content-Type": options.contentType || "application/json",
            },
        });

        if (!response.ok) {
            throw new Error(`HTTP 오류! 상태: ${response.status}`);
        }
        return await response.json();  // 필요 시 다른 타입으로 변경 가능
    } catch (error) {
        console.error("Fetch 요청 실패:", error);
        throw error;
    }
}
// 발주목록 불러오는 함수
async function getDlivyList({ tabName, stype, sword, page, startDe, endDe }) {
    let result = {};
    if (!tabName) {
        tabName = document.querySelector(".main_tab_on .tab_name").textContent; // 선택된 탭의 문자열 값 가져오기
    }
    console.log("선택된 탭 이름 : ", tabName);
    if (!stype) {
        stype = document.querySelector("#stype").textContent; // 검색 타입
    }
    console.log("선택된 검색 타입 : ", stype);
    if (!sword) {
        sword = document.querySelector("#sword").value; // 검색어
    }
    console.log("입력된 검색어 : ", sword);
    if (!page) {
        page = 1; // 검색 시 1페이지로 이동
    }
    console.log("선택된 페이지 : ", page);
    if (!startDe) {
        startDe = document.querySelector("#startDe").value; // 선택된 탭의 문자열 값 가져오기
    }
    console.log("선택된 시작일 : ", startDe);
    if (!endDe) {
        endDe = document.querySelector("#endDe").value; // 선택된 탭의 문자열 값 가져오기
    }
    console.log("선택된 종료일 : ", endDe);
    if (startDe && endDe && startDe > endDe) {
        let temp = startDe;
        startDe = endDe;
        endDe = temp;
        document.querySelector("#startDe").value = startDe;
        document.querySelector("#endDe").value = endDe;
    }
    try {
        const response = await fetch(
            `/admin/delivery/api/dlivys?tabName=${tabName}&stype=${stype}&sword=${sword}&page=${page}&startDe=${startDe}&endDe=${endDe}`,
            {
                method: "GET",
            });
        if (!response.ok) {
            throw new Error("네트워크에 문제가 있습니다.");
        }
        result = await response.json();
        /* result : Map{
            dataList: [
                dlivyVO = {
                    dlivyNo: dlivyNo, // (int)출고번호
                    userNo: userNo, // (int)사용자번호 : 누가 출고를 시켰는지
                    dlivyDt: dlivyDt, // (Date)출고일시
                    dlivySttus: dlivySttus, // (String)출고상태 : 출고대기/출고완료/배송완료
                    dlivyTy: dlivyTy, // (String)출고타입 : 발주/주문
                    dlivyRequstNo: dlivyRequstNo, // (int)출고요청번호
                    dlvyInvcNo: dlvyInvcNo, // (String)배송송장번호
                    dlvySttus: dlvySttus, // (String)배송상태 : 배송전/배송중/배송완료
                    totalDlivyQy: totalDlivyQy, // (int)총 출고 수량
                    bcncOrderDt: bcncOrderDt, // (Date)발주일시

                    bcncVO: {
                        bcncNm: bcncNm, // (String)거래처명
                        bcncParmacstNm: bcncParmacstNm, // (String)약사명
                        bcncAdres: bcncAdres, // (String)주소
                        bcncDetailAdres: bcncDetailAdres, // (String)상세주소
                    }, // (BcncVO)거래처
                }
            ],
            status: "success",
            pagingHtml : "",
        }
         */
        /* result : Map{
            status: "failed",
            statusCode: 404,
            message: "",
            error: ""
        }
        */
        if (result.status == "success") {
            return result;
        } else {
            console.log("목록 조회 여부 :", result.status);
            console.log("응답 HttpStatusCode : ", result.statusCode);
            console.log("에러 메시지 : ", result.message);
            throw new Error(result.error);
        }
    } catch (error) {
        console.log("발주 목록을 불러오지 못 했습니다!\n다시 시도해주세요.")
        console.error(error);
        console.log(error.message);
        return result;
    }
}
// 탭별 카운트 불러오는 함수
async function getDeliveryTabCount({ stype, sword, startDe, endDe }) {
    let result = {};
    if (!stype) {
        stype = document.querySelector("#stype").textContent; // 검색 타입
    }
    if (!sword) {
        sword = document.querySelector("#sword").value; // 검색어
    }
    if (!startDe) {
        startDe = document.querySelector("#startDe").value; // 선택된 탭의 문자열 값 가져오기
    }
    if (!endDe) {
        endDe = document.querySelector("#endDe").value; // 선택된 탭의 문자열 값 가져오기
    }
    if (startDe && endDe && startDe > endDe) {
        let temp = startDe;
        startDe = endDe;
        endDe = temp;
        document.querySelector("#startDe").value = startDe;
        document.querySelector("#endDe").value = endDe;
    }
    let queryParams = `?stype=${stype}&sword=${sword}&startDe=${startDe}&endDe=${endDe}`;
	console.log('queryParams',queryParams);
    try {
        const response = await fetch("/admin/delivery/api/tabcounts" + queryParams, {
            method: "GET",
        });
        if (!response.ok) {
			const result = await response.json();
			console.log('result : ',result);
            throw new Error("네트워크에 문제가 있습니다.");
        }
        result = await response.json();
        /* result : Map{
            status: "success",
            countMap: {
                totalCount
                , pendingCount
                , completedCount
                , deliveredCount
            }
        }
        */
        if (result.status == "success") {
            return result.countMap;
        } else {
            console.log("목록 조회 여부 :", result.status);
            throw new Error("출고 탭 카운트 조회에 실패했습니다.");
        }
    } catch (error) {
        console.error(error);
        console.log(error.message);
    }
}

// 사용 예시
// safeFetch("/api/data", {
//     method: "POST",
//     body: JSON.stringify({ key: "value" }),
// })
//     .then(data => {
//         console.log("서버 응답:", data);
//     })
//     .catch(error => {
//         // 에러 처리
//     });