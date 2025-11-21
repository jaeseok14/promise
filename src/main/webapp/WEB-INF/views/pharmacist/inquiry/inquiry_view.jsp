<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c" %>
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
                        <span class="sub_title">1:1 문의</span>
                    </span>
                    <span class="inquiry_section">
                        <span class="inquiry_view_wrap">
                            <span class="inquiry_view_title"> ${inquiryVO.bbsSj}</span>
                            <span class="inquiry_view_sub"> ${inquiryVO.bbsCn}</span>
                            <span class="inquiry_view_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/file.svg" alt="이미지">${empty inquiryVO.fileSavePath ? '파일 없음' : inquiryVO.fileSavePath}</span>

							<c:if test="${not empty inquiryVO.answerWrter}">
		                            <span class="inquiry_view_answer">
		                                <span class="inquiry_view_answer_top">
		                                    <span class="inquiry_view_answer_name">${inquiryVO.userNm}</span>
		                                    <span class="inquiry_view_answer_date">${inquiryVO.answerWritngDt }</span>
		                                </span>
		                                <span class="inquiry_view_answer_sub">${inquiryVO.answerCn}</span>
		                            </span>
							</c:if>                            
                            
                        </span>
                        <a href="/pharmacist/inquiry" class="inquiry_list_btn">목록으로</a>  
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
</script>

</html>