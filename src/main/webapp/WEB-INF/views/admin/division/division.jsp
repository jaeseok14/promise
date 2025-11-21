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
                <span class="section_title">분류관리</span> 
                <span class="division_tab_wrap">
                    <span class="division_tab division_tab1 division_tab_on">건강기능식품</span>
                    <span class="division_tab division_tab2">의약품</span>
                </span>
                <span class="section_btn_wrap">
                    <!-- <button type="button" class="del_btn">상위분류 삭제</button>
                    <button type="button" class="add_btn">상위분류 추가</button> -->
                </span>
            </span>

            <span class="division_container division_container1">
                <!-- 중분류, 소분류 데이터 뿌려주는 곳 -->
            </span>
    </span>

    <span class="division_popup division_del_popup division_del_popup1">
        <span class="division_popup_text">선택하신 상위분류를 정말 삭제하시겠습니까?</span>
        <span class="division_popup_btn_wrap">
            <span class="division_popup_btn division_popup_btn2">아니요</span>
            <span class="division_popup_btn division_popup_btn2">예</span>
        </span>
    </span>

    <span class="division_popup division_del_popup division_del_popup2">
        <span class="division_popup_text">선택하신 하위분류를 정말 삭제하시겠습니까?</span>
        <span class="division_popup_btn_wrap">
            <span class="division_popup_btn division_popup_btn1">아니요</span>
            <span class="division_popup_btn division_popup_btn1">예</span>
        </span>
    </span>
    
    <span class="division_popup division_error_popup">
        <span class="division_popup_text">삭제할 하위분류를 선택해주세요.</span>
        <span class="division_popup_btn">확인</span>
    </span>

    <span class="division_popup division_error_popup division_error_popup2">
        <span class="division_popup_text">추가할 하위분류이름을 작성해주세요.</span>
        <span class="division_popup_btn">확인</span>
    </span>

    <!-- <span class="division_popup division_use_popup">
        <span class="division_popup_text">선택하신 분류의 사용을 중지하면
            포함된 모든 내용이 노출되지 않습니다.
            정말 사용을 중지하시겠습니까?</span>
        <span class="division_popup_btn_wrap">
            <span class="division_popup_btn division_popup_btn3">아니요</span>
            <span class="division_popup_btn division_popup_btn3">예</span>
        </span>
    </span> -->


    <span class="division_popup division_add1_popup">
        <span class="division_popup_input"><input type="text" placeholder="상위분류"></span>
        <span class="division_popup_btn_wrap">
            <span class="division_popup_btn division_popup_btn4">닫기</span>
            <span class="division_popup_btn division_popup_btn4">추가</span>
        </span>
    </span>


    <span class="division_popup division_add2_popup">
        <span class="division_popup_input"><input type="text" placeholder="하위분류" id="sclasNm"></span>
        <span class="division_popup_btn_wrap">
            <span class="division_popup_btn division_popup_btn5">닫기</span>
            <span class="division_popup_btn division_popup_btn5">추가</span>
        </span>
    </span>
    

</body>
<script>
let flag = true;
$(".del_btn").click(function(){
    $(".division_del_popup1").show();
});

$(".division_popup_btn2").click(function(){
    let checkList = $(".division_main_name input");
    let mlsfcNm = "";
    for(let i=0; i<checkList.length; i++){
        if($(checkList[i]).prop("checked")){
            mlsfcNm = $(checkList[i]).parent(".division_main_name").text();
            console.log(mlsfcNm);
        }
    }
});



$(".add_btn").click(function(){
    $(".division_add1_popup").show();
});

$(".division_popup_btn4").click(function(){
    if($(this).text() == "닫기"){
        return;
    }

    let addMlsfcNm = $(this).closest(".division_add1_popup").find("input").val();
    console.log(addMlsfcNm);

    let divisionList = $(".division_tab");
    for(let i=0; i<divisionList.length; i++){
        if($(divisionList[i]).hasClass("division_tab_on")){
            divisionText = $(divisionList[i]).text();
            console.log(divisionText);
        }
    }

    const data = {
        addMlsfcNm :addMlsfcNm,
        lclasNm : divisionText
    }

    $.ajax({
        url : "/admin/mlsfcAdd",
        method : "post",
        data : JSON.stringify(data),
        dataType : "json",
        contentType : "application/json; charset=UTF-8",
        headers : {"${_csrf.headerName}" : "${_csrf.token}"},
        success : function(result){
            if(result.status == "OK"){
                alert("상위분류 추가를 완료했습니다.");
                location.href = "/admin/division";
            }
        },
        error : function(){

        }
    });


});

$(".division_popup_btn").click(function(){
    $(".division_popup").hide();
    if($(this).text() == "예"){
        flag = true;
    }
    if($(this).text() == "아니요"){
        flag = false;
    }
    
});

