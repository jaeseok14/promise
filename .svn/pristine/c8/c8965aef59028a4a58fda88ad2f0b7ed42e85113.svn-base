// 발주 목록 데이터를 받아 출력하는 함수
function renderBcncOrderList(result) {
    const orderingArea = document.querySelector("#orderingArea");
    orderingArea.innerHTML = "";
    // console.log("result : ", result);
    /* result : Map{
            dataList: [
                bcncOrderVO:{
                    bcncOrderNo;  발주번호 , 1
                    bcncOrderDt; /* 발주일시,
                    bcncOrderSttus; /* 발주상태,
                    bcncNo,
                    atmcOrderNo,
                    bcncVO :{
                        bcncNm; /* 거래처명,
                        bcncParmacstNm; /* 약사명
                    },
                    bcncOrderDetailList: [
                        bcncOrderDetailVO:{
                            bcncOrderQy; /* 발주수량 ,
                            prdlstSlePc; /* 판매가, 1000
                            prductNo, 2601
                            prductNm
                        }
                    ],
                    bcncSetleVO : {
                        bcncSetleDetailList:[
                            bcncSelteDetailVO:{
                                bcncSetleMthd; /* 결제방식,
                                setlePc; /* 결제금액,
                            }
                        ]
                    },
                }
            ],
            status: "success",
            pagingHtml: "",
        }
         */
    if (result.status === "success" && result.dataList && Array.isArray(result.dataList) && result.dataList.length > 0) {
        result.dataList.forEach(item => {
            // item : bcncOrderVO
            let sumQy = 0;
            let sumPrice = 0;
            let usedPoints = 0;
            let prductNms = []; // 타이레놀 외 15정?
            let setleMthd = "";
            if (item.bcncOrderDetailList && Array.isArray(item.bcncOrderDetailList)) {
                // 발주 상세 정보
                item.bcncOrderDetailList.forEach(orderDetail => {
                    prductNms.push(orderDetail.prductNm);
                    sumQy += orderDetail.bcncOrderQy;
                    sumPrice += orderDetail.bcncOrderQy * orderDetail.prdlstSlePc;
                });
            }
            if (item.bcncSetleVO) {
                if (item.bcncSetleVO.bcncSetleDetailList && Array.isArray(item.bcncSetleVO.bcncSetleDetailList)) {
                    // 결제 정보
                    item.bcncSetleVO.bcncSetleDetailList.forEach(bcncSetleDetail => {
                        // console.log("item.bcncSetleVO.bcncSetleDetailList.bcncSetleDetail : ", bcncSetleDetail);
                        // console.log("결제방식 : ", bcncSetleDetail.bcncSetleMthd);
							console.log("조건문 전",item.bcncSetleVO.bcncSetleNo,"setleMthd:	",setleMthd);
						
						if (bcncSetleDetail.bcncSetleMthd == '포인트결제') {
                            // console.log("bcncSetleDetail.bcncSetleMthod : ", bcncSetleDetail.bcncSetleMthd);
                            usedPoints = bcncSetleDetail.setlePc;
							if(setleMthd != "후불결제"){
	                            setleMthd = bcncSetleDetail.bcncSetleMthd;
							}
                        }  else if(bcncSetleDetail.bcncSetleMthd != '포인트결제'){
                            // console.log("bcncSetleDetail.bcncSetleMthod : ", bcncSetleDetail.bcncSetleMthd);
                            setleMthd = bcncSetleDetail.bcncSetleMthd;
                        }
							console.log("조건문 후",item.bcncSetleVO.bcncSetleNo,"setleMthd:	",setleMthd);
                    })
                }
                if (!setleMthd) {
                    setleMthd = "후불결제";
                }
            }
							console.log("forEach 후",item.bcncSetleVO.bcncSetleNo,"setleMthd:	",setleMthd);
            const totalQy = sumQy.toLocaleString();
            const totalPrice = sumPrice.toLocaleString(); // 3자리마다 , 추가?
            const totalPoint = usedPoints.toLocaleString();
            const bcncOrderDe = item.bcncOrderDt.substring(0, 10);
            const orderStateNo = item.bcncOrderSttus == '요청' ? 1
                : item.bcncOrderSttus == '취소' ? 2
                    : item.bcncOrderSttus == '반려' ? 3
                        : 4; // 승인
            const row = `
            <tr>
                <td class="td_check"><input type="checkbox"></td>
                <td class="td_wholePrice">${item.bcncOrderNo}</td>
                <td class="td_brand">${item.bcncVO.bcncNm}</td>
                <td class="td_orderer">${item.bcncVO.bcncParmacstNm}</td>
                <td class="td_name td_name_left">
                    ${prductNms.length <= 1 ? prductNms[0] : (prductNms[0] + ' 외 ' + (prductNms.length - 1) + '제품')}
                    <input type="hidden" value="${prductNms}" class="prduct_nm_list"/>
                </td>
                <td class="td_price">${totalQy}</td>
                <td class="td_price">${totalPrice}</td>
                <td class="td_type">${setleMthd}</td>
                <td class="td_price">${totalPoint}</td>
                <td class="td_date">${bcncOrderDe}</td>
                <td class="td_state"><span class="order_state${orderStateNo}">${item.bcncOrderSttus}</span></td>
                <td class="td_view">
                    <button type="button" class="detailBtn" data-bcnc-order-no="${item.bcncOrderNo}">
                        <img src="${contextPath}/resources/admin/img/icon/search.svg" alt="상세보기">
                    </button>
                </td>
            </tr>
        `;
            orderingArea.insertAdjacentHTML('beforeend', row);
        });
    } else {
        const noDataRow = `
            <tr>
                <td colspan="12" class="">${result}</td>
            </tr>
        `;
        orderingArea.insertAdjacentHTML('beforeend', noDataRow);
    }
}
/* 렌더링 html 예시
    <tr>
         <td class="td_check td_check_all"><input type="checkbox"></td>
         <td class="td_wholePrice">발주번호</td>
         <td class="td_brand">거래처명</td> 발주관리 VO - bcncNm
         <td class="td_orderer">대표자명</td> 발주관리 VO - bcncPharmacstNm
         <td class="td_name">주문제품</td> 발주관리 VO - List<발주상세관리VO> - 제품VO - prductNm
         <td class="td_price">총 주문수량</td> 
         <td class="td_price">총 금액</td>
         <td class="td_type">결제방식</td>
         <td class="td_price">포인트사용</td>
         <td class="td_date">발주일자</td>
         <td class="td_state">상태</td>
         <td class="td_view">상세보기</td>
     </tr>
    */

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
    // countMap: {
    //     TOTALCOUNT: 100,
    //     REQUESTCOUNT: 100,
    //     APPROVECOUNT: 50,
    //     REJECTCOUNT: 30,
    //     CANCLECOUNT: 20
    // }
    // console.log("tabName, stype, sword, startDe, endDe => ",tabName, stype, sword, startDe, endDe);
    const countMap = await getTabCount({ stype, sword, startDe, endDe });
    console.log("countMap", countMap);
    if (countMap) {
        document.querySelector("#totalCount").textContent = countMap.TOTALCOUNT;
        document.querySelector("#requestCount").textContent = countMap.REQUESTCOUNT;
        document.querySelector("#approveCount").textContent = countMap.APPROVECOUNT;
        document.querySelector("#rejectCount").textContent = countMap.REJECTCOUNT;
        document.querySelector("#cancleCount").textContent = countMap.CANCELCOUNT;
    }
    console.log("countMap", countMap);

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

