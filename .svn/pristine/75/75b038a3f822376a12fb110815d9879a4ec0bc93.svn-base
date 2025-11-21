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
                <!-- 상태에 따라 약품추가/약품수정 -->
                <span class="section_title">의약품 추가</span> 
                <span class="section_btn_wrap">
                    <button type="button" class="del_btn">삭제</button>
                    <button type="button" class="add_btn" id="addBtn">약품 저장</button>
                </span>
            </span>
            
            <!-- 약품이미지 / 약품번호 / 제조사 / 분류 / 타입 / 약품명 / 판매가 / 도매가:최소주문 / 재고 / 판매여부 / 등록일 -->
            <span class="section_info_wrap">
                <span class="drug_info_wrap">
                    <span class="drug_info_top">
                        <span class="drug_info_code"></span>
                        <span class="section_toggle_wrap">
                            <span class="section_toggle_name">판매여부</span>
                            <span class="section_toggle">                        
                                <span class="toggle_btn" id="prductSttus">
                                    <span class="toggle_circle"></span>
                                </span>
                            </span>
                        </span>
                        <!-- 수정이 진행된 약품이라면 '수정일'로 -->
                        <span class="drug_info_date" id="prductRegistDt">등록일 : 2025년 7월 25일 </span>
                    </span>

                    <span class="info_top_wrap">

                        <span class="info_img_wrap">
                            <span class="input_con_name">이미지 등록</span>
                            <span class="durg_info_img_wrap">
                                <span class="drug_info_img">
                                    <span class="drug_info_img_default"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/upload.svg" alt="이미지 등록" id="img1"></span>
                                    <input type="file" class="img_upload" id="img_upload1">
                                    <span class="drug_info_img_del" id="drug_info_img_del1"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/close.svg" alt="닫기"></span>
                                </span>
                                <span class="drug_info_img">
                                    <span class="drug_info_img_default"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/upload.svg" alt="이미지 등록" id="img2"></span>
                                    <input type="file" class="img_upload" id="img_upload2">
                                    <span class="drug_info_img_del" id="drug_info_img_del2"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/close.svg" alt="닫기"></span>
                                </span>
                                <span class="drug_info_img">
                                    <span class="drug_info_img_default"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/upload.svg" alt="이미지 등록" id="img3"></span>
                                    <input type="file" class="img_upload" id="img_upload3">
                                    <span class="drug_info_img_del" id="drug_info_img_del3"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/close.svg" alt="닫기" ></span>
                                </span>
                            </span>
                        </span>
                        
                        <span class="info_tab_wrap">
                            <span class="info_main_tab_wrap">
                                <span class="input_con_name">분류</span>
                                <span class="info_main_tab_inner" id="cateArea">
                                    <span class="info_main_tab info_main_tab1" data-mlsfc-no="1">일반의약품</span>
                                    <span class="info_main_tab info_main_tab2" data-mlsfc-no="2">전문의약품</span>
                                </span>
                            </span>

                            <span class="info_sub_tab_wrap">
                                <span class="input_con_name margin_none">타입</span>
                                <span class="info_sub_tab_container">
                                    <span class="info_sub_tab_con info_sub_tab_con1">
                                    </span> 
                                </span>
                            </span>
                            <span class="info_tab_notice">&#8251 해당 약품에 해당하는 타입을 정확히 선택해야 제대로 노출됩니다!</span>
                        </span>
                    </span>

                    <span class="input_container">
                        <span class="input_con">
                            <span class="input_con_name">약품번호</span>
                            <span class="input_con_sub"><input type="text" placeholder="약품번호" id="mdcinSn"></span>
                        </span>
                        <span class="input_con">
                            <span class="input_con_name">제조사</span>
                            <span class="input_con_sub"><input type="text" placeholder="제조사" id="prductMakr"></span>
                        </span>
                        <span class="input_con">
                            <span class="input_con_name">약품명</span>
                            <span class="input_con_sub"><input type="text" placeholder="약품명" id="prductNm"></span>
                        </span>
                        <span class="input_con">
                            <span class="input_con_name">규격</span>
                            <span class="input_con_sub"><input type="text" placeholder="ex) mg" id="prductStndrd"></span>
                        </span>
                        <span class="input_con">
                            <span class="input_con_name">단위</span>
                            <span class="input_con_sub"><input type="text" placeholder="ex) 알, 박스" id="prductUnit"></span>
                        </span>
                        <span class="input_con">
                            <span class="input_con_name">단가</span>
                            <span class="input_con_sub"><input type="text" placeholder="금액입력" id="prductUntpc"></span>
                        </span>
                        <span class="input_con">
                            <span class="input_con_name">판매가</span>
                            <span class="input_con_sub"><input type="text" placeholder="금액입력" id="prductSlePc"></span>
                        </span>
                        <!-- <span class="input_con">
                            <span class="input_con_name">키워드</span>
                            <span class="input_con_sub"><input type="text" placeholder="( , )로 구분" id="kwrdCn"></span>
                        </span> -->
                    </span>
                    <span class="input_text_container">
                        <span class="input_text_con">
                            <span class="input_con_name">복용 방법</span>
                            <span class="input_text_sub">
                                <textarea placeholder="내용을 입력해주세요" id="takngMth"></textarea>
                            </span>
                        </span>
                        <span class="input_text_con">
                            <span class="input_con_name">성분</span>
                            <span class="input_text_sub">
                                <textarea placeholder="내용을 입력해주세요" id="mdcinIrdnt"></textarea>
                            </span>
                        </span>
                        <span class="input_text_con">
                            <span class="input_con_name">효능</span>
                            <span class="input_text_sub">
                                <textarea placeholder="내용을 입력해주세요" id="prductEfcyCn"></textarea>
                            </span>
                        </span>
                        <span class="input_text_con">
                            <span class="input_con_name">부작용 및 주의사항</span>
                            <span class="input_text_sub">
                                <textarea placeholder="내용을 입력해주세요" id="prductSdefctAtpnCn"></textarea>
                            </span>
                        </span>
                    </span>
                </span>
            </span>
        </span>


    </span>

    
    <span class="zone_popup_del del_popup">
        <span class="zone_popup_del_text">정말 삭제하시겠습니까?</span>
        <span class="zone_popup_del_btn_wrap">
            <span class="zone_popup_del_btn">아니요</span>
            <span class="zone_popup_del_btn">예</span>
        </span>
    </span>


