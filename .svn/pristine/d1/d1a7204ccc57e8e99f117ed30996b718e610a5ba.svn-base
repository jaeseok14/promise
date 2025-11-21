<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

				 <!-- head태그 -->
				<%@include file="/WEB-INF/views/pharmModule/head.jsp" %>

<body>

    <span class="wrap">
                                                 <!-- header -->
                <%@include file="/WEB-INF/views/pharmModule/header.jsp" %>

        <span class="bottom_wrap">
            <span class="ordering_wrap">
                <span class="ordering_pay_info_wrap">
                    <span class="ordering_pay_info">
                        <span class="ordering_pay_info_name">총 발주건수</span>
                        <span class="ordering_pay_info_price" id="totalOrder"></span>
                    </span>
                    <span class="ordering_pay_info">
                        <span class="ordering_pay_info_name">배송중</span>
                        <span class="ordering_pay_info_price" id="totalNlving"></span>
                    </span>
                    <span class="ordering_pay_info">
                        <span class="ordering_pay_info_name">미수금 금액</span>
                        <span class="ordering_pay_info_price non_deposit" id="missPrice"></span>
                    </span>
                    <span class="ordering_pay_info">
                        <span class="ordering_pay_info_name">총 결제금액</span>
                        <span class="ordering_pay_info_price" id="totalPrice"></span>
                    </span>
                </span>
                <span class="ordering_list_wrap">
                    <span class="ordering_list_top">
                        <span class="ordering_list_title">발주 리스트</span>
                        <a href="${pageContext.request.contextPath}/pharmacist/ordering/write" class="ordering_list_add_btn">발주신청</a>
                    </span>
                    <span class="ordering_filter_wrap">
                        <span class="ordering_filter_inner">
                            <span class="ordering_filter_state_wrap">
                                <span class="ordering_filter_state ordering_filter_state_on">
                                    <span class="ordering_filter_state_name">전체</span>
                                    <span class="ordering_filter_state_num"><span id="total"></span></span>
                                </span>
                                <span class="ordering_filter_state">
                                    <span class="ordering_filter_state_name">요청</span>
                                    <span class="ordering_filter_state_num"><span id="order"></span></span>
                                </span>
                                <span class="ordering_filter_state">
                                    <span class="ordering_filter_state_name">승인</span>
                                    <span class="ordering_filter_state_num"><span id="check"></span></span>
                                </span>
                                <span class="ordering_filter_state">
                                    <span class="ordering_filter_state_name">반려</span>
                                    <span class="ordering_filter_state_num"><span id="back"></span></span>
                                </span>
                                <span class="ordering_filter_state">
                                    <span class="ordering_filter_state_name">취소</span>
                                    <span class="ordering_filter_state_num"><span id="cancle"></span></span>
                                </span>
                            </span>
                        </span>
                        <span class="ordering_filter_inner">
                            <span class="ordering_filter_tab_wrap">
                                <span class="ordering_filter_tab ordering_filter_tab_on" id="time">오늘</span>
                                <span class="ordering_filter_tab" id="time">1개월</span>
                                <span class="ordering_filter_tab" id="time">3개월</span>
                                <span class="ordering_filter_tab" id="time">6개월</span>
                                <span class="ordering_filter_tab ordering_filter_tab_write">직접입력</span>
                            </span>
                            <span class="ordering_filter_date_wrap">
                                <span class="ordering_filter_date_input"><input type="text" id="datepicker1" placeholder="검색 시작일"></span>
                                <span class="ordering_filter_date_input"><input type="text" id="datepicker2" placeholder="검색 종료일"></span>
                            </span>
                        </span>
                    </span>
                    <span class="ordering_list_table_pc">
                        <table cellspacing="0" cellpadding="0">
                            <colgroup>
                                <col style="width: 150px;">
                                <col>
                                <col style="width: 70px;">
                                <col style="width: 100px;">
                                <col style="width: 100px;">
                                <col style="width: 100px;">
                                <col style="width: 100px;">
                                <col style="width: 100px;">
                                <col style="width: 100px;">
                                <col style="width: 80px;">
                                <col style="width: 80px;">
                                <col style="width: 60px;">
                            </colgroup>
                            <thead>
                                <tr>
                                    <td>발주번호</td>
                                    <td class="td_content">발주정보</td>
                                    <td>총 수량</td>
                                    <td>총 금액</td>
                                    <td>결제방식</td>
                                    <td>포인트사용</td>
                                    <td>결제금액</td>
                                    <td>미수금</td>
                                    <td>발주일자</td>
                                    <td>상태</td>
                                    <td>배송</td>
                                    <td>보기</td>
                                </tr>
                            </thead>
                            <tbody>
                                
                            </tbody>
                        </table>
                    </span>                    
                </span>  
                <span class="list_paging_wrap">
                    <span class="list_paging_inner">
                       
                    </span>
                </span>              
            </span>
        </span>
    </span>

    


</body>

