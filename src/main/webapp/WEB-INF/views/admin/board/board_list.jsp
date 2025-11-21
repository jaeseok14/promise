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
                <span class="section_title">게시판관리</span>
                <span class="section_btn_wrap">
                    <button type="button" class="add_btn">작성하기</button>
                </span>
            </span>

            <!-- filter -->
            <span class="section_filter_wrap">
                <span class="section_filter_top">
                    <span class="main_tab_wrap">
                        <span class="main_tab main_tab1_1 main_tab_on">
                            <span class="tab_name">공지사항(일반)</span>
                            <span class="tab_num"><span></span></span>
                        </span>
                        <span class="main_tab main_tab1_2">
                            <span class="tab_name">공지사항(약사)</span>
                            <span class="tab_num"><span></span></span>
                        </span>
                        <span class="main_tab main_tab2">
                            <span class="tab_name">1:1 문의(일반)</span>
                            <span class="tab_num"><span></span></span>
                        </span>
                        <span class="main_tab main_tab3">
                            <span class="tab_name">1:1 문의(약사)</span>
                            <span class="tab_num"><span></span></span>
                        </span>
                    </span>
                    <span class="section_search_wrap">
                        <span class="search_select_wrap">
                            <span class="search_select">제목</span>
                            <span class="search_option_wrap">
                                <span class="search_option">제목</span>
                                <span class="search_option">내용</span>
                                <span class="search_option">작성자</span>
                            </span>
                        </span>
                        <span class="search_input"><input type="text" placeholder="검색어를 입력해주세요"></span>
                        <button type="button" class="search_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색"></button>
                    </span>
                </span>
                <span class="section_filter_bottom">
                    <span class="sub_tab_wrap sub_tab_wrap2">
                        <span class="sub_tab">전체</span>
                        <span class="sub_tab">답변대기</span>
                        <span class="sub_tab">답변완료</span>
                    </span>
                </span>
            </span>
            <span class="section_table_wrap section_table_wrap1_1 border_table_wrap">
                <!-- content -->
                <table class="section_table" cellspacing="0" cellpadding="0">
                    <thead>
                        <tr>
                            <td class="td_check td_check_all"><input type="checkbox"></td>
                            <td class="td_id">게시글번호</td>
                            <td class="td_name">제목</td>
                            <td class="td_state">조회수</td>
                            <td class="td_date">작성일</td>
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

    <span class="board_popup board_popup1">
        <span class="board_popup_title">공지사항<span class="board_popup_del"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/trash.svg" alt="공지사항 삭제"></span></span>
        <span class="board_popup_container">
            <span class="board_popup_con">
                <span class="board_popup_name">제목</span>
                <span class="board_popup_input"><input type="text" placeholder="제목을 입력해주세요"></span>
            </span>
            <span class="board_popup_con">
                <span class="board_popup_name">내용</span>
                <span class="board_popup_textarea">
                    <textarea placeholder="내용을 입력해주세요"></textarea>
                </span>
            </span>
        </span>
        <span class="board_popup_btn_wrap">
            <span class="board_popup_btn_inner">
                <span class="board_popup_btn">닫기</span>
                <span class="board_popup_btn">저장</span>
            </span>
        </span>
    </span>  

    <span class="board_popup board_popup3">
        <span class="board_popup_title">공지사항
            <span class="section_search_wrap" style="margin-right: 280px; margin-top: 5px;">
                <span class="search_select_wrap">
                    <span class="search_select" style="margin-top: 0.5px;">일반</span>
                    <span class="search_option_wrap">
                        <span class="search_option">일반</span>
                        <span class="search_option">약사</span>
                    </span>
                </span>
            </span>
        </span>
        <span class="board_popup_container">
            <span class="board_popup_con">
                <span class="board_popup_name">제목</span>
                <span class="board_popup_input"><input type="text" placeholder="제목을 입력해주세요"></span>
            </span>
            <span class="board_popup_con">
                <span class="board_popup_name">내용</span>
                <span class="board_popup_textarea">
                    <textarea placeholder="내용을 입력해주세요"></textarea>
                </span>
            </span>
        </span>
        <span class="board_popup_btn_wrap">
            <span class="board_popup_btn_inner">
                <span class="board_popup_btn">닫기</span>
                <span class="board_popup_btn">작성</span>
            </span>
        </span>
    </span>

    <span class="board_popup board_popup2">
        <span class="board_popup_title">1:1 문의<span class="board_state board_state1">답변대기</span><span class="board_popup_date" style="margin-right: 22px;">문의일자 : 2025.07.25</span><span class="board_popup_del"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/trash.svg" alt="공지사항 삭제"></span></span>
        <span class="board_popup_container">
            <span class="board_popup_con">
                <span class="board_popup_con_third input_con_read">
                    <span class="board_popup_name">아이디</span>
                    <span class="board_popup_input"><input type="text" value="sgv6519" id="id" readonly></span>
                </span>
                <span class="board_popup_con_third input_con_read">
                    <span class="board_popup_name">이름</span>
                    <span class="board_popup_input"><input type="text" value="홍길동" id="name" readonly></span>
                </span>
                <span class="board_popup_con_third input_con_read">
                    <span class="board_popup_name">연락처</span>
                    <span class="board_popup_input"><input type="text" value="010-5445-4662" id="phone" readonly></span>
                </span>
            </span>
            <span class="board_popup_con input_con_read">
                <span class="board_popup_name">제목</span>
                <span class="board_popup_input"><input type="text" value="구매한 제품안에 이물질이 있어요..." id="content" readonly></span>
            </span>
            <span class="board_popup_con input_con_read">
                <span class="board_popup_name">파일첨부</span>
                <span class="board_popup_input board_popup_input_file"><img src="${pageContext.request.contextPath}/resources/admin/img/img/drug_img1.jpg" alt="파일첨부"></span>
            </span>
            <span class="board_popup_con input_con_read">
                <span class="board_popup_name">내용</span>
                <span class="board_popup_textarea">
                    <textarea id="comment" readonly>이물질이 있는데 환불 가능한가요?</textarea>
                </span>
            </span>
            <span class="board_popup_con">
                <span class="board_popup_name">답변</span>
                <span class="board_popup_textarea">
                    <textarea placeholder="답변할 내용을 입력해주세요." style="border-color: #ccc;" id="check"></textarea>
                </span>
            </span>
        </span>
        <span class="board_popup_btn_wrap">
            <span class="board_popup_btn_inner">
                <span class="board_popup_btn">닫기</span>
                <span class="board_popup_btn">답변</span>
            </span>
        </span>
    </span>    
    <span class="division_popup division_del_popup">
        <span class="division_popup_text">정말 삭제하시겠습니까?</span>
        <span class="division_popup_btn_wrap">
            <span class="division_popup_btn">아니요</span>
            <span class="division_popup_btn">예</span>
        </span>
    </span>
