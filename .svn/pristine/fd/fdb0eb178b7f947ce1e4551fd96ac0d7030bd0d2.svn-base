<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

	 <!-- head태그 -->
	<%@include file="/WEB-INF/views/adminModule/head.jsp" %>

<body>

    <span class="wrap">
        		<!-- menu(header) -->
        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>




        <!-- section -->
        <span class="section_wrap">
            <span class="section_title_wrap">
                <span class="section_title">주문관리</span>
                <span class="section_btn_wrap">
<!--                     <button type="button" class="export_btn" style="margin-right: 0;"> -->
<%--                         <span class="export_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/download.svg" alt="Excel 다운로드"></span> --%>
<!--                         <span class="export_name">Excel 다운로드</span> -->
<!--                     </button> -->
                </span>
            </span>

            <!-- filter -->    
            <span class="section_filter_wrap">
                <span class="section_filter_top">
                    <span class="main_tab_wrap">
                        <span class="main_tab main_tab_on main_tab_all">
                            <span class="tab_name">전체</span>
                            <span class="tab_num"><span id="allCount"></span></span>
                        </span>
                        <span class="main_tab main_tab1">
                            <span class="tab_name">주문</span>
                            <span class="tab_num"><span id="orderCheck"></span></span>
                        </span>
                        <span class="main_tab main_tab2">
                            <span class="tab_name">취소</span>
                            <span class="tab_num"><span id="orderCancle"></span></span>
                        </span>
                        <span class="main_tab main_tab3">
                            <span class="tab_name">환불</span>
                            <span class="tab_num"><span id="orderBack"></span></span>
                        </span>
                        <span class="main_tab main_tab4">
                            <span class="tab_name">배송중</span>
                            <span class="tab_num"><span id="orderGoing"></span></span>
                        </span>
                        <span class="main_tab main_tab5">
                            <span class="tab_name">배송완료</span>
                            <span class="tab_num"><span id="orderComplete"></span></span>
                        </span>
                    </span>
                    <span class="section_search_wrap">
                        <span class="search_select_wrap">
                            <span class="search_select">주문번호</span>
                            <span class="search_option_wrap">
                                <span class="search_option">주문번호</span>
                                <span class="search_option">주문자명</span>
                            </span>
                        </span>
                        <span class="search_input"><input type="text" placeholder="검색어를 입력해주세요"></span>
                        <button type="button" class="search_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색"></button>
                    </span>
                </span>
            </span> 

            
            <span class="section_table_wrap">
                <!-- content -->
                <table class="section_table" cellspacing="0" cellpadding="0">
                    <thead>
                        <tr>
                            <td class="td_check td_check_all"><input type="checkbox"></td>
                            <td class="td_id">주문번호</td> 
                            <td class="td_orderer">주문자명</td>
                            <td class="td_name">주문제품</td>  
                            <td class="td_num">주문수량</td>  
                            <td class="td_type">결제방식</td>  
                            <td class="td_price">주문금액</td>
                            <td class="td_profit">영업이익(판매가-단가)</td>
                            <td class="td_date">주문일자</td>
                            <td class="td_state">상태</td>
                            <td class="td_view">상세보기</td>
                        </tr>
                    </thead>
                    <tbody>
                        
                    </tbody>
                </table>
            </span>

            <!-- pagingnation -->
            <span class="section_page_wrap">
                <span class="section_page_inner">
    
                </span>
            </span>
        </span>
    </span>

