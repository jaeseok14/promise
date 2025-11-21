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
                <span class="section_title">의약품 관리</span>
                <span class="section_btn_wrap">
                    <button type="button" class="export_btn">
                        <span class="export_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/download.svg" alt="Excel 다운로드"></span>
                        <span class="export_name">Excel 다운로드</span>
                    </button>
                    <button type="button" class="add_btn">약품 추가</button>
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
                            <span class="tab_name">일반의약품</span>
                            <span class="tab_num"><span id="mdNomal"></span></span>
                        </span>
                        <span class="main_tab main_tab2">
                            <span class="tab_name">전문의약품</span>
                            <span class="tab_num"><span id="mdMajor"></span></span>
                        </span>
                    </span>
                    <span class="section_search_wrap">
                        <span class="search_select_wrap">
                            <span class="search_select">약품명</span>
                            <span class="search_option_wrap">
                                <span class="search_option">약품명</span>
                                <span class="search_option">제조사</span>
                            </span>
                        </span>
                        <span class="search_input"><input type="text" placeholder="검색어를 입력해주세요"></span>
                        <button type="button" class="search_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색"></button>
                    </span>
                </span>
                <span class="section_filter_bottom">
                    <span class="sub_tab_wrap sub_tab_wrap1">
                       
                    </span>
                   
                </span>
            </span>
            <span class="section_table_wrap">

                <!-- content -->
                <table class="section_table" cellspacing="0" cellpadding="0">
                    <thead>
                        <tr>
                            <td class="td_check td_check_all"><input type="checkbox"></td>
                            <td class="td_id">약품번호</td>   <!-- 품목기준코드 -->
                            <td class="td_brand">제조사</td>  <!-- 업체명 -->
                            <td class="td_division">분류</td>
                            <td class="td_type">타입</td> 
                            <td class="td_name">약품명</td>   <!-- 제품명 -->
                            <td class="td_price">판매가</td>
                            <td class="td_wholePrice">도매가(최소주문:100)</td>
                            <td class="td_stock">재고</td>
                            <td class="td_saleCheck">판매여부</td>
                            <td class="td_date">등록일</td>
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
    const mdNomal = $("#mdNomal");
    const mdMajor = $("#mdMajor");
    const subTabWrap = $(".sub_tab_wrap");

    // 메인 탭 클릭 이벤트
    let mainTab = $(".main_tab");
     mainTab.on("click", function(){
        $(".sub_tab_wrap").hide();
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
                $(".sub_tab_wrap").show();
                
            }
            if($(this).hasClass("main_tab2")){
                tabName = $(".main_tab2 .tab_name").text();
                console.log(tabName);
                $(".sub_tab_wrap").show();
            }
        let searchTy = $(".search_select").text();
        let searchWo = $(".search_input").find("input").val();
        const datas = {
            mdcinTy : tabName,
            searchType : searchTy,
            searchWord : searchWo
        }    

        $.ajax({
            url : "/admin/drugListData",
            method : "get",
            data : datas,
            contentType: "application/json; charset=UTF-8",
            success : function(result){
                allCount.html('');
                mdNomal.html('');
                mdMajor.html('');
                listBody.html('');
                paging.html('');
                subTabWrap.html('');

                if(!result.dataList || result.dataList.length == 0){
                    listBody.append('<tr><td colspan="12" class="no-data">검색 결과가 없습니다.</td></tr>');
                    allCount.append(result.totalCount);
                    mdNomal.append(result.mdNomalCount);
                    mdMajor.append(result.mdMajorCount);
                    return;
                }

                if(result.dataList != null && result.dataList.length > 0){
                     var html = "";
                     var html2 = "";
                    for(let i=0; i < result.dataList.length; i++){
                
                    	let sclasNm = "";
                        if(result.dataList[i].sclasNm == null || result.dataList[i].sclasNm == ""){
                        	sclasNm = "";
                        }else{
                        	sclasNm = result.dataList[i].sclasNm;
                        }

                    var prductSttusFlag = "";
                    if(result.dataList[i].prductSttus == "Y"){
                        prductSttusFlag = " checked";
                    }


                    let raw = result.dataList[i].prductRegistDt;
                    let date = new Date(raw);

                    let formatted = date.toISOString().split("T")[0].replaceAll("/", "-");

                    html += 
                        `<tr>
                            <td class="td_check"><input type="checkbox"></td>`;

                    html +=`<td class="td_id">` + result.dataList[i].mdcinSn + `</td>
                            <td class="td_brand">`+result.dataList[i].prductMakr+`</td>
                            <td class="td_division">`+result.dataList[i].mdcinTy+`</td>
                            <td class="td_type">`+sclasNm+`</td>
                            <td class="td_name">`+result.dataList[i].prductNm+`</td>
                            <td class="td_price">`+result.dataList[i].prductSlePc+`</td>
                            <td class="td_wholePrice">`+result.dataList[i].prductUntpc+`</td>
                            <td class="td_stock">`+ result.dataList[i].totalQy +`</td>
                            <td class="td_saleCheck">` + `<input type="checkbox"` + prductSttusFlag + ` disabled></td>
                            <td class="td_date">`+formatted+`</td>
                            <td class="td_view"><a href="/admin/drugDetail?mdcinSn=`+ result.dataList[i].mdcinSn + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                            </tr>`;
                    }
                    html2 += `<span class="sub_tab sub_tab_on">전체</span>`;
                    for(let i=0; i<result.clasList.length; i++){
                        html2 += `<span class="sub_tab" name=`+ result.clasNoList[i] +`>` + result.clasList[i] + `</span>`;
                    }


                    listBody.append(html);
                    subTabWrap.append(html2);
                    paging.append(result.pagingHTML);
                    allCount.append(result.totalCount);
                    mdNomal.append(result.mdNomalCount);
                    mdMajor.append(result.mdMajorCount);

                    // 서브 탭 클릭 이벤트 중위 분류
                    $(".sub_tab").click(function() {
                        $(".sub_tab").removeClass("sub_tab_on");
                        $(this).addClass("sub_tab_on");

                        let sclasNo = $(this).attr("name");
                        console.log(sclasNo);

                    let searchTy = $(".search_select").text();
                    let searchWo = $(".search_input").find("input").val();

                    const datas = {
                    	mdcinTy : tabName,
                        sclasNo : sclasNo,
                        searchType : searchTy,
                        searchWord : searchWo
                    }

                        $.ajax({
                            url : "/admin/drugListData",
                            method : "get",
                            data : datas,
                            contentType: "application/json; charset=UTF-8",
                            success : function(result){
                                listBody.html('');
                                paging.html('');

                                if(!result.dataList || result.dataList.length == 0){
                                    listBody.append('<tr><td colspan="12" class="no-data"> 조회 목록이 없습니다.</td></tr>');
                                    return;
                                }
                                
                                if(result.dataList != null && result.dataList.length > 0){
                                	
                                	var html3 = "";
                                	
                                	for(let i=0; i < result.dataList.length; i++){
                                        
                                		let sclasNm = "";
                                        if(result.dataList[i].sclasNm == null || result.dataList[i].sclasNm == ""){
                                        	sclasNm = "";
                                        }else{
                                        	sclasNm = result.dataList[i].sclasNm;
                                        }	
                                		
                                    var prductSttusFlag = "";
                                    if(result.dataList[i].prductSttus == "Y"){
                                        prductSttusFlag = " checked";
                                    }


                                    let raw = result.dataList[i].prductRegistDt;
                                    let date = new Date(raw);

                                    let formatted = date.toISOString().split("T")[0].replaceAll("/", "-");

                                    html3 += 
                                        `<tr>
                                            <td class="td_check"><input type="checkbox"></td>`;

                                    html3 +=`<td class="td_id">` + result.dataList[i].mdcinSn + `</td>
                                            <td class="td_brand">`+result.dataList[i].prductMakr+`</td>
                                            <td class="td_division">`+result.dataList[i].mdcinTy+`</td>
                                            <td class="td_type">`+sclasNm+`</td>
                                            <td class="td_name">`+result.dataList[i].prductNm+`</td>
                                            <td class="td_price">`+result.dataList[i].prductSlePc+`</td>
                                            <td class="td_wholePrice">`+result.dataList[i].prductUntpc+`</td>
                                            <td class="td_stock">` + result.dataList[i].totalQy + `</td>
                                            <td class="td_saleCheck">` + `<input type="checkbox" ` + prductSttusFlag + ` disabled></td>
                                            <td class="td_date">`+formatted+`</td>
                                            <td class="td_view"><a href="/admin/drugDetail?mdcinSn=`+ result.dataList[i].mdcinSn + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                                            </tr>`;
                                    }
                                	listBody.append(html3);
                                	paging.append(result.pagingHTML);
                                }
                            },
                            error : function(){

                            }
                        });

                    });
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


