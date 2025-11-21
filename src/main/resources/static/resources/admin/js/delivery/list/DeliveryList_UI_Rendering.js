// 출고 목록 데이터를 받아 출력하는 함수
function renderDlivyList(result) {
    const deliveryArea = document.querySelector("#deliveryArea");
    deliveryArea.innerHTML = "";
    // console.log("result : ", result);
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
            pagingHtml: "",
        }
         */
    if (result.status === "success" && result.dataList && Array.isArray(result.dataList) && result.dataList.length > 0) {
        result.dataList.forEach(item => {
            // item : bcncVO
            const dlivyStateNo = item.dlivySttus == '출고대기' ? 1 : item.dlivySttus == '배송완료' ? 2 : 4;
            // item = {
            //     dlivyNo: dlivyNo, // (int)출고번호
            //     userNo: userNo, // (int)사용자번호 : 누가 출고를 시켰는지
            //     dlivyDt: dlivyDt, // (Date)출고일시
            //     dlivySttus: dlivySttus, // (String)출고상태 : 출고대기/출고완료/배송완료
            //     dlivyTy: dlivyTy, // (String)출고타입 : 발주/주문
            //     dlivyRequstNo: dlivyRequstNo, // (int)출고요청번호
            //     dlvyInvcNo: dlvyInvcNo, // (String)배송송장번호
            //     dlvySttus: dlvySttus, // (String)배송상태 : 배송전/배송중/배송완료
            //     totalDlivyQy: totalDlivyQy, // (int)총 출고 수량
            //     bcncOrderDt: bcncOrderDt, // (Date)발주일시

            //     bcncVO: {
            //         bcncNm: bcncNm, // (String)거래처명
            //         bcncParmacstNm: bcncParmacstNm, // (String)약사명
            //         bcncAdres: bcncAdres, // (String)주소
            //         bcncDetailAdres: bcncDetailAdres, // (String)상세주소
            //     }, // (BcncVO)거래처
            // }
            const row = `
            <tr>
                <td class="td_check"><input type="checkbox"></td>
                <td class="td_brand">${item.dlivyNo}</td>
                <td class="td_brand">${item.bcncVO.bcncNm}</td>
                <td class="td_orderer">${item.bcncVO.bcncParmacstNm}</td>
                <td class="td_name td_name_left">${item.bcncVO.bcncAdres} ${item.bcncVO.bcncDetailAdres ? item.bcncVO.bcncDetailAdres : ''}</td>
                <td class="td_price">${item.totalDlivyQy.toLocaleString()}</td>
                <td class="td_date">${item.bcncOrderDt.substring(0, 10)}</td>
                <td class="td_date">${item.dlivyDt ? item.dlivyDt.substring(0, 10) : "-"}</td>
                <td class="td_state"><span class="order_state${dlivyStateNo}">${item.dlivySttus}</span></td>
                <td class="td_view">
                    <button type="button" class="detailBtn" data-dlivy-no="${item.dlivyNo}">
                        <img src="${contextPath}/resources/admin/img/icon/search.svg"
                            alt="상세보기">
                    </button>
                </td>
            </tr>
        `;
            deliveryArea.insertAdjacentHTML('beforeend', row);
        });
    } else {
        const noDataRow = `
            <tr>
                <td colspan="10" class="">${result}</td>
            </tr>
        `;
        deliveryArea.insertAdjacentHTML('beforeend', noDataRow);
    }
}
// 페이징 html 렌더링 함수
async function renderTabCountAndPagingHtml({ pagingHtml, stype, sword, startDe, endDe }) {
    const pagingArea = document.querySelector("#pagingArea");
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
    /* countMap: {
        totalCount
        , pendingCount
        , completedCount
        , deliveredCount
     }
    */
    // console.log("tabName, stype, sword, startDe, endDe => ",tabName, stype, sword, startDe, endDe);
    const countMap = await getDeliveryTabCount({ stype, sword, startDe, endDe });
    console.log("countMap", countMap);
    if (countMap) {
        document.querySelector("#totalCount").textContent = countMap.TOTALCOUNT;
        document.querySelector("#pendingCount").textContent = countMap.PENDINGCOUNT;
        document.querySelector("#completedCount").textContent = countMap.COMPLETEDCOUNT;
        document.querySelector("#deliveredCount").textContent = countMap.DELIVEREDCOUNT;
    }
    // console.log("countMap", countMap);

    pagingArea.innerHTML = pagingHtml;
}

// 현재 날짜 문자열로 반환 함수
function getCurrentDateString() {
    const date = new Date();
    const year = date.getFullYear();
    const month = `${date.getMonth() + 1}`.padStart(2, '0');
    const day = `${date.getDate()}`.padStart(2, '0');
    return `${year}-${month}-${day}`;
}
function getDateStringDaysAgo(daysAgo) {
    const date = new Date();
    date.setDate(date.getDate() - daysAgo);  // daysAgo 일 전 날짜로 설정
    const year = date.getFullYear();
    const month = `${date.getMonth() + 1}`.padStart(2, '0');
    const day = `${date.getDate()}`.padStart(2, '0');
    return `${year}-${month}-${day}`;
}

