<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
				 <!-- head태그 -->
				<%@include file="/WEB-INF/views/pharmModule/head.jsp" %>
<style>
.two-col {
	display: flex;
	width: 100%;
}

.col-left {
	max-width: 70%;
	max-height: 50%;
}

.col-right {
	max-width: 30%;
	max-height: 50%;
}

#missList{
	overflow-x:auto; 
	min-width: 1000px;
}
</style>
<body>

    <span class="wrap">                                                 <!-- header -->
                <%@include file="/WEB-INF/views/pharmModule/header.jsp" %>

        <span class="bottom_wrap">
            <span class="ordering_wrap two-col">
                <span class="ordering_list_wrap col-left" >
                    <span class="ordering_list_top">
                        <span class="ordering_list_title">미수금 리스트</span>
                    </span>
                    <span class="ordering_list_table_pc " id="missList" style="/* max-width: 1500px; */ height: 600px; margin-top: 30px;"
                    >
                        <table cellspacing="0" cellpadding="0">
                            <colgroup>
                                <col style="width: 30px;">
                                <col style="width: 150px;">
                                <col>
                                <col style="width: 100px;">
                                <col style="width: 100px;">
                                <col style="width: 60px;">
                            </colgroup>
                            <thead>
                                <tr>
                                    <td class="td_check td_check_all"><!-- <input type="checkbox"> --></td>
                                    <td>발주번호</td>
                                    <td class="td_content">발주정보</td>
                                    <td>미수금</td>
                                    <td>미수금 발생일자</td>
                                    <td>보기</td>
                                </tr>
                            </thead>
                            <tbody>
                                
                            </tbody>
                        </table>
                    </span>                    
                      
                </span> 
                <span class="ordering_list_wrap col-right" style="margin-left: 15px; display: flex; flex-direction: column; ">
                         <span class="ordering_list_table_pc" id="missCheckList">
                             <table cellspacing="0" cellpadding="0">
                                 <colgroup>
                                    <col style="width: 150px;">
                                    <col style="width: 100px;">
                                </colgroup>
                                <thead>
                                    <tr>
                                        <td>발주번호</td>
                                        <td>미수금</td>
                                    </tr>
                                </thead>
                                <tbody>
                                    
                                </tbody>
                            </table>
                        </span>
                        <span style="display: flex; align-items: center; gap: 8px;">
                            <a id="missTotal" class="ordering_list_add_btn" style="margin-top: 10px;">미수금 총액 : </a> <a id="selMissBtn" style="margin-top: 10px; margin-left: auto;" class="ordering_list_add_btn">미수금결제</a>
                        </span>
                    </span>
                <!-- <span class="list_paging_wrap">
                    <span class="list_paging_inner">
                       
                    </span>
                </span>    -->           
            </span>
        </span>
    </span>

</body>

<script>
    /* ************************************************************************************* */
    // 전역변수
    let totalMiss = 0;

    // 처음 페이지 로드시 보내는 요청
    let currentPage = 1;
    let newData = {
        currentPage : currentPage,
    }

    let newParam = new URLSearchParams(newData);

    fetch("/pharmacist/payMissData",{
        method : "GET"
    }).then((res) => {
        return res.json();
    }).then((result) => {
        let html = ``;
        if(result != null && result.length > 0){
            let html = ``;
            for(let i=0; i<result.length; i++){
                html += `
                    <tr>
                        <td class="td_check"><input type="checkbox" id="`+ result[i].bcncSetleDetailNo +`"></td>
                        <td id="bcncOrderNo">`+ result[i].bcncOrderNo +`</td>
                        <td class="td_content">`+ result[i].prductNm +`</td>
                        <td id="setlePc" data-miss="`+result[i].setlePc+`"  style="color: red;">`+ (result[i].setlePc).toLocaleString("ko-KR") +"원"+`</td>
                        <td >`+ result[i].bcncSetleDt +`</td>
                        <td><span class="ordering_view"><a href="/pharmacist/ordering/detail?bcncOrderNo=`+ result[i].bcncOrderNo +`"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/search.svg" alt="상세보기"></a></span></td>
                    </tr>
                `;
            }
          
            document.querySelector("#missList").querySelector("tbody").innerHTML = html;     
        }
    }); 

    document.querySelector(".ordering_list_table_pc").querySelector("table").addEventListener("change", (el) => {
        const missCheck =  el.target.closest('input[type="checkbox"]');
        if(!missCheck){return;}

        if(el.target.checked){
            let tr = missCheck.closest("tr");
            let tds = tr.children;

            let bcncSetleDetailNo = missCheck.id;
            let bcncOrderNo = tds[1].textContent;
            let setlePcStr = tds[3].textContent;
            let setlePc = Number(tds[3].dataset.miss);
            console.log("checkbox data : " + bcncSetleDetailNo + ", " + bcncOrderNo + ", " + setlePcStr);

            let html = `
                <tr id="`+bcncSetleDetailNo+`">
                    <td id="bcncOrderNoList">`+bcncOrderNo+`</td>
                    <td id="`+ setlePc +`" style="color: red;">`+setlePcStr+`</td>
                </tr>
            `;

            totalMiss += setlePc;
            document.querySelector("#missCheckList").querySelector("tbody").insertAdjacentHTML("beforeend", html);
            document.querySelector("#missTotal").textContent = "미수금 총액 : " + totalMiss.toLocaleString("ko-KR") + "원";
        }else{
            let tr = missCheck.closest("tr");
            let tds = tr.children;

            let bcncOrderNo = tds[1].textContent;

            let bcncOrderNoList = document.querySelectorAll("#bcncOrderNoList");
            for(let i=0; i<bcncOrderNoList.length; i++){
                if(bcncOrderNoList[i].textContent == bcncOrderNo){
                    totalMiss = (totalMiss - Number(bcncOrderNoList[i].nextElementSibling.id))
                    document.querySelector("#missTotal").textContent = "미수금 총액 : " + totalMiss.toLocaleString("ko-KR") + "원";
                    bcncOrderNoList[i].parentElement.remove();
                    break;
                }
            }

        }
    });

    document.querySelector("#selMissBtn").addEventListener("click", function(){
        let param = new URLSearchParams();
        let missChecks = document.querySelector("#missCheckList").querySelector("tbody").querySelectorAll("tr");
        let bcncOrderNoList = document.querySelectorAll("#bcncOrderNoList");
        
        

        for(let i=0; i<missChecks.length; i++){
            let detailOrderNo = missChecks[i].id;
            console.log("detailOrderNo : " + detailOrderNo);
            param.append("bcncSetleDetailNo", detailOrderNo);
        };
        for(let i=0; i<bcncOrderNoList.length; i++){
            let bcncOrderNo = bcncOrderNoList[i].textContent;
            console.log("bcncOrderNo : " + bcncOrderNo);
            param.append("bcncOrderNo", bcncOrderNo);
            param.append("setlePc", missChecks[i].querySelectorAll("td")[1].id); 
        }

        location.href = "${pageContext.request.contextPath}/pharmacist/setlePage?price="+ totalMiss.toLocaleString("ko-KR") + "&" +param.toString();
    });

/* ****************************************************************************************** */

</script>

</html>