//////////////////////////////////////////////////////////////////////////////////////

    // 처음 페이지 들어오면 요청을 보낸다.
    $.ajax({
        url : "/admin/drugListData",
        method : "get",
        contentType : "application/json;charset=utf-8",
        success : function(result){
            allCount.html('');
            mdNomal.html('');
            mdMajor.html('');
            if(result.dataList != null && result.dataList.length > 0){
                var html = "";
                for(let i=0; i < result.dataList.length; i++){
                
                let sclasNm = "";
                if(result.dataList[i].sclasNm == null || result.dataList[i].sclasNm == ""){
                	sclasNm = "";
                }else{
                	sclasNm = result.dataList[i].sclasNm;
                }

                var prductSttusFlag = "";
                if(result.dataList[i].prductSttus == "Y"){
                    prductSttusFlag = " checked";
                }


                let raw = result.dataList[i].prductRegistDt;
                let date = new Date(raw);

                let formatted = date.toISOString().split("T")[0].replaceAll("/", "-");

                html += 
                    `<tr>
                            <td class="td_check"><input type="checkbox"></td>`;

                html +=   `<td class="td_id">` + result.dataList[i].mdcinSn + `</td>
                            <td class="td_brand">`+result.dataList[i].prductMakr+`</td>
                            <td class="td_division">`+result.dataList[i].mdcinTy+`</td>
                            <td class="td_type">`+sclasNm+`</td>
                            <td class="td_name">`+result.dataList[i].prductNm+`</td>
                            <td class="td_price">`+result.dataList[i].prductSlePc+`</td>
                            <td class="td_wholePrice">`+result.dataList[i].prductUntpc+`</td>
                            <td class="td_stock">` + result.dataList[i].totalQy + `</td>
                            <td class="td_saleCheck">` + `<input type="checkbox"` + prductSttusFlag + ` disabled></td>
                            <td class="td_date">`+formatted+`</td>
                            <td class="td_view"><a href="/admin/drugDetail?mdcinSn=`+ result.dataList[i].mdcinSn + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                    </tr>`;
                }
                listBody.append(html);
                paging.append(result.pagingHTML);
                allCount.append(result.totalCount);
                mdNomal.append(result.mdNomalCount);
                mdMajor.append(result.mdMajorCount);
            }
        }

    });

///////////////////////////////////////////////////////////////////////////

    // 페이지 기능 요청
    paging.on("click", "span", function(event){
        event.preventDefault();
        let pageNo = $(this).data("page");
//         let pageNo = $(this).val();
        let searchTy = $(".search_select").text();
        let searchWo = $(".search_input").find("input").val();
        let mainTabData = "";
		for(let i=0; i<mainTab.length; i++){
            if($(mainTab[i]).hasClass("main_tab_on")){
                mainTabData = $(mainTab[i]).find(".tab_name").text();
            }
        }
        let sclasNo = $(".sub_tab_on").attr("name");

        console.log(pageNo);
        console.log(mainTabData);
        console.log(searchTy);
        console.log(searchWo);
        
        const datas = {
            currentPage : pageNo,
            searchType : searchTy,
            searchWord : searchWo,
            mdcinTy : mainTabData,
            sclasNo : sclasNo
        }

        $.ajax({
        url : "/admin/drugListData",
        method : "get",
        data : datas,
        dataType : "json",
        // contentType : "application/json;charset=utf-8",
        success : function(result){
            if(result.dataList != null && result.dataList.length > 0){
                listBody.html('');
                paging.html('');    
                var html = "";
                for(let i=0; i < result.dataList.length; i++){
                
                	let sclasNm = "";
                    if(result.dataList[i].sclasNm == null || result.dataList[i].sclasNm == ""){
                    	sclasNm = "";
                    }else{
                    	sclasNm = result.dataList[i].sclasNm;
                    }

                var prductSttusFlag = "";
                if(result.dataList[i].prductSttus == "Y"){
                    prductSttusFlag = " checked";
                }


                let raw = result.dataList[i].prductRegistDt;
                let date = new Date(raw);

                let formatted = date.toISOString().split("T")[0].replaceAll("/", "-");

                html += 
                    `<tr>
                            <td class="td_check"><input type="checkbox"></td>`;

                html +=   `<td class="td_id">` + result.dataList[i].mdcinSn + `</td>
                            <td class="td_brand">`+result.dataList[i].prductMakr+`</td>
                            <td class="td_division">`+result.dataList[i].mdcinTy+`</td>
                            <td class="td_type">`+sclasNm+`</td>
                            <td class="td_name">`+result.dataList[i].prductNm+`</td>
                            <td class="td_price">`+result.dataList[i].prductSlePc+`</td>
                            <td class="td_wholePrice">`+result.dataList[i].prductUntpc+`</td>
                            <td class="td_stock">` + result.dataList[i].totalQy + `</td>
                            <td class="td_saleCheck">` + `<input type="checkbox"` + prductSttusFlag + ` disabled></td>
                            <td class="td_date">`+formatted+`</td>
                            <td class="td_view"><a href="/admin/drugDetail?mdcinSn=`+ result.dataList[i].mdcinSn + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                    </tr>`;
                }
                listBody.append(html);
                paging.append(result.pagingHTML);
            }
         }

        });
    });