</body>
<script>
    const paging = $(".section_page_inner");

    const listBody = $(".section_table").find("tbody");

    const allCount = $("#allCount");
    const orderCheck = $("#orderCheck");
    const orderCancle = $("#orderCancle");
    const orderBack = $("#orderBack");
    const orderGoing = $("#orderGoing");
    const orderComplete = $("#orderComplete");


    let mainTab = $(".main_tab");
    mainTab.on("click", function(){
        $(".main_tab").removeClass("main_tab_on");
        $(this).addClass("main_tab_on");
        let tabName = "";
            if($(this).hasClass("main_tab_all")){
                tabName = $(".main_tab_all .tab_name").text();
                console.log(tabName);
            }
            if($(this).hasClass("main_tab1")){
                tabName = $(".main_tab1 .tab_name").text();
                console.log(tabName);
                
            }
            if($(this).hasClass("main_tab2")){
                tabName = $(".main_tab2 .tab_name").text();
                console.log(tabName);
            }
            if($(this).hasClass("main_tab3")){
                tabName = $(".main_tab3 .tab_name").text();
                console.log(tabName);
            }
            if($(this).hasClass("main_tab4")){
                tabName = $(".main_tab4 .tab_name").text();
                console.log(tabName);
            }
            if($(this).hasClass("main_tab5")){
                tabName = $(".main_tab5 .tab_name").text();
                console.log(tabName);
            }

        let searchTy = $(".search_select").text();
        let searchWo = $(".search_input").find("input").val();

        const datas = {
            userOrderSttus : tabName,
            searchType : searchTy,
            searchWord : searchWo
        }    

        $.ajax({
            url : "/admin/orderListData",
            method : "get",
            data : datas,
            contentType: "application/json; charset=UTF-8",
            success : function(result){
                paging.html('');
                listBody.html('');

                if(!result.dataList || result.dataList.length == 0){
                listBody.append('<tr><td colspan="12" class="no-data">검색 결과가 없습니다.</td></tr>');
                return;
            }

                if(result.dataList != null && result.dataList.length > 0){
                    
                var html = "";
                for(let i=0; i < result.dataList.length; i++){
                let userOrderSttus = "";
                let orderType = "";
                switch (result.dataList[i].userOrderSttus) {
                    case "주문완료":
                        orderType = "order_state1";
                        userOrderSttus = "주문완료";
                        break;
                    case "주문취소":
                        orderType = "order_state2";
                        userOrderSttus = "주문취소";
                        break;
                    case "환불":
                        orderType = "order_state3";
                        if(result.dataList[i].rtngudSttus == "요청"){
                            userOrderSttus = "반품요청";
                        }else if(result.dataList[i].rtngudSttus == "거절"){
                            userOrderSttus = "반품거절";
                        }else if(result.dataList[i].rtngudSttus == "승인"){
                            userOrderSttus = "반품승인";
                        }
                        break;
                    case "배송중":
                        orderType = "order_state4";
                        userOrderSttus = "배송중";
                        break;
                    case "배송완료":
                        orderType = "order_state5";
                        userOrderSttus = "배송완료";
                        break;
                } 

                html += 
                    `<tr>
                            <td class="td_check"><input type="checkbox"></td>`;

                html +=   `
                            <td class="td_id">` + result.dataList[i].userOrderNo + `</td>
                            <td class="td_orderer">`+result.dataList[i].userNm+`</td>
                            <td class="td_name">`+result.dataList[i].prductNm+`</td>
                            <td class="td_num">`+result.dataList[i].userOrderQy+`</td>
                            <td class="td_type">`+result.dataList[i].userSetleMthd+`</td>
                            <td class="td_price">`+result.dataList[i].orderAmount+`</td>
                            <td class="td_profit">`+result.dataList[i].profit+`</td> 
                            <td class="td_date">`+ result.dataList[i].userOrderDt + `</td>`+
                            `<td class="td_state"><span class="`+ orderType +`">` + userOrderSttus + `</span></td>
                            <td class="td_view"><a href="/admin/orderDetail?userOrderNo=`+ result.dataList[i].userOrderNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                    </tr>
                    `;
                }
                listBody.append(html);
                paging.append(result.pagingHTML);
            }
            },
            error : function(){

            }
        });
        
    });

    // 옵션 목록 열기/닫기
    $(".search_select").click(function() {
        $(".search_option_wrap").slideToggle();
    });

    // 옵션 클릭 시 텍스트 반영 + 목록 닫기
    $(".search_option").click(function() {
        var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
        $(".search_select").text(selectedText); // 선택된 텍스트로 변경
        $(".search_option_wrap").slideUp(); // 옵션 목록 닫기
    });

    // 전체 체크박스 클릭 시 하위 체크박스 모두 체크/해제
    $(document).on("change", ".td_check_all input[type='checkbox']", function() {
        var isChecked = $(this).is(":checked");
        $(".td_check input[type='checkbox']").prop("checked", isChecked);
    });

    // 개별 체크박스 상태 변경 시 전체 체크박스 상태 반영
    $(document).on("change", ".td_check input[type='checkbox']", function() {
        var total = $(".td_check input[type='checkbox']").length;
        var checked = $(".td_check input[type='checkbox']:checked").length;
        $(".td_check_all input[type='checkbox']").prop("checked", total === checked);
    });
    function orderDetail() {
        location.href = "/admin/orderDetail";
    }

    let userOrderSttusNm = "${userOrderSttus}";
    let url = null;
    console.log("userOrderSttusNm : " + userOrderSttusNm);

    

    if(userOrderSttusNm != null && userOrderSttusNm != ""){
        url = "/admin/orderListData?userOrderSttus=" + userOrderSttusNm;
        $(".main_tab").removeClass("main_tab_on");
        document.querySelector(".main_tab1").className += " main_tab_on";
    }else{
        url = "/admin/orderListData";
    }
    /////////////////////////////////////////////////
    // 처음 리스트 페이지 들어왔을때 데이터 리스트를 가져오는 요청
    $.ajax({
        url : url,
        method : "get",
        contentType : "application/json;charset=utf-8",
        success : function(result){
            allCount.html('');
            orderCheck.html('');
            orderCancle.html('');
            orderBack.html('');
            orderGoing.html('');
            orderComplete.html('');

            if(result.dataList != null && result.dataList.length > 0){
                var html = "";
                for(let i=0; i < result.dataList.length; i++){
                    let userOrderSttus = "";
                    let orderType = "";
                    switch (result.dataList[i].userOrderSttus) {
                        case "주문완료":
                            orderType = "order_state1";
                            userOrderSttus = "주문완료";
                            break;
                        case "주문취소":
                            orderType = "order_state2";
                            userOrderSttus = "주문취소";
                            break;
                        case "환불":
                            orderType = "order_state3";
                            if(result.dataList[i].rtngudSttus == "요청"){
                                userOrderSttus = "반품요청";
                            }else if(result.dataList[i].rtngudSttus == "거절"){
                                userOrderSttus = "반품거절";
                            }else if(result.dataList[i].rtngudSttus == "승인"){
                                userOrderSttus = "반품승인";
                            }
                            break;
                        case "배송중":
                            orderType = "order_state4";
                            userOrderSttus = "배송중";
                            break;
                        case "배송완료":
                            orderType = "order_state5";
                            userOrderSttus = "배송완료";
                            break;
                    }

            

                html += 
                    `<tr>
                            <td class="td_check"><input type="checkbox"></td>`;

                html +=   `
                            <td class="td_id">` + result.dataList[i].userOrderNo + `</td>
                            <td class="td_orderer">`+result.dataList[i].userNm+`</td>
                            <td class="td_name">`+result.dataList[i].prductNm+`</td>
                            <td class="td_num">`+result.dataList[i].userOrderQy+`</td>
                            <td class="td_type">`+result.dataList[i].userSetleMthd+`</td>
                            <td class="td_price">`+result.dataList[i].orderAmount+`</td>
                            <td class="td_profit">`+result.dataList[i].profit+`</td>
                            <td class="td_date">`+ result.dataList[i].userOrderDt + `</td>`+
                            `<td class="td_state"><span class="`+ orderType +`">` + userOrderSttus + `</span></td>
                            <td class="td_view"><a href="/admin/orderDetail?userOrderNo=`+ result.dataList[i].userOrderNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                    </tr>
                    `;
                }
                listBody.append(html);
                paging.append(result.pagingHTML);
                allCount.append(result.totalRecord);
                orderCheck.append(result.orderCheck);
                orderCancle.append(result.orderCancle);
                orderBack.append(result.orderBack);
                orderGoing.append(result.orderGoing);
                orderComplete.append(result.orderComplete);
            }
        }

    });

    let searchButton = $(".search_btn");

    // 검색 이벤트 요청
    searchButton.on("click", function(event){
        event.preventDefault();

        let searchTy = $(".search_select").text();
        let searchWo = $(".search_input").find("input").val();
		
        console.log(searchTy);
        console.log(searchWo);
        
        const datas = {
            searchType : searchTy,
            searchWord : searchWo
        }

        $.ajax({
        url : "/admin/orderListData",
        method : "get",
        data : datas,
        dataType : "json",
        success : function(result){
            paging.html('');
            listBody.html('');
            allCount.html('');
            orderCheck.html('');
            orderCancle.html('');
            orderBack.html('');
            orderGoing.html('');
            orderComplete.html('');
            

            if(!result.dataList || result.dataList.length == 0){
                listBody.append('<tr><td colspan="12" class="no-data">검색 결과가 없습니다.</td></tr>');
                allCount.append(result.totalRecord);
                orderCheck.append(result.orderCheck);
                orderCancle.append(result.orderCancle);
                orderBack.append(result.orderBack);
                orderGoing.append(result.orderGoing);
                orderComplete.append(result.orderComplete);
                return;
            }

            if(result.dataList != null && result.dataList.length > 0){
                    
                var html = "";
                for(let i=0; i < result.dataList.length; i++){
                
                    let userOrderSttus = "";
                    let orderType = "";
                    switch (result.dataList[i].userOrderSttus) {
                        case "주문완료":
                            orderType = "order_state1";
                            userOrderSttus = "주문완료";
                            break;
                        case "주문취소":
                            orderType = "order_state2";
                            userOrderSttus = "주문취소";
                            break;
                        case "환불":
                            orderType = "order_state3";
                            if(result.dataList[i].rtngudSttus == "요청"){
                                userOrderSttus = "반품요청";
                            }else if(result.dataList[i].rtngudSttus == "거절"){
                                userOrderSttus = "반품거절";
                            }else if(result.dataList[i].rtngudSttus == "승인"){
                                userOrderSttus = "반품승인";
                            }
                            break;
                        case "배송중":
                            orderType = "order_state4";
                            userOrderSttus = "배송중";
                            break;
                        case "배송완료":
                            orderType = "order_state5";
                            userOrderSttus = "배송완료";
                            break;
                    }

                html += 
                    `<tr>
                            <td class="td_check"><input type="checkbox"></td>`;

                html +=   `
                            <td class="td_id">` + result.dataList[i].userOrderNo + `</td>
                            <td class="td_orderer">`+result.dataList[i].userNm+`</td>
                            <td class="td_name">`+result.dataList[i].prductNm+`</td>
                            <td class="td_num">`+result.dataList[i].userOrderQy+`</td>
                            <td class="td_type">`+result.dataList[i].userSetleMthd+`</td>
                            <td class="td_price">`+result.dataList[i].orderAmount+`</td>
                            <td class="td_profit">`+result.dataList[i].profit+`</td>
                            <td class="td_date">`+ result.dataList[i].userOrderDt + `</td>`+
                            `<td class="td_state"><span class="`+ orderType +`">` + userOrderSttus + `</span></td>
                            <td class="td_view"><button type="button" onclick="orderDetail()"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></button></td>
                    </tr>
                    `;
                }
                listBody.append(html);
                paging.append(result.pagingHTML);
                allCount.append(result.totalRecord);
                orderCheck.append(result.orderCheck);
                orderCancle.append(result.orderCancle);
                orderBack.append(result.orderBack);
                orderGoing.append(result.orderGoing);
                orderComplete.append(result.orderComplete);
            }
         }

        });
    });

    ////////////////////////////////////////////////////////////////
    // 페이징 요청
    paging.on("click", "span", function(event){
        event.preventDefault();
        let pageNo = $(this).data("page");
        let searchTy = $(".search_select").text();
        let searchWo = $(".search_input").find("input").val();
        console.log(pageNo);
        console.log(searchTy);
        console.log(searchWo);

        let tabName = "";
            if($(this).hasClass("main_tab_all")){
                tabName = $(".main_tab_all .tab_name").text();
                console.log(tabName);
            }
            if($(this).hasClass("main_tab1")){
                tabName = $(".main_tab1 .tab_name").text();
                console.log(tabName);
                
            }
            if($(this).hasClass("main_tab2")){
                tabName = $(".main_tab2 .tab_name").text();
                console.log(tabName);
            }
            if($(this).hasClass("main_tab3")){
                tabName = $(".main_tab3 .tab_name").text();
                console.log(tabName);
            }
            if($(this).hasClass("main_tab4")){
                tabName = $(".main_tab4 .tab_name").text();
                console.log(tabName);
            }
            if($(this).hasClass("main_tab5")){
                tabName = $(".main_tab5 .tab_name").text();
                console.log(tabName);
            }

        const datas = {
            currentPage : pageNo,
            searchType : searchTy,
            searchWord : searchWo,
            userOrderSttus : tabName
        }

        $.ajax({
            url : "/admin/orderListData",
            method : "get",
            data : datas,
            dataType : "json",
            success : function(result){
                listBody.html('');
                paging.html('');

                if(result.dataList != null && result.dataList.length > 0){
                    
                var html = "";
                for(let i=0; i < result.dataList.length; i++){
                
                    let userOrderSttus = "";
                    let orderType = "";
                    switch (result.dataList[i].userOrderSttus) {
                        case "주문완료":
                            orderType = "order_state1";
                            userOrderSttus = "주문완료";
                            break;
                        case "주문취소":
                            orderType = "order_state2";
                            userOrderSttus = "주문취소";
                            break;
                        case "환불":
                            orderType = "order_state3";
                            if(result.dataList[i].rtngudSttus == "요청"){
                                userOrderSttus = "반품요청";
                            }else if(result.dataList[i].rtngudSttus == "거절"){
                                userOrderSttus = "반품거절";
                            }else if(result.dataList[i].rtngudSttus == "승인"){
                                userOrderSttus = "반품승인";
                            }
                            break;
                        case "배송중":
                            orderType = "order_state4";
                            userOrderSttus = "배송중";
                            break;
                        case "배송완료":
                            orderType = "order_state5";
                            userOrderSttus = "배송완료";
                            break;
                    }

                    html += 
                        `<tr>
                                <td class="td_check"><input type="checkbox"></td>`;

                    html +=   `
                                <td class="td_id">` + result.dataList[i].userOrderNo + `</td>
                                <td class="td_orderer">`+result.dataList[i].userNm+`</td>
                                <td class="td_name">`+result.dataList[i].prductNm+`</td>
                                <td class="td_num">`+result.dataList[i].userOrderQy+`</td>
                                <td class="td_type">`+result.dataList[i].userSetleMthd+`</td>
                                <td class="td_price">`+result.dataList[i].orderAmount+`</td>
                                <td class="td_profit">`+result.dataList[i].profit+`</td>
                                <td class="td_date">`+ result.dataList[i].userOrderDt + `</td>`+
                                `<td class="td_state"><span class="`+ orderType +`">` + userOrderSttus + `</span></td>
                                <td class="td_view"><a href="/admin/orderDetail?userOrderNo=`+ result.dataList[i].userOrderNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                        </tr>
                        `;
                    }
                listBody.append(html);
                paging.append(result.pagingHTML);
                }
            }
        });
    });
</script>

</html>