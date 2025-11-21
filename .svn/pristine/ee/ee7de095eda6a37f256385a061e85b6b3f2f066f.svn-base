<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://www.springframework.org/security/tags" prefix="sec"%>
    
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
                        <span class="sub_title">1:1 문의하기</span>
                    </span>
                    
                    <form action="/pharmacist/inquiryWrite" method="post" enctype="multipart/form-data">
					<sec:csrfInput/>
						                    
                    <span class="inquiry_section">
                        <span class="inquiry_wrtie_container">
                            <span class="inquiry_wrtie_con">
                                <span class="inquiry_wrtie_name">제목</span>
                                <span class="inquiry_wrtie_input"><input type="text" placeholder="제목을 입력해주세요" name="bbsSj"></span>
                            </span>
                            <span class="inquiry_wrtie_con">
                                <span class="inquiry_wrtie_name">내용</span>
                                <span class="inquiry_wrtie_textarea"><textarea placeholder="내용을 입력해주세요"  name="bbsCn"></textarea></span>
                            </span>
                            <span class="inquiry_wrtie_img">
                                <span class="file_name" id="fileName">파일명</span>
                                <label for="fileInput" class="file_btn">파일선택</label>
                                <input type="file" id="fileInput" name="upload">
                            </span>
                        </span>
                        <span class="inquiry_wrtie" onclick="this.closest('form').requestSubmit()">문의하기</span>  
                    </span>
                    </form>
                    
                    
                </span>
            </span>
        </span>
    </span>

    
</body>


<script>
const fileInput = document.getElementById("fileInput");
const fileName = document.getElementById("fileName");

fileInput.addEventListener("change", () => {
  if (fileInput.files.length > 0) {
    fileName.textContent = fileInput.files[0].name; // 선택한 파일명 표시
  } else {
    fileName.textContent = "선택된 파일 없음";
  }
});
</script>

</html>