///////////////////////////////////////////////////////////////////////
    let searchButton = $(".search_btn");

    // 검색 클릭 이벤트 요청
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
        url : "/admin/drugListData",
        method : "get",
        data : datas,
        dataType : "json",
        // contentType : "application/json;charset=utf-8",
        success : function(result){
            listBody.html('');
            paging.html('');
            allCount.html('');
            mdNomal.html('');
            mdMajor.html('');
            
            if(!result.dataList || result.dataList.length == 0){
                listBody.append('<tr><td colspan="12" class="no-data">검색 결과가 없습니다.</td></tr>');
                allCount.append(result.total);
                mdNomal.append(result.mdNomalCount);
                mdMajor.append(result.mdMajorCount);
                return;
            }

            if(result.dataList != null && result.dataList.length > 0){
                    
                var html = "";
                for(let i=0; i < result.dataList.length; i++){
                
                	let sclasNm = "";
                    if(result.dataList[i].sclasNm == null || result.dataList[i].sclasNm == ""){
                    	sclasNm = "";
                    }else{
                    	sclasNm = result.dataList[i].sclasNm;
                    }

                var prductSttusFlag = "";
                if(result.dataList[i].prductSttus == "Y"){
                    prductSttusFlag = " checked";
                }


                let raw = result.dataList[i].prductRegistDt;
                let date = new Date(raw);

                let formatted = date.toISOString().split("T")[0].replaceAll("/", "-");

                html += 
                    `<tr>
                            <td class="td_check"><input type="checkbox"></td>`;

                html +=   `<td class="td_id">` + result.dataList[i].mdcinSn + `</td>
                            <td class="td_brand">`+result.dataList[i].prductMakr+`</td>
                            <td class="td_division">`+result.dataList[i].mdcinTy+`</td>
                            <td class="td_type">`+sclasNm+`</td>
                            <td class="td_name">`+result.dataList[i].prductNm+`</td>
                            <td class="td_price">`+result.dataList[i].prductSlePc+`</td>
                            <td class="td_wholePrice">`+result.dataList[i].prductUntpc+`</td>
                            <td class="td_stock">` + result.dataList[i].totalQy + `</td>
                            <td class="td_saleCheck">` + `<input type="checkbox"` + prductSttusFlag + ` disabled></td>
                            <td class="td_date">`+formatted+`</td>
                            <td class="td_view"><a href="/admin/drugDetail?mdcinSn=`+ result.dataList[i].mdcinSn + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                    </tr>`;
                }
                listBody.append(html);
                paging.append(result.pagingHTML);
                allCount.append(result.totalRecord);
                mdNomal.append(result.mdNomalCount);
                mdMajor.append(result.mdMajorCount);
            }
         }

        });
    });
	////////////////////////////////////////////////////////////
	
    let export_btn = document.querySelector(".export_btn");
    export_btn.addEventListener("click", function(){
        event.preventDefault();
        let pageNo = document.querySelector(".page_on").textContent;
        let searchTy = document.querySelector(".search_select").textContent;
        let searchWo = document.querySelector(".search_input").value;
        let mainTabData = "";
		for(let i=0; i<mainTab.length; i++){
            if(mainTab[i].className.includes("main_tab_on")){
                mainTabData = mainTab[i].querySelector(".tab_name").textContent;
            }
        }
        let sclasNoData = document.querySelector(".sub_tab_on")?.getAttribute("name") ?? null;

        console.log(pageNo);
        console.log(mainTabData);
        console.log(searchTy);
        console.log(searchWo);
        console.log(sclasNoData);
        
        const datas = {
            currentPage : pageNo,
            searchType : searchTy,
            searchWord : searchWo,
            mdcinTy : mainTabData,
            sclasNo : sclasNoData
        }
        console.log(datas);

        fetch("/admin/drugExcelDownload", {
            method : "POST",
            body : JSON.stringify(datas),
            headers : {
                "Content-Type" : "application/json; charset=UTF-8",
                "${_csrf.headerName}" : "${_csrf.token}"
            }
        }).then(res => {
            return res.json();
        }).then((result) => {
            if(result.status == "OK"){
                alert("엑셀 다운로드 성공");
            }else{
                alert("엑셀 다운로드 실패");
            }
        });

    });
    
    
    //////////////////////////////////////////////////////////

    let addBtn = $(".add_btn");
    addBtn.on("click", function(){
        location.href = "/admin/drugDetail";
    });

    /////////////////////////////////////////////////////////
   
</script>

</html>