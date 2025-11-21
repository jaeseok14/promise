<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>

<%
    // 현재 요청 URI 가져오기 (예: /context/admin/food/.do)
    String requestURI = request.getRequestURI();
    // 마지막 슬래시 이후 경로 제이 (예: /context/admin/food)
    String basePath = requestURI.replaceAll("/[^/]*$", "");
%>

<!DOCTYPE html>
<html>

    <%@include file="/WEB-INF/views/adminModule/head.jsp" %>
<body>

    <span class="wrap">
        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>

        <span class="section_wrap">
            <span class="section_title_wrap">
                <span class="section_title">
                    <span>건강기능식품 관리</span>
                    <span class="section_arrow">
                        <img src="${pageContext.request.contextPath}/resources/admin/img/icon/section_arrow.svg" alt="경로">
                    </span>
                    <span>${prduct.prductNm }</span>
                </span> 
                <span class="section_btn_wrap">
                    <button type="button" class="del_btn">삭제</button>
                    <button type="button" class="add_btn">약품 수정</button>
                </span>
            </span>
            
            <form id="updateForm" action="${pageContext.request.contextPath}/admin/food/update.do" method="post" enctype="multipart/form-data">
                <sec:csrfInput/>
     
                <input type="hidden" name="prductNo" id="deletePrductNo" value="${prduct.prductNo}">
                <input type="hidden" name="prductSttus" id="prductSttus" value="${prduct.prductSttus}">
                <input type="hidden" name="fileGroupNo" value="${prduct.fileGroupNo}" />
                <input type="hidden" name="_csrf" value="${_csrf.token}">
                <!-- 다른 입력 필드들은 form 외부에 있으면 폼 전송에 포함 안될 수 있으니 주의 -->
             
            <span class="section_info_wrap">
                <span class="drug_info_wrap">
                    <span class="drug_info_top">
                        <span class="drug_info_code">제품번호 : ${prduct.prductNo}</span>
                        <span class="section_toggle_wrap">
                            <span class="section_toggle_name">판매여부</span>
                            <span class="section_toggle">                        
                                <span class="toggle_btn <c:if test='${prduct.prductSttus == "1"}'>toggle_btn_on</c:if>">
                                    <span class="toggle_circle"></span>
                                </span>
                            </span>
                        </span>
                        
                        <span class="drug_info_date">수정일 : 2025년 7월 25일 </span>
                    </span>

                    <span class="info_top_wrap">

                        <span class="info_img_wrap">
                            <span class="input_con_name">이미지 등록</span>
                            <span class="durg_info_img_wrap">
                                <c:forEach items="${prduct.attachFiles}" var="attach" >
                                    <span class="drug_info_img">
                                        <span class="drug_info_img_default">
                                           <img src="/upload${fn:substringAfter(attach.fileSavePath, 'attachfile')}"  alt="이미지 등록" form="updateForm">
                                        </span>
                                        
										
                                        <span class="drug_info_img_del">
                                            <img src="${pageContext.request.contextPath}/resources/admin/img/icon/close.svg" alt="닫기">
                                        </span>
                                    </span>
                                </c:forEach>
                            </span>
                        </span>
                        
                        <span class="info_tab_wrap">
                            <span class="info_main_tab_wrap">
                                <span class="input_con_name">분류</span>
                                <span class="info_main_tab_inner">
                                    <span class="info_main_tab info_main_tab_on">건강기능식품</span>
                                </span>
                            </span>

                            <span class="info_sub_tab_wrap">
                                <span class="input_con_name margin_none">타입</span>
                                <span class="info_sub_tab_container">
                                    <span class="info_sub_tab_con" style="display: inline-block;">
                                        <span class="info_sub_tab" data-value="면역력 증진">면역력 증진</span>
                                        <span class="info_sub_tab" data-value="피로 회복">피로 회복</span>
                                        <span class="info_sub_tab" data-value="기억력 개선">기억력 개선</span>
                                        <span class="info_sub_tab" data-value="눈 건강">눈 건강</span>
                                        <span class="info_sub_tab" data-value="피부 건강">피부 건강</span>
                                        <span class="info_sub_tab" data-value="장 건강">장 건강</span>
                                        <span class="info_sub_tab" data-value="혈행 개선">혈행 개선</span>
                                        <span class="info_sub_tab" data-value="뼈·관절 건강">뼈·관절 건강</span>
                                        <span class="info_sub_tab" data-value="여성 건강">여성 건강</span>
                                        <span class="info_sub_tab" data-value="남성 건강">남성 건강</span>
                                        <span class="info_sub_tab" data-value="체지방 감소">체지방 감소</span>
                                    </span>
                                </span>
                            </span>
                            <span class="info_tab_notice">&#8251 해당 식품에 해당하는 타입을 정확히 선택해야 제대로 노출됩니다!</span>
                        </span>
                    </span>

                    <span class="food_container_wrap">
                        <span class="input_container">
                            <span class="input_con">
                                <span class="input_con_name">제조사</span>
                                <span class="input_con_sub">
                                    <input type="text" name="prductMakr" placeholder="제조사" value="${prduct.prductMakr}" form="updateForm">
                                </span>
                            </span>
                            <span class="input_con">
                                <span class="input_con_name">제품명</span>
                                <span class="input_con_sub">
                                    <input type="text" name="prductNm" placeholder="제품명" value="${prduct.prductNm}" form="updateForm">
                                </span>
                            </span>
                            <span class="input_con">
                                <span class="input_con_name">단위</span>
                                <span class="input_con_sub">
                                    <input type="text" name="prductUnit" placeholder="ex) 개, 알, 박스" value="${prduct.prductUnit}" form="updateForm">
                                </span>
                            </span>
                            <span class="input_con">
                                <span class="input_con_half">
                                    <span class="input_con_name">판매가</span>
                                    <span class="input_con_sub">
                                        <input type="text" name="prductSlePc" placeholder="금액입력" value="${prduct.prductSlePc}" form="updateForm">
                                    </span>
                                </span>
                                <span class="input_con_half">
                                    <span class="input_con_name">단가</span>
                                    <span class="input_con_sub">
                                        <input type="text" name="prductUntpc" placeholder="금액입력" value="${prduct.prductUntpc}" form="updateForm">
                                    </span>
                                </span>
                            </span>
                            <span class="input_con">
                                <span class="input_con_name">재고</span>
                                <span class="input_con_sub">
                                    <input type="text" name="htfsInvntryQy" placeholder="수량입력" value="${prduct.htfsInvntryQy}" form="updateForm">
                                </span>
                            </span>
                            <span class="input_con">
                                <span class="input_con_name">키워드</span>
                                <span class="input_con_sub">
                                    <input type="text" name="kwrdCn" placeholder="( , )로 구분" value="${prduct.kwrdCn}" form="updateForm">
                                </span>
                            </span>
                        </span>
                        <span class="input_text_container">
                            <span class="input_text_con" style="width: 100%; margin-bottom: 0;">
                                <span class="input_con_name">제품 간편설명(200자 내외)</span>
                                <span class="input_text_sub">
                                    <textarea placeholder="내용을 입력해주세요" name="htfsDc" style="height: 180px;" form="updateForm"><c:out value="${prduct.htfsDc}" /></textarea>
                                </span>
                            </span>
                        </span>                        
                    </span>

                    <span class="food_container_wrap">
                        <span class="food_img_wrap">
                            <span class="food_img_upload_wrap">
                                <span class="food_img_upload_name">상세페이지 이미지 등록</span>
                                <span class="food_img_upload_box">
                                    <span class="food_img_upload_input"><input type="text" placeholder="파일명" readonly ="updateForm"></span>
                                    <span class="food_img_upload_btn">파일검색<input type="file" form="updateForm"></span>
				                                   
                                    <input type="hidden" name="selectedTypes" id="selectedTypes" form="updateForm" >
                                </span>
                            </span>
                            <span class="food_img">
                            	<textarea rows="10" cols="20" name="detailImagePath" id="detailImagePath">${prduct.detailImagePath}</textarea>
                            </span>
                        </span>
                    </span>
                </span>
            </span>
            </form>
        </span>
    </span>

    <span class="zone_popup_del del_popup" style="display:none;">
        <span class="zone_popup_del_text">정말 삭제하시겠습니까?</span>
        <span class="zone_popup_del_btn_wrap">
            <span class="zone_popup_del_btn">아니요</span>
            <span class="zone_popup_del_btn confirm">예</span>
        </span>
    </span>

