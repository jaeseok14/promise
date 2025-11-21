// jsonData 생성용 함수
function htmlToJson(action) {
    // 테이블 생성 순서 및 컬럼, 데이터 획득처(시퀀스, 클라이언트, 서버)
    // 저장 / 불러오기------------------------------------------------
    /*  거래처 장바구니
        (시)장바구니번호
        (클)거래처번호
    */
    /*  거래처 장바구니 항목
         (시)항목번호
         (클)수량
         (서)장바구니번호
         (클)제품번호
     */
    // 발주-----------------------------------------------------------
    /*  자동발주
        (시)자동발주번호 atmcOrderNo
        (클)거래처 번호 bcncNo
        (?클)수량 atmcOrderQy
        (서)자동발주 신청일 atmcOrderDt
        (클)자동발주 시작일 atmcOrderBeginDe
        (클)자동발주 사용 여부 atmcOrderYn
    */
    /*  발주관리 BcncOrderVO
        (시)발주번호 bcncOrderNo
        (서)발주일시 bcncOrderDt
        (서)발주상태 bcncOrderSttus
        (클)요청내용 bcncOrderRequstCn
        (클)결제총액 setleTotamt
        (클)결제상태 setleSttus
        (클)거래처 번호 bcncNo
        (서)자동발주 번호 atmcOrderNo
        private BusinessConnectionVO businessConnectionVO; /* 거래처 VO 
	
        private BcncSetleVO bcncSetleVO; /* 거래처 결제관리 VO 
        
        private BcncOrderCanclDtlsVO bcncOrderCanclDtlsVO; /* 발주취소내역 VO 

        private List<BcncOrderDetailVO> bcncOrderDetailList; /* 발주 상세 VO 목록 
    */
    /*  발주상세관리
        (시)발주상세번호 bcncOrderDetailNo
        (클)발주수량 bcncOrderQy
        (서)단가 prdlstUntpc
        (서)판매가 prdlstSlePc
        (서)비고 bcncOrderRm
        (서)발주번호 bcncOrderNo
        (클)제품번호 prductNo
        private PrductVO prductVO  /* 제품 VO
    */
    /*  미수금 이력
        (시)미수금 이력번호 unclamtHistNo
        (서)이력발생일시 unclamtHistDt
        (서)타입 unclamtHistTy
        (클)변동액 unclamtChangeAmount
        (서)비고/사유 unclamtHistRm
        (클)거래처번호 bcncNo
        (서)발주번호 bcncOrderNo
        (서)반품번호 rtngudNo
    */
    /*  거래처 결제관리
        (시)결제번호 bcncSetleNo
        (클)결제총액 bcncSetleTotamt
        (서)결제등록일시 bcncRegistSetleDt
        (클)결제상태 bcncSetleSttus
        (서)발주번호 bcncOrderNo
        (클)거래처번호 bcncNo
        private List<BcncSetleDetailVO> bcncSetleDetailList; /* 거래처 결제 상세 VO 목록
    */
    /*  거래처 결제상세
        (시)상세번호 bcncSetleDetailNo
        (서)결제번호 bcncSetleNo
        (클)결제방식 bcncSetleMthd
        (클)결제금액 setlePc
        (서)결제일시 bcncSetleDt
    */
    /*  거래처 포인트내역
        (시)포인트 내역번호 bcncPointDtlsNo
        (클)사용타입 bcncPointTy
        (클)변동포인트 bcncChangePoint
        (서)변동일시 bcncPointChangeDt
        (?클)비고 bcncPointDtlsRm
        (클)거래처번호 bcncNo
        (서)발주번호 bcncOrderNo
        (서)반품번호 rtngudNo
    */
    // 화면 추출 값 --------------------------------------------------------------------------------------
    const bcncNo = $("#bcnc_no").val(); // 거래처 번호

    const prducts = $(".ordering_form_list_con"); // 발주 목록에 추가된 약품 내용을 담고있는 jquery 객체 컬렉션

    const bcncOrderRequstCn = $("#bcnc_order_requst_cn").val();    // 요청내용

    // 자동발주 관련
    const selectedOrderType = $(".type_tab_on").text();
    const selectedAutoPaymentDate = $(".auto_ordering_select").text();
    const atmcOrderYn = selectedOrderType === "자동발주" ? "Y" : "N";   // 자동발주 사용 여부
    const atmcOrderBeginDe = atmcOrderYn === "N" ? null : selectedAutoPaymentDate;   //자동발주 시작일

    // 결제 관련
    const setleTotamtStr = $("#ordering_payment_result_price").text();
    const setleTotamt = parseInt(setleTotamtStr.replaceAll(",", ""), 10);   // (화면)총 금액 (VO)거래처 결제관리 - 결제총액

    const setlePcPoint = parseInt($("#setle_pc_point").val(), 10); // 사용 포인트

    /* (화면)총 결제 금액 lastPrice = setleTotamt - setlePcPoint
        일반결제 - (VO)거래처 결제 상세 - 결제금액
        후불결제 - (VO)미수금 이력 - 변동액 */
    const lastPriceStr = $(".last_price").text();
    const lastPrice = formattedStrToNumber(lastPriceStr);

    let setleSttus = "미결제";    // (VO)거래처 결제관리 - 결제상태
    const selectedPaymentType = $(".pay_tab_on").text();
    // 결제 잔액이 존재하면서 후불결제 시에만 결제상태 : 미결제
    if (selectedPaymentType === "일반결제" || lastPrice == 0) {
        setleSttus = "결제완료";
    }
    let setleMthd = $(".selected").text().trim();
	if(selectedPaymentType === "후불결제" && lastPrice != 0){
		setleSttus = "미결제";
		setleMthd = "후불결제";
	}
	if(lastPrice == 0){
		setleSttus = "결제완료";
	}
    // 발주 유효성 검사 ---------------------------------------------------------------------------------------
    if (action == "ordering") {
        // 의약품 총 금액이 없으면
        if (setleTotamtStr == "0원") {
            throw new Error("발주 목록이 비어있습니다.")
        }
        // 발주방식 선택하지 않으면
        if (!selectedOrderType) {
            throw new Error("발주방식을 선택해주세요.");
        }
        // 자동발주 시 결제일자 선택하지 않으면
        if (selectedOrderType === "자동발주" && atmcOrderBeginDe === "결제일자") {
            throw new Error("자동발주 신청 시 결제일자를 선택해주세요.");
        }
        // 결제 잔액이 존재할 때
        if (lastPrice) {
            // 결제방식 선택하지 않으면
            if (!selectedPaymentType) {
                throw new Error("결제방식을 선택해주세요.");
            }
            // 일반결제 선택 시 간편결제 종류 선택하지 않으면
            if (selectedPaymentType === "일반결제" && !setleMthd) {
                // throw new Error("일반결제 시 간편결제 종류를 선택해야합니다.");
				console.log("간편결제 종류값 비어있음");
            }
        }
        // throw new Error("유효성 검사 문제 없음"); // 디버깅용
    }
    // 저장 유효성 검사
    // 단건 발주, 후불 결제, 포인트 사용 -------------------------------------------------------------------------------------------------
    if (action == "ordering") {
        const bcncSetleDetailList = [];
        // 포인트 사용 금액이 존재하면
        if (setlePcPoint) {
            bcncSetleDetailList.push({
                bcncSetleMthd: "포인트결제", // 결제방식 : 포인트결제/카드결제/간편결제
                setlePc: setlePcPoint, // 결제금액
            });
        }
        // 나머지 결제 금액이 존재하면
        if (lastPrice && lastPrice != 0) {
            bcncSetleDetailList.push({
                bcncSetleMthd: setleMthd, // 결제방식 : 포인트결제/카드결제/간편결제
                setlePc: lastPrice, // 결제금액
            });
        }
		/*
		if(lastPrice&& setleSttus === "미결제"){
			bcncSetleDetailList.push({
                bcncSetleMthd: setleMthd, // 결제방식 : 포인트결제/카드결제/간편결제
                setlePc: lastPrice, // 결제금액
            });
		}
		*/
        const bcncSetleVO = {
            bcncSetleTotamt: setleTotamt, // 결제총액
            bcncSetleSttus: setleSttus, // 결제상태 : 미결제/결제중/결제완료
            bcncNo: bcncNo, // 거래처번호
            bcncSetleDetailList: bcncSetleDetailList, // 거래처 결제 상세 VO 목록
        };

        const bcncOrderDetailList = [];
        prducts.each(function (index, element) {
            const $element = $(element); // ".ordering_form_list_con" 요소
            const bcncOrderQy = $element.find(".ordering_form_list_qty_num").val();
            const prdlstSlePc = $element.find(".prductInfo_prductSlePc").val();
            const prductNo = $element.find(".prductInfo_prductNo").val();

            bcncOrderDetailList.push({
                bcncOrderQy: bcncOrderQy, // 발주수량
                prdlstSlePc: prdlstSlePc, // 판매가
                prductNo: prductNo, // 제품번호
            });
        });

        const bcncOrderVO = {
            bcncOrderSttus: "요청", // 발주상태 : 입력/승인/ 반려/출하/마감 등
            bcncOrderRequstCn: bcncOrderRequstCn, // 요청내용
            setleTotamt: setleTotamt, // 결제총액
            setleSttus: setleSttus, // 미결제/결제완료
            bcncNo: bcncNo, // 거래처번호

            atmcOrderBeginDe: atmcOrderBeginDe, // 자동발주 - 자동 발주 시작일
            bcncSetleVO: bcncSetleVO, // 거래처 결제관리 VO
            bcncOrderDetailList: bcncOrderDetailList, // 발주 상세 VO 목록
        };
        return bcncOrderVO;
    }
    if (action == "sessionSave") {
        // 요청사항 (textarea 값, 빈 값 가능)
        const bcnc_order_requst_cn = document.querySelector("#bcnc_order_requst_cn")?.value || "";

        // 발주 방식 (단건발주, 자동발주 중 선택된 것)
        let type_tab_on = "";
        const orderTypeElements = document.querySelectorAll(".ordering_payment_type_tab.type_tab, .ordering_payment_type_tab.auto_type_tab");
        orderTypeElements.forEach(el => {
            if (el.classList.contains("type_tab_on")) { // 활성화된 탭 클래스명 확인(실제 클래스명에 맞게 변경)
                type_tab_on = el.textContent.trim();
            }
        });

        // 자동 발주 선택 시 결제일자
        let auto_ordering_select = "";
        if (type_tab_on === "자동발주") {
            auto_ordering_select = document.querySelector(".auto_ordering_select").textContent.trim(); // 결제일자 선택자
        }

        // 사용한 포인트 값 (input 텍스트 값)
        const ordering_payment_input_point = document.getElementById("ordering_payment_input_point")?.value || "";
        const setle_pc_point = document.getElementById("ordering_payment_input_point")?.value || "";

        const bcncOrderDetailList = [];
        document.querySelectorAll(".ordering_form_list_container .ordering_form_list_con").forEach(item => {
            const prductNo = item.querySelector(".prductInfo_prductNo")?.value || "";
            const prductMakr = item.querySelector(".ordering_form_list_brand")?.childNodes[0]?.textContent.trim() || "";
            const mdcinSn = item.querySelector(".ordering_form_list_num")?.textContent.replace(/[\[\]]/g, "").trim() || "";
            const prductNm = item.querySelector(".ordering_form_list_name")?.childNodes[1]?.textContent.trim() || "";
            const qty = item.querySelector(".ordering_form_list_qty_num")?.value || "0";
            const maxQtyText = item.querySelector(".ordering_form_list_order_mxmm_qy")?.textContent.trim() || "";
            const priceText = item.querySelector(".ordering_form_list_price")?.textContent.trim() || "0원";
            const prductSlePc = item.querySelector(".prductInfo_prductSlePc")?.value || "0";

            bcncOrderDetailList.push({
                prductNo,
                prductMakr,
                mdcinSn,
                prductNm,
                qty: Number(qty),
                maxQtyText,
                priceText,
                prductSlePc: Number(prductSlePc)
            });
        });

        const orderingFormData = {
            bcnc_order_requst_cn: bcnc_order_requst_cn, // 요청사항
            type_tab_on: type_tab_on, // 발주 방식
            auto_ordering_select: auto_ordering_select, // 자동 발주 선택 시 결제일자
            ordering_payment_input_point: ordering_payment_input_point, // 사용한 포인트 값 1,234,567 pt
            setle_pc_point: setle_pc_point, // 사용한 포인트 값 1234567
            bcncOrderDetailList: bcncOrderDetailList, // 발주 목록
        };
        return orderingFormData;
    }
    // // 단건 발주, 후불 결제, 포인트 사용 -------------------------------------------------------------------------------------------------

    // const prductVO = {};
    // const businessConnectionVO = {};

    // const bcncOrderCanclDtlsVO = {
    //     bcncNo: bcncNo, // 거래처번호
    //     bcncOrderNo: bcncOrderNo, // 발주번호
    //     bcncCanclResnSj: bcncCanclResnSj, // 사유제목
    //     bcncCanclResn: bcncCanclResn, // 사유
    //     canclDt: canclDt, // 취소일시
    // };

    // const bcncSetleDetailList = [];
    // bcncSetleDetailList.push({
    //     bcncSetleMthd: bcncSetleMthd, // 결제방식 : 포인트결제/카드결제/간편결제
    //     setlePc: setlePc, // 결제금액
    // });

    // const bcncSetleVO = {
    //     bcncSetleTotamt: bcncSetleTotamt, // 결제총액
    //     bcncSetleSttus: bcncSetleSttus, // 결제상태 : 미결제/결제중/결제완료
    //     bcncNo: bcncNo, // 거래처번호
    //     bcncSetleDetailList: bcncSetleDetailList, // 거래처 결제 상세 VO 목록
    // };

    // const bcncOrderDetailList = [];
    // bcncOrderDetailList.push({
    //     bcncOrderQy: bcncOrderQy, // 발주수량
    //     prdlstUntpc: prdlstUntpc, // 주문상품단가
    //     prdlstSlePc: prdlstSlePc, // 판매가
    //     bcncOrderRm: bcncOrderRm, // 비고
    //     prductNo: prductNo, // 제품번호
    //     prductVO: prductVO, // 제품 VO
    // });

    // const bcncOrderVO = {
    //     bcncOrderSttus: bcncOrderSttus, // 발주상태 : 입력/승인/ 반려/출하/마감 등
    //     bcncOrderRequstCn: bcncOrderRequstCn, // 요청내용
    //     setleTotamt: setleTotamt, // 결제총액
    //     setleSttus: setleSttus, // 미결제/결제완료
    //     bcncNo: bcncNo, // 거래처번호
    //     atmcOrderNo: atmcOrderNo, // 자동발주번호
    //     businessConnectionVO: businessConnectionVO, // 거래처 VO
    //     bcncSetleVO: bcncSetleVO, // 거래처 결제관리 VO
    //     bcncOrderCanclDtlsVO: bcncOrderCanclDtlsVO, // 발주취소내역 VO
    //     bcncOrderDetailList: bcncOrderDetailList, // 발주 상세 VO 목록
    // };
    if (action == "save") {

    }
}
// header 기본 설정 fetch
async function safeFetchReturnJson(url, options = {}) {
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

// 검색어를 포함하는 제품명을 가진 의약품 정보를 조회해서 검색 목록 렌더링 함수를 호출하는 함수
async function getAndRenderPrductList(prductNm) {
    if (prductNm.length < 2) {
        renderOrderingDrugInfoContainer("약품명은 2자 이상 입력하여 검색해주세요!");
        return;
    }
    try {
        const response = await fetch("/pharmacist/ordering/api/prducts?prductNm=" + prductNm, {
            method: "GET",
        });
        if (!response.ok) {
            throw new Error("네트워크에 문제가 있습니다.");
        }
        /* result: Map {
            dataList: [
                prductVO:{
                    prductMakr, // 제조사
                    prductNm, // 제품명
                    prductNo, // 제품번호
                    prduct_sle_pc, // 판매가
                    mdcinSn, // 품목일련번호(MDCIN.prductNo = PRDUCT.prductNo)
                    mdcinOrderMxmmQy, // 발주 가능 최대 수량
                    totalQy // 총 재고 수량
                }
            ],
            HttpStatus: 200,
            message: "성공 시 메시지 없음",
        }*/
        const result = await response.json();
        console.log("HttpStatus : ", result.HttpStatus);
        if (result.HttpStatus == "OK") {
            console.log("result : ", result);
            const prducts = result.dataList;
            console.log("getPrductList()\nprducts : ", prducts);
            return prducts;
            // renderOrderingDrugInfoContainer(prducts);
        } else {
            const noContent = "입고 목록에 검색어를 포함하는 이름의 약품이 존재하지 않습니다. 다시 시도해주세요.";
            return noContent;
            // renderOrderingDrugInfoContainer("입고 목록에 검색어를 포함하는 이름의 약품이 존재하지 않습니다. 다시 시도해주세요.");
        }
    } catch (error) {
        console.log(error);
        const serverError = "의약품 목록 조회 중 이상이 생겼습니다. 다시 시도해주세요.";
        return serverError;
        // renderOrderingDrugInfoContainer("의약품 목록 조회 중 이상이 생겼습니다. 다시 시도해주세요.");
    }
}

// 발주 신청 버튼 클릭 시 화면의 데이터를 가져와 발주 신청하는 함수
async function orderingWrite() {
    try {
        const jsonData = htmlToJson("ordering");
        console.log('const jsonData = htmlToJson("ordering")\njsonData : ', jsonData);
        try {
            const jsonResponse = await safeFetchReturnJson("/pharmacist/ordering/api/ordering", {
                method: "POST",
                headers: {
                    "Content-Type": "application/json;charset=utf-8",
                },
                body: JSON.stringify(jsonData),
            });
            /*  jsonResponse : Map {
                    status : "success",
                    message : "발주 신청이 완료되었습니다!",
                    bcncOrderNo : bcncOrderNo
                }
            */
            /*  jsonResponse : Map {
                    status : "failed",
                    statusCode : "400",
                    validationErrors : "",
                    message : error.getMessage,
                    error : HttpStatus.CODE.getReasonPhrase()
                }
            */
            if (jsonResponse.status == "success") {
                return "success";
            } else {
                let errMsg = "";
                if (jsonResponse.statusCode == 400) {
                    errMsg = "요청 데이터 오류";
                } else if (jsonResponse.statusCode == 404) {
                    errMsg = "업데이트할 거래처 정보가 존재하지 않습니다.";
                } else if (jsonResponse.statusCode == 422) {
                    errMsg = "데이터 저장에 실패했습니다.";
                } else {
                    errMsg = "응답 정보 : ", jsonResponse;
                }
                const err = new Error(errMsg);
                err.statusCode = jsonResponse.statusCode;
                throw err;
            }

        } catch (error) {
            console.error("Fetch 요청 실패", error.statusCode ? `, HttpStatus : ${error.statusCode}` : "", ", Error :", error);
            return false;
        }
    } catch (e) {
        console.error(e.message);
        console.log(e.stack);
        alert(e.message);
        throw e;
    }
}