<script>
    let now = new Date();
    let toDay = now.toLocaleDateString("ko-Kr", {
        year : "numeric",
        month : "long",
        day : "numeric"
    })
    console.log(toDay);

    /* ************************************************************************************* */
    // 처음 페이지 로드시 보내는 요청
    let currentPage = 1;
    let newData = {
        currentPage : currentPage,
        searchTimeStart : toDay,
        searchTimeEnd : toDay
    }

    let newParam = new URLSearchParams(newData);

    fetch("/pharmacist/ordering/orderingList?"+newParam.toString(),{
        method : "GET"
    }).then((res) => {
        return res.json();
    }).then((result) => {
        let html = ``;
        if(result.list != null && result.list.length > 0){
            for(let i=0; i<result.list.length; i++){

                /* *************************************** */
                // 총 결제 금액과 결제 방식의 각각의 금액을 구하기
                let bcncSetleMthdFirst = "";
                let bcncSetleMthdSecond = "";
                let setlePcFirst = "";
                let setlePcSecond = "";
                let miss = "";
                let totalPrice = 0;
                if(result.list[i].bcncSetleMthdFirst != "후불결제" && result.list[i].bcncSetleMthdFirst != "포인트결제"){
                    bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;
                    setlePcFirst = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "원";

                    totalPrice += totalPrice + result.list[i].setlePcFirst;
                    
                    if(result.list[i].bcncSetleMthdSecond == "후불결제"){
                        miss = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                        totalPrice += result.list[i].setlePcSecond;
                    }else if(result.list[i].bcncSetleMthdSecond == "포인트결제"){
                        setlePcSecond = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "pt";
                        totalPrice += result.list[i].setlePcSecond;
                    }
                }else if(result.list[i].bcncSetleMthdFirst != "후불결제"){
                    setlePcSecond = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "pt";
                    totalPrice += totalPrice + result.list[i].setlePcFirst;
                    bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;

                    if(result.list[i].bcncSetleMthdSecond == "후불결제"){
                        bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                        miss = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                        totalPrice += result.list[i].setlePcSecond;
                    }else if(result.list[i].bcncSetleMthdSecond == "카카오페이" || result.list[i].bcncSetleMthdSecond == "토스"){
                        bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                        setlePcFirst = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                        totalPrice += totalPrice + result.list[i].setlePcSecond;
                    }
                }else{
                    bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;
                    miss = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "원";
                    totalPrice += totalPrice + result.list[i].setlePcFirst;

                    if(result.list[i].bcncSetleMthdSecond == "포인트결제"){
                        setlePcSecond = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "pt";
                        totalPrice += result.list[i].setlePcSecond;
                    }else if(result.list[i].bcncSetleMthdSecond == "카카오페이" || result.list[i].bcncSetleMthdSecond == "토스"){
                        bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                        setlePcFirst = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                        totalPrice += totalPrice + result.list[i].setlePcSecond;
                    }
                }
                totalPrice = (totalPrice.toLocaleString("ko-KR")) + "원";
                /* *********************************************************** */
                
                /* ********************************************************* */
                // 발주상태에 따른 클래스명 넣기
                let orderState = "";
                if(result.list[i].bcncOrderSttus == "요청"){
                    orderState = "ordering_state1";
                }else if(result.list[i].bcncOrderSttus == "승인"){
                    orderState = "ordering_state2";      
                }else if(result.list[i].bcncOrderSttus == "반려"){
                    orderState = "ordering_state3";
                }else if(result.list[i].bcncOrderSttus == "취소"){
                    orderState = "ordering_state4";
                }
                /* *********************************************************** */

                // 배송상태에 따른 클래스명 넣기
                let dlvState = "";
                if(result.list[i].dlvySttus == "배송전"){
                    dlvState = "delivery_state1";
                }else if(result.list[i].dlvySttus == "배송중"){
                    dlvState = "delivery_state2";      
                }else if(result.list[i].dlvySttus == "배송완료"){
                    dlvState = "delivery_state3";      
                }

                html += `
                   <tr>
                        <td>`+ result.list[i].bcncOrderNo +`</td>
                        <td class="td_content">`+ result.list[i].prductNm +`</td>
                        <td>`+ result.list[i].totalQty +`</td>
                        <td>`+ totalPrice +`</td>
                        <td>`+ bcncSetleMthdFirst +`</td>
                        <td>`+ setlePcSecond +`</td>
                        <td>`+ setlePcFirst +`</td>
                        <td class="td_notpay">`+ miss +`</td>
                        <td>`+ result.list[i].bcncOrderDt +`</td>
                        <td><span class="ordering_state `+ orderState +`">`+ result.list[i].bcncOrderSttus +`</span></td>
                        <td><span class="delivery_state `+ dlvState +`">`+ result.list[i].dlvySttus +`</span></td>
                        <td><span class="ordering_view"><a href="/pharmacist/ordering/detail?bcncOrderNo=`+ result.list[i].bcncOrderNo +`"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/search.svg" alt="상세보기"></a></span></td>
                    </tr> 
                `;
            }
            document.querySelector(".ordering_list_table_pc").querySelector("tbody").innerHTML = html;
            document.querySelector(".list_paging_inner").innerHTML = result.paInfoVO.pagingPharmHTML;
            document.querySelector("#total").textContent = result.total;
            document.querySelector("#order").textContent = result.order;
            document.querySelector("#check").textContent = result.check;
            document.querySelector("#back").textContent = result.back;
            document.querySelector("#cancle").textContent = result.cancle;

        }else{
            html += `<tr>
                        <td colspan=12>조회된 결과가 없습니다.</td>
                    </tr>
                `;
            document.querySelector(".ordering_list_table_pc").querySelector("tbody").innerHTML = html;
            console.log(result.paInfoVO.pagingPharmHTML)
            document.querySelector(".list_paging_inner").innerHTML = result.paInfoVO.pagingPharmHTML;
            document.querySelector("#total").textContent = result.total;
            document.querySelector("#order").textContent = result.order;
            document.querySelector("#check").textContent = result.check;
            document.querySelector("#back").textContent = result.back;
            document.querySelector("#cancle").textContent = result.cancle;
        }
    }); 



   $(".ordering_filter_state").click(function(){
        $(".ordering_filter_state").removeClass("ordering_filter_state_on");
        $(this).addClass("ordering_filter_state_on");
    });

    $(".ordering_filter_tab").click(function(){
        // 모든 탭의 선택 효과 해제
        $(".ordering_filter_tab").removeClass("ordering_filter_tab_on");
        // 현재 클릭된 탭만 선택
        $(this).addClass("ordering_filter_tab_on");

        // 조건 분기
        if($(this).hasClass("ordering_filter_tab_write")) {
            $(".ordering_filter_date_wrap").show();   // 직접입력 클릭 → 보이기
        } else {
            $(".ordering_filter_date_wrap").hide();   // 다른거 클릭 → 숨기기
        }
    });

    $(function () {
        // 공통 기본 옵션
        var options = {
            dateFormat: "yy년 m월 d일",  // 원하는 형식
            changeMonth: false,
            changeYear: false,
            onSelect: function(dateText) {
                this.dispatchEvent(new Event("change", { bubbles: true }));
            }
        };

        // 시작일
        $("#datepicker1").datepicker($.extend({}, options, {
            onClose: function (selectedDate) {
            if (selectedDate) {
                // 1번 선택 시 → 2번 최소 날짜 제한
                $("#datepicker2").datepicker("option", "minDate", selectedDate);
            }
            }
        }));

        // 종료일
        $("#datepicker2").datepicker($.extend({}, options, {
            onClose: function (selectedDate) {
            if (selectedDate) {
                // 2번 선택 시 → 1번 최대 날짜 제한
                $("#datepicker1").datepicker("option", "maxDate", selectedDate);
            }
            }
        }));
    });

    /* **************************************************************************************** */
    // 시간 배너 클릭시 실행 이벤트
    document.querySelectorAll("#time").forEach((el) => {
        el.addEventListener("click", function(){
            console.log("시간 클릭");
            let time = el.textContent;
            let searchTimeStart = "";
            let searchTimeEnd = "";
            switch (time) {
                case "오늘":
                    searchTimeStart = toDay;
                    searchTimeEnd = toDay;
                    break;
                case "1개월":
                    let oneMonth = new Date(now);
                    oneMonth.setMonth(oneMonth.getMonth()-1);
                    searchTimeStart = oneMonth.getFullYear()+"년 "+(oneMonth.getMonth()+1)+"월 "+oneMonth.getDate()+"일";
                    searchTimeEnd = toDay;
                    break;
                case "3개월":
                    let threeMonth = new Date(now);
                    threeMonth.setMonth(threeMonth.getMonth()-3);
                    searchTimeStart = threeMonth.getFullYear()+"년 "+(threeMonth.getMonth()+1)+"월 "+threeMonth.getDate()+"일";
                    searchTimeEnd = toDay;
                    break;
                case "6개월":
                    let sixMonth = new Date(now);
                    sixMonth.setMonth(sixMonth.getMonth()-6);
                    searchTimeStart = sixMonth.getFullYear()+"년 "+(sixMonth.getMonth()+1)+"월 "+sixMonth.getDate()+"일";
                    searchTimeEnd = toDay;
                    break;
            
                default:
                    break;
            }

            let bcncOrderSttus = "";
            document.querySelectorAll(".ordering_filter_state").forEach((el) => {
                if(el.className.includes("ordering_filter_state_on")){
                    bcncOrderSttus = el.querySelector(".ordering_filter_state_name").textContent;
                    console.log(bcncOrderSttus);
                }
            });

            let currentPage = 1;
            let data = {
                currentPage : currentPage,
                bcncOrderSttus : bcncOrderSttus,
                searchTimeStart : searchTimeStart,
                searchTimeEnd : searchTimeEnd
            }
            console.log("data : " + data.searchTimeStart + ", " + data.searchTimeEnd + ", " + bcncOrderSttus);

            let param = new URLSearchParams(data);

            fetch("/pharmacist/ordering/orderingList?"+param.toString(),{
                method : "GET"
            }).then((res) => {
                return res.json();
            }).then((result) => {
            let html = ``;
                if(result.list != null && result.list.length > 0){
                    for(let i=0; i<result.list.length; i++){
                        /* ******************************************************************* */
                        // 총 결제 금액과 결제 방식의 각각의 금액을 구하기
                        let bcncSetleMthdFirst = "";
                        let bcncSetleMthdSecond = "";
                        let setlePcFirst = "";
                        let setlePcSecond = "";
                        let miss = "";
                        let totalPrice = 0;
                        if(result.list[i].bcncSetleMthdFirst != "후불결제" && result.list[i].bcncSetleMthdFirst != "포인트결제"){
                            bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;
                            setlePcFirst = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "원";

                            totalPrice += totalPrice + result.list[i].setlePcFirst;
                            
                            if(result.list[i].bcncSetleMthdSecond == "후불결제"){
                                miss = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                                totalPrice += result.list[i].setlePcSecond;
                            }else if(result.list[i].bcncSetleMthdSecond == "포인트결제"){
                                setlePcSecond = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "pt";
                                totalPrice += result.list[i].setlePcSecond;
                            }
                        }else if(result.list[i].bcncSetleMthdFirst != "후불결제"){
                            setlePcSecond = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "pt";
                            totalPrice += totalPrice + result.list[i].setlePcFirst;
                            bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;

                            if(result.list[i].bcncSetleMthdSecond == "후불결제"){
                                bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                                miss = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                                totalPrice += result.list[i].setlePcSecond;
                            }else if(result.list[i].bcncSetleMthdSecond == "카카오페이" || result.list[i].bcncSetleMthdSecond == "토스"){
                                bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                                setlePcFirst = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                                totalPrice += totalPrice + result.list[i].setlePcSecond;
                            }
                        }else{
                            bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;
                            miss = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "원";
                            totalPrice += totalPrice + result.list[i].setlePcFirst;

                            if(result.list[i].bcncSetleMthdSecond == "포인트결제"){
                                setlePcSecond = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "pt";
                                totalPrice += result.list[i].setlePcSecond;
                            }else if(result.list[i].bcncSetleMthdSecond == "카카오페이" || result.list[i].bcncSetleMthdSecond == "토스"){
                                bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                                setlePcFirst = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                                totalPrice += totalPrice + result.list[i].setlePcSecond;
                            }
                        }
                        totalPrice = (totalPrice.toLocaleString("ko-KR")) + "원";
                        /* *********************************************************** */
                
                        /* ********************************************************* */
                        // 발주상태에 따른 클래스명 넣기
                        let orderState = "";
                        if(result.list[i].bcncOrderSttus == "요청"){
                            orderState = "ordering_state1";
                        }else if(result.list[i].bcncOrderSttus == "승인"){
                            orderState = "ordering_state2";      
                        }else if(result.list[i].bcncOrderSttus == "반려"){
                            orderState = "ordering_state3";
                        }else if(result.list[i].bcncOrderSttus == "취소"){
                            orderState = "ordering_state4";
                        }
                        /* *********************************************************** */

                        // 배송상태에 따른 클래스명 넣기
                        let dlvState = "";
                        if(result.list[i].dlvySttus == "배송전"){
                            dlvState = "delivery_state1";
                        }else if(result.list[i].dlvySttus == "배송중"){
                            dlvState = "delivery_state2";      
                        }else if(result.list[i].dlvySttus == "배송완료"){
                            dlvState = "delivery_state3";      
                        }

                        html += `
                        <tr>
                                <td>`+ result.list[i].bcncOrderNo +`</td>
                                <td class="td_content">`+ result.list[i].prductNm +`</td>
                                <td>`+ result.list[i].totalQty +`</td>
                                <td>`+ totalPrice +`</td>
                                <td>`+ bcncSetleMthdFirst +`</td>
                                <td>`+ setlePcSecond +`</td>
                                <td>`+ setlePcFirst +`</td>
                                <td class="td_notpay">`+ miss +`</td>
                                <td>`+ result.list[i].bcncOrderDt +`</td>
                                <td><span class="ordering_state `+ orderState +`">`+ result.list[i].bcncOrderSttus +`</span></td>
                                <td><span class="delivery_state `+ dlvState +`">`+ result.list[i].dlvySttus +`</span></td>
                                <td><span class="ordering_view"><a href="/pharmacist/ordering/detail?bcncOrderNo=`+ result.list[i].bcncOrderNo +`"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/search.svg" alt="상세보기"></a></span></td>
                            </tr> 
                        `;
                    }
                    document.querySelector(".ordering_list_table_pc").querySelector("tbody").innerHTML = html;
                    document.querySelector(".list_paging_inner").innerHTML = result.paInfoVO.pagingPharmHTML;
                    document.querySelector("#total").textContent = result.total;
                    document.querySelector("#order").textContent = result.order;
                    document.querySelector("#check").textContent = result.check;
                    document.querySelector("#back").textContent = result.back;
                    document.querySelector("#cancle").textContent = result.cancle;
                }else{
                    html += `<tr>
                                <td colspan=12>조회된 결과가 없습니다.</td>
                            </tr>
                        `;
                    document.querySelector(".ordering_list_table_pc").querySelector("tbody").innerHTML = html;
                    document.querySelector(".list_paging_inner").innerHTML = result.paInfoVO.pagingPharmHTML;
                    document.querySelector("#total").textContent = result.total;
                    document.querySelector("#order").textContent = result.order;
                    document.querySelector("#check").textContent = result.check;
                    document.querySelector("#back").textContent = result.back;
                    document.querySelector("#cancle").textContent = result.cancle;
                }
            }); 
        });
    });