</body>
<script>

    let bbsType = "${bbsTy}";
    console.log(bbsType);
    const paging = $(".section_page_inner");
    const listBody = $(".section_table").find("tbody");
    const headBody = $(".section_table").find("thead");

    if(bbsType != null && bbsType != ""){
        let main_tab1_1 = $(".main_tab1_1").find(".tab_num");
        let main_tab1_2 = $(".main_tab1_2").find(".tab_num");
        let main_tab2 = $(".main_tab2").find(".tab_num");
        let main_tab3 = $(".main_tab3").find(".tab_num");
    

        let main = $(".main_tab");
        main.removeClass("main_tab_on");
        for(let i=0; i<main.length; i++){
            if((main[i].querySelector(".tab_name")).textContent == bbsType){
                $(main[i]).addClass("main_tab_on");
            }        
        }

        $(".sub_tab").removeClass("sub_tab_on");

        let subTabList = $(".sub_tab");
        for(let i=0; i<subTabList.length; i++){
            if($(subTabList[i]).text() == "전체"){
                $(subTabList[i]).addClass("sub_tab_on");
            }
        }

        if(bbsType != "1:1 문의(일반)" && bbsType != "1:1 문의(약사)"){
            $(".sub_tab_wrap").hide();
        }else{
            $(".sub_tab_wrap").show();
        }

        const data = {
            bbsTy : bbsType
        };

        $.ajax({
            url : "/admin/boardListData",
            method : "get",
            data : data,
            success : function(result){
                listBody.html('');
                headBody.html('');
                paging.html('');
                main_tab1_1.html('');
                main_tab1_2.html('');
                main_tab2.html('');
                main_tab3.html('');

                if(!result.dataList || result.dataList.length == 0){
                    let html2 = "";
                    if(bbsType != "1:1 문의(일반)" && bbsType != "1:1 문의(약사)"){
                        html2 +=`
                            <tr>
                                <td class="td_check td_check_all"><input type="checkbox"></td>
                                <td class="td_id">게시글번호</td>
                                <td class="td_name">제목</td>
                                <td class="td_state">조회수</td>
                                <td class="td_date">작성일</td>
                                <td class="td_view">상세보기</td>
                            </tr>`;         
                    }else{
                        html2 +=`
                            <tr>
                                <td class="td_check td_check_all"><input type="checkbox"></td>
                                <td class="td_id">게시글번호</td>
                                <td class="td_id">작성아이디</td>
                                <td class="td_orderer">작성자</td>
                                <td class="td_name">제목</td>
                                <td class="td_state">상태</td>
                                <td class="td_date">작성일</td>
                                <td class="td_view">상세보기</td>
                            </tr>`;         
                    }
                    headBody.append(html2);
                    listBody.append('<tr><td colspan="12" class="no-data">검색 결과가 없습니다.</td></tr>');
                    main_tab1_1.append(result.boardNomal);
                    main_tab1_2.append(result.boardMajor);
                    main_tab2.append(result.inquiryNomal);
                    main_tab3.append(result.inquiryMajor);
                    return;
                }

                if(result.dataList != null && result.dataList.length > 0){
                    var html = "";
                    let html2 = "";
                    if(bbsType != "1:1 문의(일반)" && bbsType != "1:1 문의(약사)"){
                        html2 +=`
                                    <tr>
                                        <td class="td_check td_check_all"><input type="checkbox"></td>
                                        <td class="td_id">게시글번호</td>
                                        <td class="td_name">제목</td>
                                        <td class="td_state">조회수</td>
                                        <td class="td_date">작성일</td>
                                        <td class="td_view">상세보기</td>
                                    </tr>`;         
                        for(let i=0; i < result.dataList.length; i++){
                            html += 
                                    `<tr>
                                        <td class="td_check"><input type="checkbox"></td>`;

                            html +=    `<td class="td_id">` + result.dataList[i].bbsNo + `</td>
                                        <td class="td_name">`+result.dataList[i].bbsSj+`</td>
                                        <td class="td_state">`+result.dataList[i].bbsRdcnt+`</td>
                                        <td class="td_date">`+result.dataList[i].bbsWritngDt+`</td>
                                        <td class="td_view"><a name="`+ result.dataList[i].bbsNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                                    </tr>`;
                        }
                    }else{
                        html2 +=`
                                    <tr>
                                        <td class="td_check td_check_all"><input type="checkbox"></td>
                                        <td class="td_id">게시글번호</td>
                                        <td class="td_id">작성아이디</td>
                                        <td class="td_orderer">작성자</td>
                                        <td class="td_name">제목</td>
                                        <td class="td_state">상태</td>
                                        <td class="td_date">작성일</td>
                                        <td class="td_view">상세보기</td>
                                    </tr>`;         
                        for(let i=0; i < result.dataList.length; i++){
                            let bbsYnData = "";
                            if(result.dataList[i].bbsYn == "Y"){
                                bbsYnData = "order_state4\">답변완료";
                            }else{
                                bbsYnData = "order_state2\">답변대기";
                            }
                            html += 
                                    `<tr>
                                        <td class="td_check"><input type="checkbox"></td>`;

                            html +=    `<td class="td_id">` + result.dataList[i].bbsNo + `</td>
                                        <td class="td_id">` + result.dataList[i].userLoginId +`</td>
                                        <td class="td_orderer">`+ result.dataList[i].bbsWriterNm +`</td>
                                        <td class="td_name">`+result.dataList[i].bbsSj+`</td>
                                        <td class="td_state"><span class="`+ bbsYnData +`</span></td>
                                        <td class="td_date">`+result.dataList[i].bbsWritngDt+`</td>
                                        <td class="td_view"><a name="`+ result.dataList[i].bbsNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                                    </tr>`;
                        }
                    }
                    headBody.append(html2);  
                    listBody.append(html);
                    paging.append(result.pagingHTML);
                    main_tab1_1.append(result.boardNomal);
                    main_tab1_2.append(result.boardMajor);
                    main_tab2.append(result.inquiryNomal);
                    main_tab3.append(result.inquiryMajor);

                    $(".td_view").click(function(){
                        $(".board_popup1").find("input").val(""); 
                        $(".board_popup1").find("textarea").val("");
                        $(".board_popup1").find(".board_popup_del").removeAttr("name");
                        $(".board_popup1").find(".board_popup_btn").removeAttr("name");

                        $(".board_popup2").find("input").val("");
                        $(".board_popup2").find("textarea").val("");
                        $(".board_popup_input_file img").remove();
                        $(".board_popup2").find(".board_popup_btn").removeAttr("name");

                        $(".board_state").removeClass("board_state2");
                        $(".board_state").text("답변대기");
                        $(".board_state").addClass("board_state1");

                        let bbsTy = "";
                        let main_tab = $(".main_tab ");
                        let boNo = $(this).find("a").attr("name");
                        for(let i=0; i<main_tab.length; i++){
                            if($(main_tab[i]).hasClass("main_tab_on")){
                                bbsTy = $(main_tab[i]).find(".tab_name").text();
                            }
                        }
                        console.log(bbsTy);
                        console.log(boNo);

                        if(bbsTy == "공지사항(일반)" || bbsTy == "공지사항(약사)"){
                            $(".board_popup1").show();
                        }else{
                            $(".board_popup2").show();
                        }

                        const data = {
                            bbsTy : bbsTy,
                            bbsNo : boNo
                        }

                        $.ajax({
                            url : "/admin/boardDetail",
                            method : "get",
                            data : data,
                            success : function(result){
                                $(".board_popup1").find("input").val("");
                                $(".board_popup1").find("textarea").val("");
                                
                                console.log(result);

                                if(result != null && result != ""){
                                    if(bbsTy == "공지사항(일반)" || bbsTy == "공지사항(약사)"){
                                        $(".board_popup1").find("input").val(result.bbsSj); 
                                        $(".board_popup1").find("textarea").val(result.bbsCn);
                                        $(".board_popup1").find(".board_popup_del").attr("name", boNo);
                                        let popup =  $(".board_popup1").find(".board_popup_btn");
                                        for(let i=0; i<popup.length; i++){
                                            if($(popup[i]).text() == "저장"){
                                                $(popup[i]).attr("name", boNo);
                                            }
                                        }
                                    }else{
                                        $("#id").val(result.userLoginId);
                                        $("#name").val(result.bbsWriterNm);
                                        $("#phone").val(result.userMbtlnum);
                                        $("#content").val(result.bbsSj);
                                        $("#comment").val(result.bbsCn);
                                        $(".board_popup_date").text("문의일자 : "+result.bbsWritngDt);
                                        $("#check").val(result.answerCn);
                                        if(result.fileNm != null && result.fileNm != ""){
                                            $(".board_popup_input_file").append(`<img src="/admin/displayFile?fileName=`+result.fileNm +`">`);
                                        }
                                        if(result.bbsYn == "Y"){
                                            $(".board_state").removeClass("board_state1");
                                            $(".board_state").text("답변완료");
                                            $(".board_state").addClass("board_state2");
                                        }
                                        $(".board_popup2").find(".board_popup_del").attr("name", boNo);
                                        let popup =  $(".board_popup2").find(".board_popup_btn");
                                        for(let i=0; i<popup.length; i++){
                                            if($(popup[i]).text() == "답변"){
                                                $(popup[i]).attr("name", boNo);
                                            }
                                        }
                                    }
                                    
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
    }else{
        let main_tab1_1 = $(".main_tab1_1").find(".tab_num");
        let main_tab1_2 = $(".main_tab1_2").find(".tab_num");
        let main_tab2 = $(".main_tab2").find(".tab_num");
        let main_tab3 = $(".main_tab3").find(".tab_num");

        let boardType = "";
        let boardTypeList = $(".main_tab");

        for(let i=0; i<boardTypeList.length; i++){
            if($(boardTypeList[i]).hasClass("main_tab_on")){
                boardType = $(boardTypeList[i]).find(".tab_name").text();
            }
        }
        console.log(boardType);
        
        const paging = $(".section_page_inner");
        const listBody = $(".section_table").find("tbody");
        
        // 처음 페이지 들어올때 리스트 데이터 가져오는 요청
        $.ajax({
            url : "/admin/boardListData",
            method : "get",
            success : function(result){
                main_tab1_1.html('');
                main_tab1_2.html('');
                main_tab2.html('');
                main_tab3.html('');

                if(result.dataList != null && result.dataList.length > 0){
                    var html = "";
                    for(let i=0; i < result.dataList.length; i++){
                    
                    html += 
                        `<tr>
                                <td class="td_check"><input type="checkbox"></td>`;

                    html +=   `<td class="td_id">` + result.dataList[i].bbsNo + `</td>
                                <td class="td_name">`+result.dataList[i].bbsSj+`</td>
                                <td class="td_state">`+result.dataList[i].bbsRdcnt+`</td>
                                <td class="td_date">`+result.dataList[i].bbsWritngDt+`</td>
                                <td class="td_view"><a name="`+ result.dataList[i].bbsNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                        </tr>`;
                    }
                    listBody.append(html);
                    paging.append(result.pagingHTML);
                    main_tab1_1.append(result.boardNomal);
                    main_tab1_2.append(result.boardMajor);
                    main_tab2.append(result.inquiryNomal);
                    main_tab3.append(result.inquiryMajor);

                    $(".td_view").click(function(){

                        $(".board_popup1").find("input").val(""); 
                        $(".board_popup1").find("textarea").val("");
                        $(".board_popup1").find(".board_popup_del").removeAttr("name");
                        $(".board_popup1").find(".board_popup_btn").removeAttr("name");

                        let bbsTy = "";
                        let main_tab = $(".main_tab ");
                        let boNo = $(this).find("a").attr("name");
                        for(let i=0; i<main_tab.length; i++){
                            if($(main_tab[i]).hasClass("main_tab_on")){
                                bbsTy = $(main_tab[i]).find(".tab_name").text();
                            }
                        }
                        console.log(bbsTy);
                        console.log(boNo);
                        if(bbsTy == "공지사항(일반)" || bbsTy == "공지사항(약사)"){
                            $(".board_popup1").show();
                        }else{
                            $(".board_popup2").show();
                        }

                        const data = {
                            bbsTy : bbsTy,
                            bbsNo : boNo
                        }

                        $.ajax({
                            url : "/admin/boardDetail",
                            method : "get",
                            data : data,
                            success : function(result){
                                $(".board_popup1").find("input").val("");
                                $(".board_popup1").find("textarea").val("");
                                
                                console.log(result);

                                if(result != null && result != ""){
                                $(".board_popup1").find("input").val(result.bbsSj); 
                                $(".board_popup1").find("textarea").val(result.bbsCn);
                                $(".board_popup1").find(".board_popup_del").attr("name", boNo);
                                let popup =  $(".board_popup1").find(".board_popup_btn");
                                for(let i=0; i<popup.length; i++){
                                        if($(popup[i]).text() == "저장"){
                                            $(popup[i]).attr("name", boNo);
                                        }
                                }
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
    }

    $(".section_table_wrap1_1").show();
//////////////////////////////////////////////////////////

    // 메인 탭 분류버튼 클릭시 해당하는 리스트 가져오는 요청
    $(".main_tab").click(function(){
        let bbsTy =  $(this).find(".tab_name").text();
        const paging = $(".section_page_inner");

        $(".main_tab").removeClass("main_tab_on");
        $(this).addClass("main_tab_on");
        $(".board_popup").hide();
        $(".sub_tab").removeClass("sub_tab_on");

        let subTabList = $(".sub_tab");
        for(let i=0; i<subTabList.length; i++){
            if($(subTabList[i]).text() == "전체"){
                $(subTabList[i]).addClass("sub_tab_on");
            }
        }

        if(bbsTy != "1:1 문의(일반)" && bbsTy != "1:1 문의(약사)"){
            $(".sub_tab_wrap").hide();
        }else{
            $(".sub_tab_wrap").show();
        }

        let searchTy = $(".search_select").text();
        let searchWo = $(".search_input").find("input").val();

        const data = {
            bbsTy : bbsTy,
            searchType : searchTy,
            searchWord : searchWo
        };

        const listBody = $(".section_table").find("tbody");
        const headBody = $(".section_table").find("thead");

        $.ajax({
            url : "/admin/boardListData",
            method : "get",
            data : data,
            success : function(result){
                listBody.html('');
                headBody.html('');
                paging.html('');

                if(!result.dataList || result.dataList.length == 0){
                    let html2 = "";
                    if(bbsTy != "1:1 문의(일반)" && bbsTy != "1:1 문의(약사)"){
                        html2 +=`
                            <tr>
                                <td class="td_check td_check_all"><input type="checkbox"></td>
                                <td class="td_id">게시글번호</td>
                                <td class="td_name">제목</td>
                                <td class="td_state">조회수</td>
                                <td class="td_date">작성일</td>
                                <td class="td_view">상세보기</td>
                            </tr>`;         
                    }else{
                        html2 +=`
                            <tr>
                                <td class="td_check td_check_all"><input type="checkbox"></td>
                                <td class="td_id">게시글번호</td>
                                <td class="td_id">작성아이디</td>
                                <td class="td_orderer">작성자</td>
                                <td class="td_name">제목</td>
                                <td class="td_state">상태</td>
                                <td class="td_date">작성일</td>
                                <td class="td_view">상세보기</td>
                            </tr>`;         
                    }
                    headBody.append(html2);
                    listBody.append('<tr><td colspan="12" class="no-data">검색 결과가 없습니다.</td></tr>');
                    return;
                }

                if(result.dataList != null && result.dataList.length > 0){
                    var html = "";
                    let html2 = "";
                    if(bbsTy != "1:1 문의(일반)" && bbsTy != "1:1 문의(약사)"){
                        html2 +=`
                                    <tr>
                                        <td class="td_check td_check_all"><input type="checkbox"></td>
                                        <td class="td_id">게시글번호</td>
                                        <td class="td_name">제목</td>
                                        <td class="td_state">조회수</td>
                                        <td class="td_date">작성일</td>
                                        <td class="td_view">상세보기</td>
                                    </tr>`;         
                        for(let i=0; i < result.dataList.length; i++){
                            html += 
                                    `<tr>
                                        <td class="td_check"><input type="checkbox"></td>`;

                            html +=    `<td class="td_id">` + result.dataList[i].bbsNo + `</td>
                                        <td class="td_name">`+result.dataList[i].bbsSj+`</td>
                                        <td class="td_state">`+result.dataList[i].bbsRdcnt+`</td>
                                        <td class="td_date">`+result.dataList[i].bbsWritngDt+`</td>
                                        <td class="td_view"><a name="`+ result.dataList[i].bbsNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                                    </tr>`;
                        }
                    }else{
                        html2 +=`
                                    <tr>
                                        <td class="td_check td_check_all"><input type="checkbox"></td>
                                        <td class="td_id">게시글번호</td>
                                        <td class="td_id">작성아이디</td>
                                        <td class="td_orderer">작성자</td>
                                        <td class="td_name">제목</td>
                                        <td class="td_state">상태</td>
                                        <td class="td_date">작성일</td>
                                        <td class="td_view">상세보기</td>
                                    </tr>`;         
                        for(let i=0; i < result.dataList.length; i++){
                            let bbsYnData = "";
                            if(result.dataList[i].bbsYn == "Y"){
                                bbsYnData = "order_state4\">답변완료";
                            }else{
                                bbsYnData = "order_state2\">답변대기";
                            }
                            html += 
                                    `<tr>
                                        <td class="td_check"><input type="checkbox"></td>`;

                            html +=    `<td class="td_id">` + result.dataList[i].bbsNo + `</td>
                                        <td class="td_id">` + result.dataList[i].userLoginId +`</td>
                                        <td class="td_orderer">`+ result.dataList[i].bbsWriterNm +`</td>
                                        <td class="td_name">`+result.dataList[i].bbsSj+`</td>
                                        <td class="td_state"><span class="`+ bbsYnData +`</span></td>
                                        <td class="td_date">`+result.dataList[i].bbsWritngDt+`</td>
                                        <td class="td_view"><a name="`+ result.dataList[i].bbsNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                                    </tr>`;
                        }
                    }
                    headBody.append(html2);  
                    listBody.append(html);
                    paging.append(result.pagingHTML);

                    $(".td_view").click(function(){
                        $(".board_popup1").find("input").val(""); 
                        $(".board_popup1").find("textarea").val("");
                        $(".board_popup1").find(".board_popup_del").removeAttr("name");
                        $(".board_popup1").find(".board_popup_btn").removeAttr("name");

                        $(".board_popup2").find("input").val("");
                        $(".board_popup2").find("textarea").val("");
                        $(".board_popup_input_file img").remove();
                        $(".board_popup2").find(".board_popup_btn").removeAttr("name");

                        $(".board_state").removeClass("board_state2");
                        $(".board_state").text("답변대기");
                        $(".board_state").addClass("board_state1");

                        let bbsTy = "";
                        let main_tab = $(".main_tab ");
                        let boNo = $(this).find("a").attr("name");
                        for(let i=0; i<main_tab.length; i++){
                            if($(main_tab[i]).hasClass("main_tab_on")){
                                bbsTy = $(main_tab[i]).find(".tab_name").text();
                            }
                        }
                        console.log(bbsTy);
                        console.log(boNo);

                        if(bbsTy == "공지사항(일반)" || bbsTy == "공지사항(약사)"){
                            $(".board_popup1").show();
                        }else{
                            $(".board_popup2").show();
                        }

                        const data = {
                            bbsTy : bbsTy,
                            bbsNo : boNo
                        }

                        $.ajax({
                            url : "/admin/boardDetail",
                            method : "get",
                            data : data,
                            success : function(result){
                                $(".board_popup1").find("input").val("");
                                $(".board_popup1").find("textarea").val("");
                                
                                console.log(result);

                                if(result != null && result != ""){
                                    if(bbsTy == "공지사항(일반)" || bbsTy == "공지사항(약사)"){
                                        $(".board_popup1").find("input").val(result.bbsSj); 
                                        $(".board_popup1").find("textarea").val(result.bbsCn);
                                        $(".board_popup1").find(".board_popup_del").attr("name", boNo);
                                        let popup =  $(".board_popup1").find(".board_popup_btn");
                                        for(let i=0; i<popup.length; i++){
                                            if($(popup[i]).text() == "저장"){
                                                $(popup[i]).attr("name", boNo);
                                            }
                                        }
                                    }else{
                                        $("#id").val(result.userLoginId);
                                        $("#name").val(result.bbsWriterNm);
                                        $("#phone").val(result.userMbtlnum);
                                        $("#content").val(result.bbsSj);
                                        $("#comment").val(result.bbsCn);
                                        $(".board_popup_date").text("문의일자 : "+result.bbsWritngDt);
                                        $("#check").val(result.answerCn);
                                        if(result.fileNm != null && result.fileNm != ""){
                                            $(".board_popup_input_file").append(`<img src="/admin/displayFile?fileName=`+result.fileNm +`">`);
                                        }
                                        if(result.bbsYn == "Y"){
                                            $(".board_state").removeClass("board_state1");
                                            $(".board_state").text("답변완료");
                                            $(".board_state").addClass("board_state2");
                                        }
                                        $(".board_popup2").find(".board_popup_del").attr("name", boNo);
                                        let popup =  $(".board_popup2").find(".board_popup_btn");
                                        for(let i=0; i<popup.length; i++){
                                            if($(popup[i]).text() == "답변"){
                                                $(popup[i]).attr("name", boNo);
                                            }
                                        }
                                    }
                                    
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

//////////////////////////////////////////////////////////

    $(".sub_tab").click(function() {
        $(".sub_tab").removeClass("sub_tab_on");
        $(this).addClass("sub_tab_on");

        let bbsYn = $(this).text();
        console.log(bbsYn);
        
        let bbsTy = "";
        let main_tab = $(".main_tab ");
        for(let i=0; i<main_tab.length; i++){
            if($(main_tab[i]).hasClass("main_tab_on")){
                bbsTy = $(main_tab[i]).find(".tab_name").text();
            }
        }
        console.log(bbsTy);

        let searchTy = $(".search_select").text();
        let searchWo = $(".search_input").find("input").val();

        const data = {
            bbsTy : bbsTy,
            bbsYn : bbsYn,
            searchType : searchTy,
            searchWord : searchWo
        }

        $.ajax({
            url : "/admin/boardListData",
            method : "get",
            data : data,
            success : function(result){
                listBody.html('');
                paging.html('');

                if(!result.dataList || result.dataList.length == 0){
                    listBody.append('<tr><td colspan="12" class="no-data">검색 결과가 없습니다.</td></tr>');
                    return;
                }

                if(result.dataList != null && result.dataList.length > 0){
                    var html = "";
                    let html2 = ""; 
                    for(let i=0; i < result.dataList.length; i++){
                        let bbsYnData = "";
                        if(result.dataList[i].bbsYn == "Y"){
                            bbsYnData = "order_state4\">답변완료";
                        }else{
                            bbsYnData = "order_state2\">답변대기";
                        }
                        html += 
                                `<tr>
                                    <td class="td_check"><input type="checkbox"></td>`;

                        html += `<td class="td_id">` + result.dataList[i].bbsNo + `</td>
                                    <td class="td_id">` + result.dataList[i].userLoginId +`</td>
                                    <td class="td_orderer">`+ result.dataList[i].bbsWriterNm +`</td>
                                    <td class="td_name">`+result.dataList[i].bbsSj+`</td>
                                    <td class="td_state"><span class="`+ bbsYnData +`</span></td>
                                    <td class="td_date">`+result.dataList[i].bbsWritngDt+`</td>
                                    <td class="td_view"><a name="`+ result.dataList[i].bbsNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                                </tr>`;
                    }           
                }
                listBody.append(html);
                paging.append(result.pagingHTML);

                $(".td_view").click(function(){
                    let bbsTy = "";
                    let main_tab = $(".main_tab ");
                    for(let i=0; i<main_tab.length; i++){
                        if($(main_tab[i]).hasClass("main_tab_on")){
                            bbsTy = $(main_tab[i]).find(".tab_name").text();
                        }
                    }
                    console.log(bbsTy);
                    if(bbsTy == "공지사항(일반)" || bbsTy == "공지사항(약사)"){
                        $(".board_popup1").show();
                    }
                });
            },
            error : function(){

            }
        });
    });

////////////////////////////////////////////////////////////    
    $(".board_popup_btn").click(function(){
        $(".board_popup").hide();

        if($(this).text() == "저장"){
            let bbsNo = $(this).attr("name");
            let bbsTy = "";
            let main_tab = $(".main_tab ");
            for(let i=0; i<main_tab.length; i++){
                if($(main_tab[i]).hasClass("main_tab_on")){
                    bbsTy = $(main_tab[i]).find(".tab_name").text();
                }
            }
    
            
            let answerCn = "";
    
            let bbsSj = $(".board_popup1").find("input").val();
            let bbsCn = $(".board_popup1").find("textarea").val();
            
    
            const data = {
                bbsTy : bbsTy,
                bbsNo : bbsNo,
                bbsSj : bbsSj,
                bbsCn : bbsCn,
                answerCn : answerCn
            }
            console.log(data);
            
            $.ajax({
                url : "/admin/boardUpdate",
                method : "post",
                data : data,
                headers : {"${_csrf.headerName}" : "${_csrf.token}"},
                success : function(result){
                    if(result.status == "OK"){
                        alert("공지사항 수정을 완료했습니다.");
                        location.href = "/admin/boardList?bbsTy="+bbsTy;
                    }
                },
                error : function(error, status, thrown){
				    console.log(error);
				    console.log(status);
				    console.log(thrown);
			    }
            });
        }

        if($(this).text() == "답변"){
            let bbsNo = $(this).attr("name");
            let bbsTy = "";
            let main_tab = $(".main_tab ");
            for(let i=0; i<main_tab.length; i++){
                if($(main_tab[i]).hasClass("main_tab_on")){
                    bbsTy = $(main_tab[i]).find(".tab_name").text();
                }
            }
            
            let bbsYn = $(".board_state").text();
            
            let answerCn = $("#check").val();
            
            if(answerCn == null || answerCn == ""){
                alert("답변내용을 작성해주세요");
                return;
            }

            const data = {
                bbsTy : bbsTy,
                bbsNo : bbsNo,
                bbsYn : bbsYn,
                answerCn : answerCn
            }
            console.log(data);
            
            $.ajax({
                url : "/admin/boardUpdate",
                method : "post",
                data : data,
                headers : {"${_csrf.headerName}" : "${_csrf.token}"},
                success : function(result){
                    if(result.status == "OK"){
                        alert("답변 등록을 완료했습니다.");
                        location.href = "/admin/boardList?bbsTy="+bbsTy;
                    }
                },
                error : function(error, status, thrown){
				    console.log(error);
				    console.log(status);
				    console.log(thrown);
			    }
            });
        }

        if($(this).text() == "작성"){
            let bbsTy = $(".board_popup3").find(".search_select").text();
            let bbsSj = $(".board_popup3").find("input").val();
            let bbsCn = $(".board_popup3").find("textarea").val();

            const data = {
                bbsTy : bbsTy,
                bbsSj : bbsSj,
                bbsCn : bbsCn
            }

            $.ajax({
                url : "/admin/boardInsert",
                method : "post",
                data : data,
                headers : {"${_csrf.headerName}" : "${_csrf.token}"},
                success : function(result){
                    if(result.status){
                        alert("작성을 완료했습니다.");
                        location.href = "/admin/boardList?bbsTy="+bbsTy;
                    }
                },
                error : function(error, status, thrown){
				    console.log(error);
				    console.log(status);
				    console.log(thrown);
			    }
            });
        }


    });

    $(".board_popup_del").click(function(){
        $(".division_del_popup").show();
    });

    $(".division_popup_btn").click(function(){
        $(".division_popup").hide();
        $(".board_popup").hide();
    });

    $(".add_btn").click(function(){
        $(".board_popup3").show();
        $(".board_popup3").find(".search_select").text("일반");
    });

    // 옵션 목록 열기/닫기
    $(".search_select").click(function() {
        $(this).siblings(".search_option_wrap").slideToggle();
    });

    // 옵션 클릭 시 텍스트 반영 + 목록 닫기
    $(".search_option").click(function() {
        var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
        $(this).parents(".search_select_wrap").find(".search_select").text(selectedText);           //$(".search_select").text(selectedText); // 선택된 텍스트로 변경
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

////////////////////////////////////////////////////////////////////////////////

    ///////////////////////////////////////////////////////////

    let searchButton = $(".search_btn");

    searchButton.on("click", function(event){
        event.preventDefault();
        
        let subTabList = $(".sub_tab");
        let bbsYn = "";
        for(let i=0; i<subTabList.length; i++){
            if($(subTabList[i]).hasClass("sub_tab_on")){
                bbsYn = $(subTabList[i]).text();
            }
        }
        console.log(bbsYn);
        
        let bbsTy = "";
        let main_tab = $(".main_tab ");
        for(let i=0; i<main_tab.length; i++){
            if($(main_tab[i]).hasClass("main_tab_on")){
                bbsTy = $(main_tab[i]).find(".tab_name").text();
            }
        }
        console.log(bbsTy);

        let searchTy = $(".search_select").text();
        let searchWo = $(".search_input").find("input").val();
		
        console.log(searchTy);
        console.log(searchWo);
        
        const datas = {
            bbsTy : bbsTy,
            bbsYn : bbsYn,
            searchType : searchTy,
            searchWord : searchWo
        }

        const listBody = $(".section_table").find("tbody");
        const headBody = $(".section_table").find("thead");

        let main_tab1_1 = $(".main_tab1_1").find(".tab_num");
        let main_tab1_2 = $(".main_tab1_2").find(".tab_num");
        let main_tab2 = $(".main_tab2").find(".tab_num");
        let main_tab3 = $(".main_tab3").find(".tab_num");

        $.ajax({
        url : "/admin/boardListData",
        method : "get",
        data : datas,
        success : function(result){
            listBody.html('');
            headBody.html('');
            paging.html('');
            main_tab1_1.html('');
            main_tab1_2.html('');
            main_tab2.html('');
            main_tab3.html('');
            
            if(!result.dataList || result.dataList.length == 0){
                main_tab1_1.append(result.boardNomal);
                main_tab1_2.append(result.boardMajor);
                main_tab2.append(result.inquiryNomal);
                main_tab3.append(result.inquiryMajor);
                let html2 = "";
                if(bbsTy != "1:1 문의(일반)" && bbsTy != "1:1 문의(약사)"){
                    html2 +=`
                            <tr>
                                <td class="td_check td_check_all"><input type="checkbox"></td>
                                <td class="td_id">게시글번호</td>
                                <td class="td_name">제목</td>
                                <td class="td_state">조회수</td>
                                <td class="td_date">작성일</td>
                                <td class="td_view">상세보기</td>
                            </tr>`;         
                }else{
                    html2 +=`
                            <tr>
                                <td class="td_check td_check_all"><input type="checkbox"></td>
                                <td class="td_id">게시글번호</td>
                                <td class="td_id">작성아이디</td>
                                <td class="td_orderer">작성자</td>
                                <td class="td_name">제목</td>
                                <td class="td_state">상태</td>
                                <td class="td_date">작성일</td>
                                <td class="td_view">상세보기</td>
                            </tr>`;         
                }
                headBody.append(html2);
                listBody.append('<tr><td colspan="12" class="no-data">검색 결과가 없습니다.</td></tr>');
                return;
            }

            if(result.dataList != null && result.dataList.length > 0){
                var html = "";
                let html2 = "";
                if(bbsTy != "1:1 문의(일반)" && bbsTy != "1:1 문의(약사)"){
                    html2 +=`
                            <tr>
                                <td class="td_check td_check_all"><input type="checkbox"></td>
                                <td class="td_id">게시글번호</td>
                                <td class="td_name">제목</td>
                                <td class="td_state">조회수</td>
                                <td class="td_date">작성일</td>
                                <td class="td_view">상세보기</td>
                            </tr>`;         
                    for(let i=0; i < result.dataList.length; i++){
                        html += 
                                `<tr>
                                    <td class="td_check"><input type="checkbox"></td>`;

                        html += `<td class="td_id">` + result.dataList[i].bbsNo + `</td>
                                    <td class="td_name">`+result.dataList[i].bbsSj+`</td>
                                    <td class="td_state">`+result.dataList[i].bbsRdcnt+`</td>
                                    <td class="td_date">`+result.dataList[i].bbsWritngDt+`</td>
                                    <td class="td_view"><a name="`+ result.dataList[i].bbsNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                                </tr>`;
                    }
                }else{
                    html2 +=`
                            <tr>
                                <td class="td_check td_check_all"><input type="checkbox"></td>
                                <td class="td_id">게시글번호</td>
                                <td class="td_id">작성아이디</td>
                                <td class="td_orderer">작성자</td>
                                <td class="td_name">제목</td>
                                <td class="td_state">상태</td>
                                <td class="td_date">작성일</td>
                                <td class="td_view">상세보기</td>
                            </tr>`;         
                    for(let i=0; i < result.dataList.length; i++){
                        let bbsYnData = "";
                        if(result.dataList[i].bbsYn == "Y"){
                            bbsYnData = "order_state4\">답변완료";
                        }else{
                            bbsYnData = "order_state2\">답변대기";
                        }
                        html += 
                                `<tr>
                                    <td class="td_check"><input type="checkbox"></td>`;

                        html +=    `<td class="td_id">` + result.dataList[i].bbsNo + `</td>
                                    <td class="td_id">` + result.dataList[i].userLoginId +`</td>
                                    <td class="td_orderer">`+ result.dataList[i].bbsWriterNm +`</td>
                                    <td class="td_name">`+result.dataList[i].bbsSj+`</td>
                                    <td class="td_state"><span class="`+ bbsYnData +`</span></td>
                                    <td class="td_date">`+result.dataList[i].bbsWritngDt+`</td>
                                    <td class="td_view"><a name="`+ result.dataList[i].bbsNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                                </tr>`;
                    }
                }    
                headBody.append(html2);
                listBody.append(html);
                paging.append(result.pagingHTML);
                main_tab1_1.append(result.boardNomal);
                main_tab1_2.append(result.boardMajor);
                main_tab2.append(result.inquiryNomal);
                main_tab3.append(result.inquiryMajor);

                $(".td_view").click(function(){
                    let bbsTy = "";
                    let main_tab = $(".main_tab ");
                    for(let i=0; i<main_tab.length; i++){
                        if($(main_tab[i]).hasClass("main_tab_on")){
                            bbsTy = $(main_tab[i]).find(".tab_name").text();
                        }
                    }
                    console.log(bbsTy);
                    if(bbsTy == "공지사항(일반)" || bbsTy == "공지사항(약사)"){
                        $(".board_popup1").show();
                    }
                });
            }
         }

        });
    });

///////////////////////////////////////////////////////////////////

    paging.on("click", "span", function(event){
        event.preventDefault();
        let pageNo = $(this).data("page");
        let searchTy = $(".search_select").text();
        let searchWo = $(".search_input").find("input").val();
        console.log(pageNo);
        console.log(searchTy);
        console.log(searchWo);

        let subTabList = $(".sub_tab");
        let bbsYn = "";
        for(let i=0; i<subTabList.length; i++){
            if($(subTabList[i]).hasClass("sub_tab_on")){
                bbsYn = $(subTabList[i]).text();
            }
        }
        console.log(bbsYn);
        
        let bbsTy = "";
        let main_tab = $(".main_tab ");
        for(let i=0; i<main_tab.length; i++){
            if($(main_tab[i]).hasClass("main_tab_on")){
                bbsTy = $(main_tab[i]).find(".tab_name").text();
            }
        }
        console.log(bbsTy);

        const datas = {
            currentPage : pageNo,
            searchType : searchTy,
            searchWord : searchWo,
            bbsTy : bbsTy,
            bbsYn : bbsYn
        }

        $.ajax({
        url : "/admin/boardListData",
        method : "get",
        data : datas,
        dataType : "json",
        // contentType : "application/json;charset=utf-8",
        success : function(result){
                listBody.html('');
                paging.html('');

                if(result.dataList != null && result.dataList.length > 0){
                    var html = "";
                    if(bbsTy != "1:1 문의(일반)" && bbsTy != "1:1 문의(약사)"){   
                        for(let i=0; i < result.dataList.length; i++){
                            html += 
                                    `<tr>
                                        <td class="td_check"><input type="checkbox"></td>`;

                            html +=    `<td class="td_id">` + result.dataList[i].bbsNo + `</td>
                                        <td class="td_name">`+result.dataList[i].bbsSj+`</td>
                                        <td class="td_state">`+result.dataList[i].bbsRdcnt+`</td>
                                        <td class="td_date">`+result.dataList[i].bbsWritngDt+`</td>
                                        <td class="td_view"><a name="`+ result.dataList[i].bbsNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                                    </tr>`;
                        }
                    }else{      
                        for(let i=0; i < result.dataList.length; i++){
                            let bbsYnData = "";
                            if(result.dataList[i].bbsYn == "Y"){
                                bbsYnData = "order_state4\">답변완료";
                            }else{
                                bbsYnData = "order_state2\">답변대기";
                            }
                            html += 
                                    `<tr>
                                        <td class="td_check"><input type="checkbox"></td>`;

                            html +=    `<td class="td_id">` + result.dataList[i].bbsNo + `</td>
                                        <td class="td_id">` + result.dataList[i].userLoginId +`</td>
                                        <td class="td_orderer">`+ result.dataList[i].bbsWriterNm +`</td>
                                        <td class="td_name">`+result.dataList[i].bbsSj+`</td>
                                        <td class="td_state"><span class="`+ bbsYnData +`</span></td>
                                        <td class="td_date">`+result.dataList[i].bbsWritngDt+`</td>
                                        <td class="td_view"><a name="`+ result.dataList[i].bbsNo + `" class="btn-view" ><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기"></a></td>
                                    </tr>`;
                        }
                    }
                    listBody.append(html);
                    paging.append(result.pagingHTML);

                    $(".td_view").click(function(){
                        let bbsTy = "";
                        let main_tab = $(".main_tab ");
                        for(let i=0; i<main_tab.length; i++){
                            if($(main_tab[i]).hasClass("main_tab_on")){
                                bbsTy = $(main_tab[i]).find(".tab_name").text();
                            }
                        }
                        console.log(bbsTy);
                        if(bbsTy == "공지사항(일반)" || bbsTy == "공지사항(약사)"){
                            $(".board_popup1").show();
                        }
                    });
                }
            }

        });
    });

</script>

</html>