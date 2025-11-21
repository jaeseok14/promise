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
            <span class="point_wrap">
                <span class="point_inner">
                    <span class="point_top">
                        <span class="sub_title">공지사항</span>
                    </span>
                    <span class="inquiry_section">
                        <span class="inquiry_view_wrap">
                            <span class="inquiry_view_title">약사 공지사항 제목</span>
                            <span class="inquiry_view_sub">약사 공지사항 내용</span>
                        </span>
                        <a href="${pageContext.request.contextPath}/pharmacist/notice" class="inquiry_list_btn">목록으로</a>  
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

    let bbsNo = "${bbsNo}";
    if(bbsNo != null && bbsNo != ""){
        fetch("/pharmacist/notice/noticeDetailData?bbsNo=" + bbsNo,{
            method : "GET"
        }).then((res) => {
            return res.json();
        }).then((result) => {
            let html = `
                <span class="inquiry_view_title">`+result.bbsSj+`</span>
                <span class="inquiry_view_sub">`+result.bbsCn+`</span>
            `

            document.querySelector(".inquiry_view_wrap").innerHTML = html;
        });
    }
</script>

</html>