/* ********************************************************************************************** */
    // 시간 지정해서 리스트 조회
    document.querySelectorAll("#datepicker1 , #datepicker2").forEach((el) => {
        el.addEventListener("change", function(){
            let searchTimeStart = document.querySelector("#datepicker1").value;
            let searchTimeEnd = document.querySelector("#datepicker2").value;
            console.log("if문 들어가기전 값 : " + searchTimeStart + ", " + searchTimeEnd);
            if(searchTimeStart != null && searchTimeStart != "" && searchTimeEnd != null && searchTimeEnd != ""){
                let bcncOrderSttus = "";
                document.querySelectorAll(".ordering_filter_state").forEach((el) => {
                    if(el.className.includes("ordering_filter_state_on")){
                        bcncOrderSttus = el.querySelector(".ordering_filter_state_name").textContent;
                        console.log(bcncOrderSttus);
                    }
                });

                let currentPage = 1;
                let data = {
                    currentPage : currentPage,
                    bcncOrderSttus : bcncOrderSttus,
                    searchTimeStart : searchTimeStart,
                    searchTimeEnd : searchTimeEnd
                }
                console.log("if문 들어온 후 값 : " +data.searchTimeStart + ", " + data.searchTimeEnd + ", " + data.bcncOrderSttus);
    
                let param = new URLSearchParams(data);

                fetch("/pharmacist/ordering/orderingList?"+param.toString(),{
                    method : "GET"
                }).then((res) => {
                    return res.json();
                }).then((result) => {
                let html = ``;
                    if(result.list != null && result.list.length > 0){
                        for(let i=0; i<result.list.length; i++){
                            /* ******************************************************************* */
                            // 총 결제 금액과 결제 방식의 각각의 금액을 구하기
                            let bcncSetleMthdFirst = "";
                            let bcncSetleMthdSecond = "";
                            let setlePcFirst = "";
                            let setlePcSecond = "";
                            let miss = "";
                            let totalPrice = 0;
                            if(result.list[i].bcncSetleMthdFirst != "후불결제" && result.list[i].bcncSetleMthdFirst != "포인트결제"){
                                bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;
                                setlePcFirst = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "원";

                                totalPrice += totalPrice + result.list[i].setlePcFirst;
                                
                                if(result.list[i].bcncSetleMthdSecond == "후불결제"){
                                    miss = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                                    totalPrice += result.list[i].setlePcSecond;
                                }else if(result.list[i].bcncSetleMthdSecond == "포인트결제"){
                                    setlePcSecond = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "pt";
                                    totalPrice += result.list[i].setlePcSecond;
                                }
                            }else if(result.list[i].bcncSetleMthdFirst != "후불결제"){
                                setlePcSecond = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "pt";
                                totalPrice += totalPrice + result.list[i].setlePcFirst;
                                bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;

                                if(result.list[i].bcncSetleMthdSecond == "후불결제"){
                                    bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                                    miss = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                                    totalPrice += result.list[i].setlePcSecond;
                                }else if(result.list[i].bcncSetleMthdSecond == "카카오페이" || result.list[i].bcncSetleMthdSecond == "토스"){
                                    bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                                    setlePcFirst = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                                    totalPrice += totalPrice + result.list[i].setlePcSecond;
                                }
                            }else{
                                bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;
                                miss = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "원";
                                totalPrice += totalPrice + result.list[i].setlePcFirst;

                                if(result.list[i].bcncSetleMthdSecond == "포인트결제"){
                                    setlePcSecond = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "pt";
                                    totalPrice += result.list[i].setlePcSecond;
                                }else if(result.list[i].bcncSetleMthdSecond == "카카오페이" || result.list[i].bcncSetleMthdSecond == "토스"){
                                    bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                                    setlePcFirst = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                                    totalPrice += totalPrice + result.list[i].setlePcSecond;
                                }
                            }
                            totalPrice = (totalPrice.toLocaleString("ko-KR")) + "원";
                            /* *********************************************************** */
                    
                            /* ********************************************************* */
                            // 발주상태에 따른 클래스명 넣기
                            let orderState = "";
                            if(result.list[i].bcncOrderSttus == "요청"){
                                orderState = "ordering_state1";
                            }else if(result.list[i].bcncOrderSttus == "승인"){
                                orderState = "ordering_state2";      
                            }else if(result.list[i].bcncOrderSttus == "반려"){
                                orderState = "ordering_state3";
                            }else if(result.list[i].bcncOrderSttus == "취소"){
                                orderState = "ordering_state4";
                            }
                            /* *********************************************************** */

                            // 배송상태에 따른 클래스명 넣기
                            let dlvState = "";
                            if(result.list[i].dlvySttus == "배송전"){
                                dlvState = "delivery_state1";
                            }else if(result.list[i].dlvySttus == "배송중"){
                                dlvState = "delivery_state2";      
                            }else if(result.list[i].dlvySttus == "배송완료"){
                                dlvState = "delivery_state3";      
                            }

                            html += `
                            <tr>
                                    <td>`+ result.list[i].bcncOrderNo +`</td>
                                    <td class="td_content">`+ result.list[i].prductNm +`</td>
                                    <td>`+ result.list[i].totalQty +`</td>
                                    <td>`+ totalPrice +`</td>
                                    <td>`+ bcncSetleMthdFirst +`</td>
                                    <td>`+ setlePcSecond +`</td>
                                    <td>`+ setlePcFirst +`</td>
                                    <td class="td_notpay">`+ miss +`</td>
                                    <td>`+ result.list[i].bcncOrderDt +`</td>
                                    <td><span class="ordering_state `+ orderState +`">`+ result.list[i].bcncOrderSttus +`</span></td>
                                    <td><span class="delivery_state `+ dlvState +`">`+ result.list[i].dlvySttus +`</span></td>
                                    <td><span class="ordering_view"><a href="/pharmacist/ordering/detail?bcncOrderNo=`+ result.list[i].bcncOrderNo +`"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/search.svg" alt="상세보기"></a></span></td>
                                </tr> 
                            `;
                        }
                        document.querySelector(".ordering_list_table_pc").querySelector("tbody").innerHTML = html;
                        document.querySelector(".list_paging_inner").innerHTML = result.paInfoVO.pagingPharmHTML;
                        document.querySelector("#total").textContent = result.total;
                        document.querySelector("#order").textContent = result.order;
                        document.querySelector("#check").textContent = result.check;
                        document.querySelector("#back").textContent = result.back;
                        document.querySelector("#cancle").textContent = result.cancle;
                    }else{
                        html += `<tr>
                                    <td colspan=12>조회된 결과가 없습니다.</td>
                                </tr>
                            `;
                        document.querySelector(".ordering_list_table_pc").querySelector("tbody").innerHTML = html;
                        document.querySelector(".list_paging_inner").innerHTML = result.paInfoVO.pagingPharmHTML;
                        document.querySelector("#total").textContent = result.total;
                        document.querySelector("#order").textContent = result.order;
                        document.querySelector("#check").textContent = result.check;
                        document.querySelector("#back").textContent = result.back;
                        document.querySelector("#cancle").textContent = result.cancle;
                    }
                });
            }
        });
    });
