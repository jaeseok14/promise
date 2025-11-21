<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>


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
                <!-- 상태에 따라 약품추가/약품수정 -->
                <span class="section_title">
                    <span>건강기능식품 관리</span>
                    <span class="section_arrow"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/section_arrow.svg" alt="경로"></span>
                    <span>${prduct.prductNm }</span>
                </span> 
                <span class="section_btn_wrap">
                    <button type="submit" class="add_btn">약품 저장</button>
                </span>
            </span>
            
             <!-- 등록용 form -->
             <form id="listForm" action="${pageContext.request.contextPath}/admin/foodList.do" method="post" enctype="multipart/form-data">
            <input type="hidden" name="sclasNo" id="sclasNoEle"/>
            <sec:csrfInput/>
            
            <!-- 약품이미지 / 약품번호 / 제조사 / 분류 / 타입 / 약품명 / 판매가 / 도매가:최소주문 / 재고 / 판매여부 / 등록일 -->
            <span class="section_info_wrap">
                <span class="drug_info_wrap">
                    <span class="info_top_wrap">
                    	<span class="info_img_wrap">
					    <span class="input_con_name">이미지 등록</span>
					
					    <span class="drug_info_img_wrap">
					        <!-- 첫 번째 이미지 -->
					        <span class="drug_info_img">
					            <span class="drug_info_img_default">
					            <img class="formImg" src="./img/icon/upload.svg" alt="이미지 등록">
					            </span>
<!-- 					            <input type="file" class="img_upload"> -->
					            <span class="drug_info_img_del">
					                <img src="${pageContext.request.contextPath }/resources/admin/img/icon/close.svg" alt="닫기">
					            </span>
					        </span>
					
					        <!-- 두 번째 이미지 -->
					        <span class="drug_info_img">
					            <span class="drug_info_img_default">
					            <img class="formImg" src="./img/icon/upload.svg" alt="이미지 등록">
					            </span>
<!-- 					            <input type="file" class="img_upload"> -->
					            <span class="drug_info_img_del">
					                <img src="${pageContext.request.contextPath }/resources/admin/img/icon/close.svg" alt="닫기">
					            </span>
					        </span>
					
					        <!-- 세 번째 이미지 -->
					        <span class="drug_info_img">
					            <span class="drug_info_img_default">
					                <img class="formImg" src="./img/icon/upload.svg" alt="이미지 등록">
					            </span>
<!-- 					            <input type="file" class="img_upload"> -->
					            <span class="drug_info_img_del">
					                <img src="${pageContext.request.contextPath }/resources/admin/img/icon/close.svg" alt="닫기">
					            </span>
					        </span>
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
                                    	<c:forEach items="${sclasList }" var="sclas">
	                                        <span class="info_sub_tab " data-sclas-no="${sclas.sclasNo }">${sclas.sclasNm }</span> 
                                    	</c:forEach>
                                    </span>
                                </span>
                            </span>
                            <span class="info_tab_notice">&#8251 해당 식품에 해당하는 타입을 정확히 선택해야 제대로 노출됩니다!</span>
                        </span>
                    </span>



					<!-- 제품 정보 -->
                    <span class="food_container_wrap">
                        <span class="input_container">
                            <span class="input_con">
                                <span class="input_con_name">제조사</span>
                                <span class="input_con_sub"><input type="text"  name="prductMakr" id="prductMakr" placeholder="제조사" value="${prduct.prductMakr}"></span>
                            </span>
                            <span class="input_con">
                                <span class="input_con_name">제품명</span>
                                <span class="input_con_sub"><input type="text" name="prductNm" id="prductNm" placeholder="제품명" value="${prduct.prductNm}"></span>
                            </span>
                            <span class="input_con">
                                <span class="input_con_name">단위</span>
                                <span class="input_con_sub"><input type="text" name="prductUnit" id="prductUnit" placeholder="ex) 개, 알, 박스" value="${prduct.prductUnit}"></span>
                            </span>
                            <span class="input_con">
                                <span class="input_con_half">
                                    <span class="input_con_name">판매가</span>
                                    <span class="input_con_sub"><input type="text" name="prductSlePc" id="prductSlePc" placeholder="금액입력" value="${prduct.prductSlePc}"></span>
                                </span>
                                <span class="input_con_half">
                                    <span class="input_con_name">단가</span>
                                    <span class="input_con_sub"><input type="text" name="prductUntpc" id="prductUntpc"  placeholder="금액입력" value="${prduct.prductUntpc}"></span>
                                </span>
                            </span>
                            <span class="input_con">
                                <span class="input_con_name">재고</span>
                                <span class="input_con_sub"><input type="text" name="htfsInvntryQy" id="htfsInvntryQy"  placeholder="수량입력" value="${prduct.htfsInvntryQy}"></span>
                            </span>
                            <span class="input_con">
                                <span class="input_con_name">키워드</span>
                                <span class="input_con_sub"><input type="text" name="kwrdCn" id="kwrdCn" placeholder="( , )로 구분" value="${prduct.kwrdCn}"></span>
                            </span>
                        </span>
                        <span class="input_text_container">
                            <span class="input_text_con" style="width: 100%; margin-bottom: 0;">
                                <span class="input_con_name">제품 간편설명(200자 내외)</span>
                                <span class="input_text_sub">
                                    <textarea placeholder="내용을 입력해주세요" name="htfsDc" id="htfsDc" style="height: 180px;"> <c:out value="${prduct.htfsDc}" /></textarea>
                                </span>
                            </span>
                        </span>                        
                    </span>
                    <span class="food_container_wrap">
                        <span class="food_img_wrap">
                            <span class="food_img_upload_wrap">
                                <span class="food_img_upload_name">상세페이지 이미지 등록</span>
                                <span class="food_img_upload_box">
                                    <span class="food_img_upload_input"><input type="text" id="fileNames" placeholder="파일명" ></span>
                                    <span class="food_img_upload_btn">파일검색<input type="file" name="fileList" id="fileList" multiple="multiple"></span>
                                    <textarea id="boContent" name="detailImagePath" class="form-control" rows="14">${prduct.detailImagePath}</textarea>
                                </span>
                            </span>
                        </span>
                    </span>
                </span>
            </span>
         </form>   
        </span>
    </span>

    
    <span class="zone_popup_del del_popup">
        <span class="zone_popup_del_text">정말 삭제하시겠습니까?</span>
        <span class="zone_popup_del_btn_wrap">
            <span class="zone_popup_del_btn">아니요</span>
            <span class="zone_popup_del_btn confirm">예</span>
        </span>
    </span>


