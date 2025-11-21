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

        <style>
        </style>

        <span class="bottom_wrap">
            <span class="point_wrap">
                <span class="point_inner">
                    <span class="point_top">
                        <span class="sub_title">공지사항</span>
                    </span>
                    <span class="inquiry_section">
                        <span class="notice_list_wrap">
                            <a href="${pageContext.request.contextPath}/resources/pharmacist/notice_view.html" class="notice_list">
                                <span class="notice_list_title">약사 공지사항 제목</span>
                                <span class="notice_list_date">2025.07.25</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/resources/pharmacist/notice_view.html" class="notice_list">
                                <span class="notice_list_title">약사 공지사항 제목</span>
                                <span class="notice_list_date">2025.07.25</span>
                            </a>
                            <a href="${pageContext.request.contextPath}/resources/pharmacist/notice_view.html" class="notice_list">
                                <span class="notice_list_title">약사 공지사항 제목</span>
                                <span class="notice_list_date">2025.07.25</span>
                            </a>
                        </span>
                        <span class="sub_pagination_wrap">
                            <span class="sub_pagination_inner">
                                <!-- <span class="sub_page_prev"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/prev.svg" alt="이전"></span>
                                <span class="sub_page sub_page_on">1</span>
                                <span class="sub_page">2</span>
                                <span class="sub_page">3</span>
                                <span class="sub_page">4</span>
                                <span class="sub_page">5</span>
                                <span class="sub_page_next"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/next.svg" alt="다음"></span> -->
                            </span>
                        </span>                        
                    </span>
                </span>
            </span>
        </span>
    </span>

    
</body>


<script>
    
    $(".sub_page").click(function(){
        $(".sub_page").removeClass("sub_page_on");
        $(this).addClass("sub_page_on");
    });

    fetch("/pharmacist/notice/noticeData", {
        method : "GET"
    }).then((res) => {
        return res.json();
    }).then((result) => {
        if(result.dataList.length > 0){
            let html = ``;

            for(let i=0; i<result.dataList.length; i++){
                html += `
                    <a href="${pageContext.request.contextPath}/pharmacist/notice/noticeDetail?bbsNo=`+ result.dataList[i].bbsNo +`" class="notice_list">
                        <span class="notice_list_title">`+ result.dataList[i].bbsSj +`</span>
                        <span class="notice_list_date">`+result.dataList[i].bbsWritngDt+`</span>
                    </a>
                `;
            }
            document.querySelector(".notice_list_wrap").innerHTML = html;
            document.querySelector(".sub_pagination_inner").innerHTML = result.pagingPharmHTML;
        }else{
            document.querySelector(".notice_list_wrap").innerHTML = `
                        <a class="notice_list">
                            <span class="notice_list_title">작성된 공지사항이 없습니다.</span>
                            <span class="notice_list_date"></span>
                        </a>`;
        }
    });


</script>

</html>