/* ********************************************************************************************************** */

// 매인 탭 클릭시 이벤트
document.querySelectorAll(".ordering_filter_state").forEach((el) => {
    el.addEventListener("click", function(){
        let bcncOrderSttus = el.querySelector(".ordering_filter_state_name").textContent;
        console.log("bcncOrderSttus : " + bcncOrderSttus); 

        let time = "";
        document.querySelectorAll(".ordering_filter_tab").forEach((el) => {
            if(el.className.includes("ordering_filter_tab_on")){
                time = el.textContent;
                console.log("time : " + time);
            }
        });

        let searchTimeStart = "";
        let searchTimeEnd = "";
        switch (time) {
            case "오늘":
                searchTimeStart = toDay;
                searchTimeEnd = toDay;
                break;
            case "1개월":
                let oneMonth = new Date(now);
                oneMonth.setMonth(oneMonth.getMonth()-1);
                searchTimeStart = oneMonth.getFullYear()+"년 "+(oneMonth.getMonth()+1)+"월 "+oneMonth.getDate()+"일";
                searchTimeEnd = toDay;
                break;
            case "3개월":
                let threeMonth = new Date(now);
                threeMonth.setMonth(threeMonth.getMonth()-3);
                searchTimeStart = threeMonth.getFullYear()+"년 "+(threeMonth.getMonth()+1)+"월 "+threeMonth.getDate()+"일";
                searchTimeEnd = toDay;
                break;
            case "6개월":
                let sixMonth = new Date(now);
                sixMonth.setMonth(sixMonth.getMonth()-6);
                searchTimeStart = sixMonth.getFullYear()+"년 "+(sixMonth.getMonth()+1)+"월 "+sixMonth.getDate()+"일";
                searchTimeEnd = toDay;
                break;
        
            default: 
                searchTimeStart = document.querySelector("#datepicker1").value;
                searchTimeEnd = document.querySelector("#datepicker2").value;
                break;
        }

        let currentPage = 1;
        let data = {
            currentPage : currentPage,
            bcncOrderSttus : bcncOrderSttus,
            searchTimeStart : searchTimeStart,
            searchTimeEnd : searchTimeEnd
        }
        console.log("data : "+ bcncOrderSttus + ", " + data.searchTimeStart + ", " + data.searchTimeEnd);

        let param = new URLSearchParams(data);

        fetch("/pharmacist/ordering/orderingList?"+param.toString(),{
            method : "GET"
        }).then((res) => {
            return res.json();
        }).then((result) => {
        let html = ``;
            if(result.list != null && result.list.length > 0){
                for(let i=0; i<result.list.length; i++){
                    /* ******************************************************************* */
                    // 총 결제 금액과 결제 방식의 각각의 금액을 구하기
                    let bcncSetleMthdFirst = "";
                    let bcncSetleMthdSecond = "";
                    let setlePcFirst = "";
                    let setlePcSecond = "";
                    let miss = "";
                    let totalPrice = 0;
                    if(result.list[i].bcncSetleMthdFirst != "후불결제" && result.list[i].bcncSetleMthdFirst != "포인트결제"){
                        bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;
                        setlePcFirst = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "원";

                        totalPrice += totalPrice + result.list[i].setlePcFirst;
                        
                        if(result.list[i].bcncSetleMthdSecond == "후불결제"){
                            miss = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                            totalPrice += result.list[i].setlePcSecond;
                        }else if(result.list[i].bcncSetleMthdSecond == "포인트결제"){
                            setlePcSecond = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "pt";
                            totalPrice += result.list[i].setlePcSecond;
                        }
                    }else if(result.list[i].bcncSetleMthdFirst != "후불결제"){
                        setlePcSecond = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "pt";
                        totalPrice += totalPrice + result.list[i].setlePcFirst;
                        bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;

                        if(result.list[i].bcncSetleMthdSecond == "후불결제"){
                            bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                            miss = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                            totalPrice += result.list[i].setlePcSecond;
                        }else if(result.list[i].bcncSetleMthdSecond == "카카오페이" || result.list[i].bcncSetleMthdSecond == "토스"){
                            bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                            setlePcFirst = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                            totalPrice += totalPrice + result.list[i].setlePcSecond;
                        }
                    }else{
                        bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;
                        miss = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "원";
                        totalPrice += totalPrice + result.list[i].setlePcFirst;

                        if(result.list[i].bcncSetleMthdSecond == "포인트결제"){
                            setlePcSecond = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "pt";
                            totalPrice += result.list[i].setlePcSecond;
                        }else if(result.list[i].bcncSetleMthdSecond == "카카오페이" || result.list[i].bcncSetleMthdSecond == "토스"){
                            bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                            setlePcFirst = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                            totalPrice += totalPrice + result.list[i].setlePcSecond;
                        }
                    }
                    totalPrice = (totalPrice.toLocaleString("ko-KR")) + "원";
                    /* *********************************************************** */
            
                    /* ********************************************************* */
                    // 발주상태에 따른 클래스명 넣기
                    let orderState = "";
                    if(result.list[i].bcncOrderSttus == "요청"){
                        orderState = "ordering_state1";
                    }else if(result.list[i].bcncOrderSttus == "승인"){
                        orderState = "ordering_state2";      
                    }else if(result.list[i].bcncOrderSttus == "반려"){
                        orderState = "ordering_state3";
                    }else if(result.list[i].bcncOrderSttus == "취소"){
                        orderState = "ordering_state4";
                    }
                    /* *********************************************************** */

                    // 배송상태에 따른 클래스명 넣기
                    let dlvState = "";
                    if(result.list[i].dlvySttus == "배송전"){
                        dlvState = "delivery_state1";
                    }else if(result.list[i].dlvySttus == "배송중"){
                        dlvState = "delivery_state2";      
                    }else if(result.list[i].dlvySttus == "배송완료"){
                        dlvState = "delivery_state3";      
                    }

                    html += `
                    <tr>
                            <td>`+ result.list[i].bcncOrderNo +`</td>
                            <td class="td_content">`+ result.list[i].prductNm +`</td>
                            <td>`+ result.list[i].totalQty +`</td>
                            <td>`+ totalPrice +`</td>
                            <td>`+ bcncSetleMthdFirst +`</td>
                            <td>`+ setlePcSecond +`</td>
                            <td>`+ setlePcFirst +`</td>
                            <td class="td_notpay">`+ miss +`</td>
                            <td>`+ result.list[i].bcncOrderDt +`</td>
                            <td><span class="ordering_state `+ orderState +`">`+ result.list[i].bcncOrderSttus +`</span></td>
                            <td><span class="delivery_state `+ dlvState +`">`+ result.list[i].dlvySttus +`</span></td>
                            <td><span class="ordering_view"><a href="/pharmacist/ordering/detail?bcncOrderNo=`+ result.list[i].bcncOrderNo +`"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/search.svg" alt="상세보기"></a></span></td>
                        </tr> 
                    `;
                }
                document.querySelector(".ordering_list_table_pc").querySelector("tbody").innerHTML = html;
                document.querySelector(".list_paging_inner").innerHTML = result.paInfoVO.pagingPharmHTML;
                
            }else{
                html += `<tr>
                            <td colspan=12>조회된 결과가 없습니다.</td>
                        </tr>
                    `;
                document.querySelector(".ordering_list_table_pc").querySelector("tbody").innerHTML = html;
                document.querySelector(".list_paging_inner").innerHTML = result.paInfoVO.pagingPharmHTML;
            }
            
        });
    });
});
/* ****************************************************************************************** */
// 페이징 기능 요청
document.querySelector(".list_paging_inner").addEventListener("click", function(e){
    let pageNo = e.target.closest(".list_paging");
    if(!pageNo){return;}

    let currentPage = pageNo.dataset.page;
    console.log('currentPage :', currentPage);

    let time = "";
    document.querySelectorAll(".ordering_filter_tab").forEach((el) => {
        if(el.className.includes("ordering_filter_tab_on")){
            time = el.textContent;
            console.log("time : " + time);
        }
    });

    let searchTimeStart = "";
    let searchTimeEnd = "";
    switch (time) {
        case "오늘":
            searchTimeStart = toDay;
            searchTimeEnd = toDay;
            break;
        case "1개월":
            let oneMonth = new Date(now);
            oneMonth.setMonth(oneMonth.getMonth()-1);
            searchTimeStart = oneMonth.getFullYear()+"년 "+(oneMonth.getMonth()+1)+"월 "+oneMonth.getDate()+"일";
            searchTimeEnd = toDay;
            break;
        case "3개월":
            let threeMonth = new Date(now);
            threeMonth.setMonth(threeMonth.getMonth()-3);
            searchTimeStart = threeMonth.getFullYear()+"년 "+(threeMonth.getMonth()+1)+"월 "+threeMonth.getDate()+"일";
            searchTimeEnd = toDay;
            break;
        case "6개월":
            let sixMonth = new Date(now);
            sixMonth.setMonth(sixMonth.getMonth()-6);
            searchTimeStart = sixMonth.getFullYear()+"년 "+(sixMonth.getMonth()+1)+"월 "+sixMonth.getDate()+"일";
            searchTimeEnd = toDay;
            break;
    
        default: 
            searchTimeStart = document.querySelector("#datepicker1").value;
            searchTimeEnd = document.querySelector("#datepicker2").value;
            break;
    }

    let bcncOrderSttus = "";
    document.querySelectorAll(".ordering_filter_state").forEach((el) => {
        if(el.className.includes("ordering_filter_state_on")){
            bcncOrderSttus = el.querySelector(".ordering_filter_state_name").textContent;
            console.log(bcncOrderSttus);
        }
    });

    // 보낼 데이터 만들기
    let data = {
        currentPage : currentPage,
        bcncOrderSttus : bcncOrderSttus,
        searchTimeStart : searchTimeStart,
        searchTimeEnd : searchTimeEnd
    }
    console.log("data : " + currentPage + ", "+ bcncOrderSttus + ", " + data.searchTimeStart + ", " + data.searchTimeEnd);

    let param = new URLSearchParams(data);

    fetch("/pharmacist/ordering/orderingList?"+param.toString(),{
        method : "GET"
    }).then((res) => {
        return res.json();
    }).then((result) => {
    let html = ``;
        if(result.list != null && result.list.length > 0){
            for(let i=0; i<result.list.length; i++){
                /* ******************************************************************* */
                // 총 결제 금액과 결제 방식의 각각의 금액을 구하기
                let bcncSetleMthdFirst = "";
                let bcncSetleMthdSecond = "";
                let setlePcFirst = "";
                let setlePcSecond = "";
                let miss = "";
                let totalPrice = 0;
                if(result.list[i].bcncSetleMthdFirst != "후불결제" && result.list[i].bcncSetleMthdFirst != "포인트결제"){
                    bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;
                    setlePcFirst = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "원";

                    totalPrice += totalPrice + result.list[i].setlePcFirst;
                    
                    if(result.list[i].bcncSetleMthdSecond == "후불결제"){
                        miss = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                        totalPrice += result.list[i].setlePcSecond;
                    }else if(result.list[i].bcncSetleMthdSecond == "포인트결제"){
                        setlePcSecond = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "pt";
                        totalPrice += result.list[i].setlePcSecond;
                    }
                }else if(result.list[i].bcncSetleMthdFirst != "후불결제"){
                    setlePcSecond = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "pt";
                    totalPrice += totalPrice + result.list[i].setlePcFirst;
                    bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;

                    if(result.list[i].bcncSetleMthdSecond == "후불결제"){
                        bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                        miss = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                        totalPrice += result.list[i].setlePcSecond;
                    }else if(result.list[i].bcncSetleMthdSecond == "카카오페이" || result.list[i].bcncSetleMthdSecond == "토스"){
                        bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                        setlePcFirst = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                        totalPrice += totalPrice + result.list[i].setlePcSecond;
                    }
                }else{
                    bcncSetleMthdFirst = result.list[i].bcncSetleMthdFirst;
                    miss = (result.list[i].setlePcFirst).toLocaleString("ko-KR") + "원";
                    totalPrice += totalPrice + result.list[i].setlePcFirst;

                    if(result.list[i].bcncSetleMthdSecond == "포인트결제"){
                        setlePcSecond = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "pt";
                        totalPrice += result.list[i].setlePcSecond;
                    }else if(result.list[i].bcncSetleMthdSecond == "카카오페이" || result.list[i].bcncSetleMthdSecond == "토스"){
                        bcncSetleMthdFirst = result.list[i].bcncSetleMthdSecond;
                        setlePcFirst = (result.list[i].setlePcSecond).toLocaleString("ko-KR") + "원";
                        totalPrice += totalPrice + result.list[i].setlePcSecond;
                    }
                }
                totalPrice = (totalPrice.toLocaleString("ko-KR")) + "원";
                /* *********************************************************** */
        
                /* ********************************************************* */
                // 발주상태에 따른 클래스명 넣기
                let orderState = "";
                if(result.list[i].bcncOrderSttus == "요청"){
                    orderState = "ordering_state1";
                }else if(result.list[i].bcncOrderSttus == "승인"){
                    orderState = "ordering_state2";      
                }else if(result.list[i].bcncOrderSttus == "반려"){
                    orderState = "ordering_state3";
                }else if(result.list[i].bcncOrderSttus == "취소"){
                    orderState = "ordering_state4";
                }
                /* *********************************************************** */

                // 배송상태에 따른 클래스명 넣기
                let dlvState = "";
                if(result.list[i].dlvySttus == "배송전"){
                    dlvState = "delivery_state1";
                }else if(result.list[i].dlvySttus == "배송중"){
                    dlvState = "delivery_state2";      
                }else if(result.list[i].dlvySttus == "배송완료"){
                    dlvState = "delivery_state3";      
                }

                html += `
                <tr>
                        <td>`+ result.list[i].bcncOrderNo +`</td>
                        <td class="td_content">`+ result.list[i].prductNm +`</td>
                        <td>`+ result.list[i].totalQty +`</td>
                        <td>`+ totalPrice +`</td>
                        <td>`+ bcncSetleMthdFirst +`</td>
                        <td>`+ setlePcSecond +`</td>
                        <td>`+ setlePcFirst +`</td>
                        <td class="td_notpay">`+ miss +`</td>
                        <td>`+ result.list[i].bcncOrderDt +`</td>
                        <td><span class="ordering_state `+ orderState +`">`+ result.list[i].bcncOrderSttus +`</span></td>
                        <td><span class="delivery_state `+ dlvState +`">`+ result.list[i].dlvySttus +`</span></td>
                        <td><span class="ordering_view"><a href="/pharmacist/ordering/detail?bcncOrderNo=`+ result.list[i].bcncOrderNo +`"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/search.svg" alt="상세보기"></a></span></td>
                    </tr> 
                `;
            }
            document.querySelector(".ordering_list_table_pc").querySelector("tbody").innerHTML = html;
            document.querySelector(".list_paging_inner").innerHTML = result.paInfoVO.pagingPharmHTML;
            
        }else{
            html += `<tr>
                        <td colspan=12>조회된 결과가 없습니다.</td>
                    </tr>
                `;
            document.querySelector(".ordering_list_table_pc").querySelector("tbody").innerHTML = html;
            document.querySelector(".list_paging_inner").innerHTML = result.paInfoVO.pagingPharmHTML;
        }
        
    });
}); 

/* ****************************************************************************** */
// 페이지 상단 정보 가져오기
fetch("/pharmacist/ordering/orderTotal", {
    method : "GET"
}).then((res) => {
    return res.json();
}).then((result) => {
    if(result.totalOrder != null && result.totalOrder != ""){
        document.querySelector("#totalOrder").textContent = result.totalOrder + "건";
    }else{
        document.querySelector("#totalOrder").textContent = "0건";
    }

    if(result.totalNlving != null && result.totalNlving != ""){
        document.querySelector("#totalNlving").textContent = result.totalNlving + "건";
    }else{
        document.querySelector("#totalNlving").textContent = "0건";
    }

    if(result.missPrice != null && result.missPrice != ""){
        document.querySelector("#missPrice").textContent = (result.missPrice).toLocaleString("ko-KR") + "원";
    }else{
        document.querySelector("#missPrice").textContent = "0원";
    }

    if(result.totalPrice != null && result.totalPrice != ""){
        document.querySelector("#totalPrice").textContent = (result.totalPrice).toLocaleString("ko-KR") + "원";
    }else{
        document.querySelector("#totalPrice").textContent = "0원";
    }

});



</script>


</html>