</body>
<script type="text/javascript">
CKEDITOR.replace("boContent", {
    filebrowserUploadUrl: '${pageContext.request.contextPath}/imageUpload.do',
   

});
CKEDITOR.config.height = "600px";

$(function(){
	let sclasNoEle = $("#sclasNoEle");
	let infoSubTab = $(".info_sub_tab");
	let fileList = $("#fileList");
	let fileNames = $("#fileNames");
	
	$(".drug_info_img").hide();
	
	// 
	infoSubTab.on("click", function(){
		let sclasNo = $(this).data("sclasNo");
		infoSubTab.map(function(i,v){
			$(v).removeClass("info_sub_tab_on");
		});
		$(this).addClass("info_sub_tab_on");
		sclasNoEle.val(sclasNo);
	});
	

	// 파일 선택으로 가져온 파일을 이용한 썸네일 이미지 뿌리기
	fileList.on("change", function(e){
		let files = e.target.files;
		let formImg = $(".formImg");
		let drug_info_img = $(".drug_info_img");
		console.log(files);
		
		// 일괄 초기화
		formImg.attr("src", "");
		$(".drug_info_img").hide();

		let fNames = "";
		for(let i = 0; i < files.length; i++){
			let file = files[i];
			fNames += file.name;
			if((i+1) < files.length){	//1 2 < 3   1 < 2
				fNames += ", ";
			}
			if (!file || !file.type.startsWith("image/")){
				alert("이미지를 선택해주세요!");
				return false;
			} 
			const reader = new FileReader();
		    reader.onload = function (event) {
		    	formImg.eq(i).attr("src", event.target.result); // 썸네일 표시
		    	formImg.eq(i).css("opacity", 1);
		    	drug_info_img.eq(i).show();
		    };
	
		    reader.readAsDataURL(file);
		}
    	fileNames.val(fNames);
	});
	
	
	  $(".add_btn").click(function() {
		  let prductMakr = $("#prductMakr").val();
		  let prductNm = $("#prductNm").val();
		  let prductUnit = $("#prductUnit").val();
		  let prductSlePc = $("#prductSlePc").val();
		  let prductUntpc = $("#prductUntpc").val();
		  let htfsInvntryQy = $("#htfsInvntryQy").val();
		  let kwrdCn = $("#kwrdCn").val();
		  let htfsDc = $("#htfsDc").val();
		  let sclasNo = $("#sclasNo").val();
		  let detailImagePath = $("#detailImagePath").val();
		  if(prductMakr ==null || prductMakr ==""){
				sweetAlert("error", "제조사 입력해");
				$("#prductMakr").focus();
				return false;
			}
			
		   if(prductNm ==null || prductNm ==""){
				sweetAlert("error", "제품명 입력해");
				$("#prductNm").focus();
				return false;
			}
			
		   if(prductUnit ==null || prductUnit ==""){
				sweetAlert("error", "단위 입력해");
				$("#prductUnit").focus();
				return false;
			}
			
		   if(prductSlePc ==null || prductSlePc ==""){
				sweetAlert("error", "판매가 입력해");
				$("#prductSlePc").focus();
				return false;
			}

			
		   if(prductUntpc ==null || prductUntpc ==""){
				sweetAlert("error", "단가 입력해");
				$("#prductUntpc").focus();
				return false;
			}

		   if(htfsInvntryQy ==null || htfsInvntryQy ==""){
				sweetAlert("error", "재고 입력해");
				$("#htfsInvntryQy").focus();
				return false;
			}
			
		   if(kwrdCn ==null || kwrdCn ==""){
				sweetAlert("error", "키워드 입력해");
				$("#kwrdCn").focus();
				return false;
			}

			
		   if(htfsDc ==null || htfsDc ==""){
				sweetAlert("error", "제품 설명 입력해");
				$("#htfsDc").focus();
				return false;
			}

			if($(this).val()=="수정"){
				noticeForm.attr("action", "/notice/update.do");
			}
		 	$("#listForm").submit();
	  });


	//판매 여부 토글 버튼 클릭 이벤트
	
    $(".toggle_btn").on("click", function () {
        $(this).toggleClass("toggle_btn_on");
        
        const selectedValue = $(this).data("value");
        $("#sclasNo").val(selectedValue);
    });

    // 삭제 버튼 클릭 이벤트
	$(".del_btn").click(function(){
	    $(".del_popup").show();
	});
	
	// 팝업 버튼 클릭 이벤트
	$(".zone_popup_del_btn").click(function(){
	    $(".del_popup").hide();
	});
	
    // 삭제 확인 버튼 클릭 이벤트 (새로 추가된 부분)
    $(".zone_popup_del_btn.confirm").on("click", function() {
        // 제품 번호를 가져옴
        const productNo = $(".drug_info_code").text().split(":")[1].trim();

        // 삭제 요청을 보낼 API 엔드포인트 URL (예시)
        const deleteUrl = `/api/deleteProduct/${productNo}`;

        // fetch API를 사용하여 DELETE 요청을 보냄
        fetch(deleteUrl, {
            method: 'DELETE',
            headers: {
                'Content-Type': 'application/json'
            }
        })
        .then(response => {
            if (response.ok) {
                // 삭제 성공 시 팝업 숨기고 성공 메시지 표시
                alert('제품이 성공적으로 삭제되었습니다.');
                window.location.href = '/product-list'; // 목록 페이지로 이동
            } else {
                // 삭제 실패 시 에러 메시지 표시
                alert('제품 삭제에 실패했습니다. 다시 시도해 주세요.');
            }
        })
        .catch(error => {
            // 네트워크 오류 등 예외 처리
            console.error('Error:', error);
            alert('삭제 중 오류가 발생했습니다.');
        });
        
        $(".del_popup").hide(); // 팝업 닫기
    });
	
	
  // 이미지 삭제 시 기본 이미지로 초기화
  $(".drug_info_img_del").on("click", function () {
    const $wrap = $(this).closest(".drug_info_img");
    const $imgTag = $wrap.find(".drug_info_img_default img");
    const $input = $wrap.find(".img_upload");
    const prductNo = $(".drug_info_img_del").text().split(":")[1].trim();
    
    $.ajax({
        url: `/api/deleteProduct/${productNo}`, // 🔄 실제 API 주소로 수정
        method: "DELETE",
        success: function () {
            alert("삭제되었습니다.");
            window.location.href = "/admin/foodList";
        },
        error: function () {
            alert("삭제 실패. 다시 시도해주세요.");
        }
    });

    $(".del_popup").hide();


    // 이미지 초기화
    $imgTag.attr("src", "${pageContext.request.contextPath}/resources/admin/img/icon/upload.svg");
    $(this).hide(); // 삭제 버튼 숨기기

    // input[type="file"] 초기화 (같은 이미지 다시 올리기 위함)
    $input.val("");
  });
});

</script>


</html>