</body>
<script type="text/javascript">
CKEDITOR.replace("detailImagePath", {
	filebrowserUploadUrl : '${pageContext.request.contextPath}/imageUpload.do?${_csrf.parameterName}=${_csrf.token}'
});
CKEDITOR.config.height = "600px";

    const basePath = "<%= basePath %>";

    // 판매 여부 토글 버튼 클릭 이벤트
    $(".toggle_btn").on("click", function () {
        $(this).toggleClass("toggle_btn_on");
        const isOn = $(this).hasClass("toggle_btn_on");
        // 예: 폼의 prductSttus 값 변경
        $("#prductSttus").val(isOn ? "판매" : "0");
    });

    // 저장 버튼 클릭 시 타입들 폼에 넣고 전송
    $(".add_btn").click(function () {
        const selectedTypes = [];
        $(".info_sub_tab_on").each(function () {
            selectedTypes.push($(this).data("value"));
        });
        $("#selectedTypes").val(selectedTypes.join(","));
        $("#updateForm").submit();
    });

    // 초기 타입 선택 처리
    const savedTypes = [<c:forEach var="item" items="${selectedTypes}" varStatus="status">
        "<c:out value='${item}'/>"<c:if test="${!status.last}">,</c:if>
    </c:forEach>];

    $(".info_sub_tab").each(function () {
        const val = $(this).data("value");
        if (savedTypes.includes(val)) {
            $(this).addClass("info_sub_tab_on");
        }
    });

    // 삭제 버튼 클릭 시 팝업 띄우기
    $(".del_btn").click(function () {
        $(".del_popup").show();
    });
    
    const contextPath = "${pageContext.request.contextPath}";

    // 삭제 팝업 버튼 처리
    $(".zone_popup_del_btn").click(function () {
        if ($(this).hasClass("confirm")) {
            // 삭제 확인 시 폼 생성 후 제출
            const prductNo = $(".drug_info_code").text().split(":")[1].trim();

            const form = $('<form>', {
                method: 'POST',
                action: `${contextPath}/admin/food/delete/${prductNo}`
            }).append($('<input>', {
                type: 'hidden',
                name: 'prductNo',
                value: prductNo
            })).append($('<input>', {
                type: 'hidden',
                name: '${_csrf.parameterName}',
                value: '${_csrf.token}'
            }));

            $('body').append(form);
            form.submit();
        } else {
            $(".del_popup").hide();
        }
    });

    // 이미지 업로드 썸네일 처리
    $(".img_upload").on("change", function (e) {
        const input = this;
        const file = input.files[0];
        if (!file || !file.type.startsWith("image/")) return;

        const reader = new FileReader();
        reader.onload = function (event) {
            const $wrap = $(input).closest(".drug_info_img");
            const $imgTag = $wrap.find(".drug_info_img_default img");
            const $deleteBtn = $wrap.find(".drug_info_img_del");

            $imgTag.attr("src", event.target.result);
            $imgTag.css("opacity", 1);
            $deleteBtn.show();
        };
        reader.readAsDataURL(file);
    });

    // 이미지 삭제 시 기본 이미지로 초기화
    $(".drug_info_img_del").on("click", function () {
        const $wrap = $(this).closest(".drug_info_img");
        const $imgTag = $wrap.find(".drug_info_img_default img");
        const $input = $wrap.find(".img_upload");

        $imgTag.attr("src", "${pageContext.request.contextPath}/resources/admin/img/icon/upload.svg");
        $(this).hide();
        $input.val("");
    });

    // 탭 클릭 이벤트
    $(".info_main_tab1").click(function () {
        $(".info_main_tab").removeClass("info_main_tab_on");
        $(this).addClass("info_main_tab_on");
        $(".info_sub_tab_con").hide();
        $(".info_sub_tab_con1").show();
    });

    $(".info_main_tab2").click(function () {
        $(".info_main_tab").removeClass("info_main_tab_on");
        $(this).addClass("info_main_tab_on");
        $(".info_sub_tab_con").hide();
        $(".info_sub_tab_con2").show();
    });

    $(".info_sub_tab").click(function () {
        $(".info_sub_tab").removeClass("info_sub_tab_on");
        $(this).addClass("info_sub_tab_on");
    });
    
    $(function(){
		let html = `${prduct.detailImagePath}`;
		let editorHtml = $(html);
		console.log(editorHtml.find("img").css("width", "100%"));
		console.log(editorHtml.innerHTML);
		let result = "<p>"+editorHtml[0].innerHTML+"</p>";
		CKEDITOR.instances.detailImagePath.setData(result);
    });
</script>

</html>