$(document).ready(function() {
  let division = $(".division_tab");
  let divisionText = "";
  for(let i=0; i<division.length; i++){
    if($(division[i]).hasClass("division_tab_on")){
        divisionText = $(division[i]).text();
        console.log(divisionText);
    }
  }
  
  const data = {
    lclasNm : divisionText
  }

  let division_container = $(".division_container1");

  $.ajax({
    url : "/admin/divisionData",
    method : "get",
    data : data,
    contentType : "application/json; charset=UTF-8",
    success : function(result){
        division_container.html('');
        if(result.sclasNm != null && result.sclasNm.length > 0){
                let html1 = "";
                let mlsfcNm = result.mlsfcNm[0];
                let start = 0;
                for(let i=0; i<result.sclasNm.length; i++){
                        if(start == i){
                            html1 += `
                                <span class="division_con">
                                    <span class="division_main">
                                        <span class="division_main_name"><input type="checkbox">` + result.mlsfcNm[i] + `</span>
                                        <span class="division_btn_wrap">
                                            <span class="division_btn division_del">하위분류 삭제</span>
                                            <span class="division_btn division_add">하위분류 추가</span>    
                                        </span>  
                                    </span>   
                                    <span class="division_sub_wrap">   
                                `;
                        }
                        html1 += `
                            <span class="division_sub">
                                <span class="division_sub_name"><input type="checkbox"name="` + result.sclasNo[i] + `">` + result.sclasNm[i] + `</span>                                               
                                
                            </span>
                        `;
                        if(mlsfcNm != result.mlsfcNm[i+1]){
                            mlsfcNm = result.mlsfcNm[i+1];
                            html1 += `
                                    </span>
                                </span>
                            `;
                            start = i+1;
                        }
                }
                division_container.append(html1);     
        }
    },
    error : function(){

    }

  });

  $(".division_tab").click(function(){
    $(".division_tab").removeClass("division_tab_on");
    $(this).addClass("division_tab_on");

    for(let i=0; i<division.length; i++){
        if($(division[i]).hasClass("division_tab_on")){
        divisionText = $(division[i]).text();
        console.log(divisionText);
        }
    }
  
    const data = {
        lclasNm : divisionText
    }

    $.ajax({
        url : "/admin/divisionData",
        method : "get",
        data : data,
        contentType : "application/json; charset=UTF-8",
        success : function(result){
            division_container.html('');
            if(result.sclasNm != null && result.sclasNm.length > 0){
                let html1 = "";
                let mlsfcNm = result.mlsfcNm[0];
                let start = 0;
                for(let i=0; i<result.sclasNm.length; i++){
                        if(start == i){
                            html1 += `
                                <span class="division_con">
                                    <span class="division_main">
                                        <span class="division_main_name"><input type="checkbox">` + result.mlsfcNm[i] + `</span>
                                        <span class="division_btn_wrap">
                                            <span class="division_btn division_del">하위분류 삭제</span>
                                            <span class="division_btn division_add">하위분류 추가</span>    
                                        </span>  
                                    </span>   
                                    <span class="division_sub_wrap">   
                                `;
                        }
                        html1 += `
                            <span class="division_sub">
                                <span class="division_sub_name"><input type="checkbox" name="` + result.sclasNo[i] + `">` + result.sclasNm[i] + `</span>                                               
                            </span>
                        `;
                        if(mlsfcNm != result.mlsfcNm[i+1]){
                            mlsfcNm = result.mlsfcNm[i+1];
                            html1 += `
                                    </span>
                                </span>
                            `;
                            start = i+1;
                        }
                }
                division_container.append(html1);          
            }
        },
        error : function(){
        }
    });
});

});

$(".division_container1").show();

/* ******************************************************************** */
// 하위 분류 삭제 기능 이벤트
$(document).on("click", ".division_del", function(){
    const checked = $(".division_sub_name input:checked");
    if(checked.length == 0){
        $(".division_error_popup").show();
        return;
    }
    $(".division_del_popup2").show();
});

$(document).on("click", ".division_popup_btn1", function(){
    if($(this).text() == "아니요"){
        return;
    }

    const checked = $(".division_sub_name input:checked");
    if(checked.length == 0){
        $(".division_error_popup").show();
        return;
    }
    let subList = $(".division_sub_name");
    let delCheckList = "";

    for(let i=0; i<checked.length; i++){
        if($(checked[i]).prop("checked")){
            delCheckList += ($(checked[i]).attr("name") + ",");
        }
    }
    
    if(delCheckList == null || delCheckList == ""){
        $(".division_error_popup").show();
        return;
    }

    console.log(delCheckList);

    const data =  {
        sclasDel : delCheckList
    };

    $.ajax({
        url : "/admin/divisionDel",
        method : "post",
        data : data,
        dataType : "json",
        headers : {"${_csrf.headerName}" : "${_csrf.token}"},
        success : function(result){
            if(result.status == "OK"){
                alert("삭제를 완료했습니다.");
                location.href = "/admin/division";
            }else{
                alert("사용중인 분류를 제외하고 삭제를 완료했습니다.");
                location.href = "/admin/division";
            }
        },
        error : function(){

        }
    });
});

/* ***************************************************************************************** */

// 하위 분류 추가 이벤트
let addMlsfcNm = "";
$(document).on("click", ".division_add",function(){
    $(".division_add2_popup").show();
    addMlsfcNm = $(this).closest(".division_main").find(".division_main_name").text();
    console.log(addMlsfcNm);
});

$(document).on("click", ".division_popup_btn5", function(){
    if($(this).text() == "닫기"){
        return;
    }

    let sclasNm = $("#sclasNm").val();
    console.log(sclasNm);

    if(sclasNm == null || sclasNm == ""){
        $(".division_error_popup2").show();
        return;
    }else{
        const data = {
            sclasAddNm : sclasNm,
            addMlsfcNm : addMlsfcNm
        }

        $.ajax({
            url : "/admin/divisionAdd",
            method : "post",
            headers : {"${_csrf.headerName}" : "${_csrf.token}"},
            data : JSON.stringify(data),
            contentType : "application/json; charset=UTF-8",
            success : function(result){
                if(result.status == "OK"){
                    alert("추가했습니다.");
                    location.href = "/admin/division";
                }else{
                    alert("추가실패 다시 시도해주세요.");
                    location.href = "/admin/division";
                }
            },
            error : function(){

            }

        });
    }
});
                
</script>


</html>