</body>
<script>

$(".del_btn").click(function(){
    $(".del_popup").show();
});
$(".zone_popup_del_btn").click(function(){
    $(".del_popup").hide();
    let delBtnCn = $(this).text();
    console.log(delBtnCn);

    if(delBtnCn == '아니요'){
        return;
    }

    if(delBtnCn == '예'){
        console.log("삭제시작");
        let mdcinSn = $("#mdcinSn").val();
        console.log(mdcinSn);

        $.ajax({
            url : "/admin/drugDelete/" + mdcinSn,
            method : "POST",
            dataType : "json",
            headers : {"${_csrf.headerName}" : "${_csrf.token}"},
            success : function(result){
                if(result.status == 'OK'){
                    alert("의약품 삭제를 완료했습니다.");
                    location.href = "/admin/drugList";
                }
            },
            error : function(){

            }
        });

    }

});



$(document).ready(function () {
    const mdcinNo = "${mdcinSn}";
    const prductRegistDt = $("#prductRegistDt");
    const mdcinSn = $("#mdcinSn");
    const prductMakr = $("#prductMakr");
    const prductNm = $("#prductNm");
    const prductStndrd = $("#prductStndrd");
    const prductUnit = $("#prductUnit");
    const prductUntpc = $("#prductUntpc");
    const prductSlePc = $("#prductSlePc");
    const kwrdCn = $("#kwrdCn");
    const takngMth = $("#takngMth");
    const mdcinIrdnt = $("#mdcinIrdnt");
    const prductEfcyCn = $("#prductEfcyCn");
    const prductSdefctAtpnCn = $("#prductSdefctAtpnCn");
    const prductSttus = $("#prductSttus");
    
    const info_main_tab1 = $(".info_main_tab1");
    const info_main_tab2 = $(".info_main_tab2");
    const info_sub_tab_con1 = $(".info_sub_tab_con1");
    
    let img1 = $("#img1").attr("src");
    let imgDel1 = $("#drug_info_img_del1");

    let img2 = $("#img2").attr("src");
    let imgDel2 = $("#drug_info_img_del2");
    
    let img3 = $("#img3").attr("src");
    let imgDel3 = $("#drug_info_img_del3");
    
    if(mdcinNo != null && mdcinNo != ""){
        console.log(mdcinNo);
        $(".add_btn").attr("id", "modifyBtn");
        $(".add_btn").text("약품 수정");
        $(".section_title").text("의약품 수정");


        $.ajax({
            url : "/admin/drugDetail/" + mdcinNo,
            method : "get",
            dataType : "json",
            success : function(result){
                console.log("result.fileNm  : " + result.fileNm);
                if(result.fileNm != null && result.fileNm.length > 0){
                    for(let i=0; i<result.fileNm.length; i++){
                        $("#img" + (i+1)).attr("src", "/admin/displayFile?fileName="+result.fileNm[i]);
                        $("#img" + (i+1)).attr("name", result.fileNoList[i]);
                        $("#drug_info_img_del" + [i+1]).show();
                    }
                }
                if(result.newSttus == 'Y'){
                    prductRegistDt.text("등록일 : " + result.prductRegistDt);
                }else{
                    prductRegistDt.text("수정일 : " + result.prductRegistDt);
                }
                mdcinSn.val(result.mdcinSn);
                mdcinSn.attr("readonly", true);
                prductMakr.val(result.prductMakr);
                prductNm.val(result.prductNm);
                prductStndrd.val(result.prductStndrd);
                prductUnit.val(result.prductUnit);
                prductUntpc.val(result.prductUntpc);
                prductSlePc.val(result.prductSlePc);
                kwrdCn.val(result.kwrdCn);
                takngMth.val(result.takngMth);
                mdcinIrdnt.val(result.mdcinIrdnt);
                prductEfcyCn.val(result.prductEfcyCn);
                prductSdefctAtpnCn.val(result.prductSdefctAtpnCn);
                const sclasNm = result.sclasNm;
                if(result.prductSttus == 'Y'){
                    prductSttus.addClass("toggle_btn_on");
                }
                if(result.mlsfcNo == '1'){
                    info_main_tab1.addClass("info_main_tab_on");
                    let clas = info_main_tab1.data("mlsfc-no");
                    let mdcinSnData = mdcinNo
                    $.ajax({
                        url : "/admin/drugDetailClas/" + clas + "/" + mdcinSnData,
                        method : "get",
                        dataType : "json",
                        // contentType : "application/json;charset=utf-8",
                        success : function (result) {
                            console.log(result);
                            let html = "";
                            $(".info_sub_tab_con1").html('');
                            for(let i=0; i<result.clasList.length; i++){
                            html += `<span class="info_sub_tab">` + result.clasList[i] + `</span>`
                            }
                            $(".info_sub_tab_con1").append(html);
                            const clasList = $(".info_sub_tab");
                            for(let i=0; i<clasList.length; i++){
                                if($(clasList[i]).text() == sclasNm){
                                    $(clasList[i]).addClass("info_sub_tab_on");
                                }
                            }
                            $(".info_sub_tab").click(function(){
            	            $(".info_sub_tab").removeClass("info_sub_tab_on");
            	            $(this).addClass("info_sub_tab_on");
                            });
                        }
                    }); 
                }
                if(result.mlsfcNo == '2'){
                    info_main_tab2.addClass("info_main_tab_on");
                    let clas = info_main_tab2.data("mlsfc-no");
                    $.ajax({
                        url : "/admin/drugDetailClas/" + clas  + "/" + mdcinNo,
                        method : "get",
                        dataType : "json",
                        // contentType : "application/json;charset=utf-8",
                        success : function (result) {
                            console.log(result);
                            let html = "";
                            $(".info_sub_tab_con1").html('');
                            for(let i=0; i<result.length; i++){
                            html += `<span class="info_sub_tab">` + result[i] + `</span>`
                            }
                            $(".info_sub_tab_con1").append(html);
                            const clasList = $(".info_sub_tab");
                            for(let i=0; i<clasList.length; i++){
                                if($(clasList[i]).text() == sclasNm){
                                    $(clasList[i]).addClass("info_sub_tab_on");
                                }
                            }
                            $(".info_sub_tab").click(function(){
            	            $(".info_sub_tab").removeClass("info_sub_tab_on");
            	            $(this).addClass("info_sub_tab_on");
                            });
                        }
                    });
                }

            },
            error : function(){

            }
        });
    }else{
    	$("#prductRegistDt").html("");
        $(".del_btn").css("display", "none");
    }
   

  // 이미지 업로드 시 썸네일로 표시
  $(".img_upload").on("change", function (e) {
    const input = this;
    const file = input.files[0];

    if (!file || !file.type.startsWith("image/")) return;

    const reader = new FileReader();
    reader.onload = function (event) {
      const $wrap = $(input).closest(".drug_info_img");
      const $imgTag = $wrap.find(".drug_info_img_default img");
      const $deleteBtn = $wrap.find(".drug_info_img_del");

      $imgTag.attr("src", event.target.result); // 썸네일 표시
      $imgTag.css("opacity", 1);
      $deleteBtn.show(); // 삭제버튼 보이기
    };

    reader.readAsDataURL(file);
  });

  // 이미지 삭제 시 기본 이미지로 초기화
  $(".drug_info_img_del").on("click", function () {
    const $wrap = $(this).closest(".drug_info_img");
    const $imgTag = $wrap.find(".drug_info_img_default img");
    const $input = $wrap.find(".img_upload");

    // 이미지 초기화
    $imgTag.attr("src", "${pageContext.request.contextPath}/resources/admin/img/icon/upload.svg");
    $(this).hide(); // 삭제 버튼 숨기기

    // input[type="file"] 초기화 (같은 이미지 다시 올리기 위함)
    $input.val("");
  });
  
  // 분류 - 일반의약품 및 전문의약품 버튼 클릭 이벤트
  let cateArea = $("#cateArea");

  cateArea.on("click", "span", function(){
      $(".info_main_tab").removeClass("info_main_tab_on");
      
      let clas = $(this).data("mlsfc-no");

      console.log(clas);
      $(this).addClass("info_main_tab_on");
      
      let mdcinSnData = $("#mdcinSn").val();
		
      let url = "";
      if(mdcinSnData != null && mdcinSnData != ""){
    	  url = "/admin/drugDetailClas/" + clas + "/" + mdcinSnData;
      }else{
    	  url = "/admin/drugDetailClas/" + clas;
      }
      
      $.ajax({
          url : url,
          method : "get",
          dataType : "json",
          // contentType : "application/json;charset=utf-8",
          success : function (result) {
              let html = "";
              $(".info_sub_tab_con1").html('');
              for(let i=0; i<result.clasList.length; i++){
                  html += `<span class="info_sub_tab">` + result.clasList[i] + `</span>`
              }
              $(".info_sub_tab_con1").append(html);

              const list = $(".info_sub_tab");
              for(let i=0; i < list.length; i++){
                if( $(list[i]).text() == result.sclasNm){
                    $(list[i]).addClass("info_sub_tab_on");
                }
              }

              $(".info_sub_tab").click(function(){
            	    $(".info_sub_tab").removeClass("info_sub_tab_on");
            	    $(this).addClass("info_sub_tab_on");
              });
          }
      }); 
  });
  
  $("#addBtn").on("click", function(){
    let formData = new FormData();
    formData.append("clas", $(".info_main_tab_on").data("mlsfc-no"));
    formData.append("mdcinSn", $("#mdcinSn").val());
    formData.append("prductMakr", $("#prductMakr").val());
    formData.append("prductNm", $("#prductNm").val());
    formData.append("prductStndrd", $("#prductStndrd").val());
    formData.append("prductUnit", $("#prductUnit").val());
    formData.append("prductUntpc", $("#prductUntpc").val());
    formData.append("prductSlePc", $("#prductSlePc").val());
    formData.append("kwrdCn", $("#kwrdCn").val());
    formData.append("takngMth", $("#takngMth").val());
    formData.append("mdcinIrdnt", $("#mdcinIrdnt").val());
    formData.append("prductEfcyCn", $("#prductEfcyCn").val());
    formData.append("prductSdefctAtpnCn", $("#prductSdefctAtpnCn").val());
    
 
    let prductSttus = "";
    if($(".toggle_btn").hasClass("toggle_btn_on")){
        prductSttus = "Y";
        formData.append("prductSttus", prductSttus);
    }else{
        prductSttus = "N";
        formData.append("prductSttus", prductSttus);
    }
    
    let sclasNm = "";
    const sclas = $(".info_sub_tab");
    for(let i=0; i<sclas.length; i++){ 	
        let $sclas = $(sclas[i]);
    	if($sclas.hasClass("info_sub_tab_on")){
        	formData.append("sclasNm", $sclas.text());
    	}
    }

    let inputFile = "";
    for(let i=1; i < 4; i++){
        inputFile = $("#img_upload"+i)[0];
        if(inputFile.files.length > 0){
            console.log("file"+i, inputFile.files[0]);
            formData.append("file"+i, inputFile.files[0]);
        }
    }

    console.log([...formData.entries()]);

    $.ajax({
        url : "/admin/drugInsert",
        method : "POST",
        contentType : false,
        processData : false,
        data : formData,
        dataType : "json",
        headers : {"${_csrf.headerName}" : "${_csrf.token}"},
        success : function(result){
            if(result.status == "OK"){
            	alert("신규 제품저장을 완료했습니다.");
                location.href = "/admin/drugList";
            }
        },
        error : function(error, status, thrown){
            console.log(error);
            console.log(status);
            console.log(thrown);
        }

    });
     
  });


  $("#modifyBtn").on("click", function(){
    let formData = new FormData();
    formData.append("clas", $(".info_main_tab_on").data("mlsfc-no"));
    formData.append("mdcinSn", $("#mdcinSn").val());
    formData.append("prductMakr", $("#prductMakr").val());
    formData.append("prductNm", $("#prductNm").val());
    formData.append("prductStndrd", $("#prductStndrd").val());
    formData.append("prductUnit", $("#prductUnit").val());
    formData.append("prductUntpc", $("#prductUntpc").val());
    formData.append("prductSlePc", $("#prductSlePc").val());
    formData.append("kwrdCn", $("#kwrdCn").val());
    formData.append("takngMth", $("#takngMth").val());
    formData.append("mdcinIrdnt", $("#mdcinIrdnt").val());
    formData.append("prductEfcyCn", $("#prductEfcyCn").val());
    formData.append("prductSdefctAtpnCn", $("#prductSdefctAtpnCn").val());
    
 
    let prductSttus = "";
    if($(".toggle_btn").hasClass("toggle_btn_on")){
        prductSttus = "Y";
        formData.append("prductSttus", prductSttus);
    }else{
        prductSttus = "N";
        formData.append("prductSttus", prductSttus);
    }
    
    let sclasNm = "";
    const sclas = $(".info_sub_tab");
    for(let i=0; i<sclas.length; i++){ 	
        let $sclas = $(sclas[i]);
    	if($sclas.hasClass("info_sub_tab_on")){
        	formData.append("sclasNm", $sclas.text());
    	}
    }

    let inputFile = "";
    for(let i=1; i < 4; i++){
        inputFile = $("#img_upload"+i)[0];
        if(inputFile.files.length <= 0){
            let imgSrc = $("#img"+i).attr("src");
            if(imgSrc == "/resources/admin/img/icon/upload.svg"){
                formData.append("fileDelNo" + i, $("#img"+i).attr("name"));
            }
        }
        if(inputFile.files.length > 0){
            console.log("file"+i, inputFile.files[0]);
            let imgSrc = $("#img"+i).attr("src");
            console.log("file"+i+"src", imgSrc);
            formData.append("file"+i, inputFile.files[0]);
            formData.append("fileDelNo" + i, $("#img"+i).attr("name"));
        }
    }

    console.log([...formData.entries()]);

    $.ajax({
        url : "/admin/drugUpdate",
        method : "POST",
        contentType : false,
        processData : false,
        data : formData,
        dataType : "json",
        headers : {"${_csrf.headerName}" : "${_csrf.token}"},
        success : function(result){
            if(result.status == "OK"){
            	alert("제품수정을 완료했습니다.");
                location.href = "/admin/drugList";
            }
        },
        error : function(error, status, thrown){
            console.log(error);
            console.log(status);
            console.log(thrown);
        }

    });
     
  });

});


$(".info_sub_tab_con1").show();


$(document).ready(function() {
  $(".toggle_btn").on("click", function () {
    $(this).toggleClass("toggle_btn_on");
  });
});
</script>

</html>