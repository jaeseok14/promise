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
            <span class="ordering_detail_wrap">
                <span class="ordering_write_top">
                    <span class="ordering_write_code">PHRAM-ORD-000004</span>
                    <span class="ordering_write_title">발주내역</span>
                    <span class="ordering_write_btn_wrap">
                        <span class="ordering_write_btn ordering_cancle_btn">주문취소</span>
                        <span class="ordering_write_btn ordering_check">확인</span>
                    </span>
                </span>
            </span>
            <span class="ordering_detail_bottom">
                <span class="ordering_half">    
                    <span class="ordering_detail_state_wrap">
                        <span class="ordering_detail_title">발주상태<span class="ordering_detail_top_sub" id="orderCheck">발주승인 2025년 8월 24일</span></span>
                        <span class="ordering_state_tab_wrap ordering_state_tab_wrap1">
                            <span class="ordering_state_tab ordering_state_tab1">요청</span>
                            <span class="ordering_state_tab ordering_state_tab2">승인</span>
                            <span class="ordering_state_tab ordering_state_tab3">반려</span>
                            <span class="ordering_state_tab ordering_state_tab4">취소</span>
                        </span>
                    </span>      
                    <span class="ordering_detail_state_wrap">
                        <span class="ordering_detail_title">배송상태<span class="ordering_detail_top_sub" id="dlvCheck">배송완료 2025년 8월 25일</span></span>
                        <span class="ordering_state_tab_wrap ordering_state_tab_wrap2">
                            <span class="ordering_state_tab ordering_state_tab1">배송전</span>
                            <span class="ordering_state_tab ordering_state_tab2">배송중</span>
                            <span class="ordering_state_tab ordering_state_tab3">배송완료</span>
                        </span>
                    </span>            
                    <span class="ordering_detail_list_wrap">
                        <span class="ordering_detail_title">발주정보</span>
                        <span class="ordering_detail_list_table">                        
                            <table cellspacing="0" cellpadding="0">
                                <colgroup>
                                    <col>
                                    <col style="width: 70px;">
                                    <col style="width: 100px;">
                                </colgroup>
                                <thead>
                                    <tr>
                                        <td>약품명</td>
                                        <td>발주수량</td>
                                        <td>금액</td>
                                    </tr>
                                </thead>
                                <tbody>
                                    
                                </tbody>
                            </table>
                        </span>
                    </span>                    
                </span>
                <span class="ordering_half">
                    <span class="ordering_detail_payment_wrap">
                        <span class="ordering_detail_title">결제정보<span class="ordering_detail_top_sub" id="priceCheck">결제일자 2025년 8월 23일</span></span>
                        <span class="ordering_detail_payment_info_wrap">
                            <span class="ordering_detail_info">
                                <span class="ordering_detail_info_inner">
                                    <span class="ordering_detail_info_name">자동발주</span>
                                    <span class="ordering_detail_info_sub" id="auto">자동발주가 아닙니다.</span>
                                </span>
                            </span>
                            <span class="ordering_detail_info">
                                <span class="ordering_detail_info_inner">
                                    <span class="ordering_detail_info_name">일반결제</span>
                                    <span class="ordering_detail_info_sub" id="order">카카오페이</span>
                                </span>
                            </span>
                            <span class="ordering_detail_info">
                                <span class="ordering_detail_info_inner">
                                    <span class="ordering_detail_info_name">운송장번호</span>
                                    <span class="ordering_detail_info_sub" id="dlvNo">6012-3456-7890-1</span>
                                </span>
                            </span>
                        </span>
                        <span class="ordering_detail_pay_container">
                            <span class="ordering_detail_pay_con">
                                <span class="ordering_detail_pay_inner">
                                    <span class="ordering_detail_pay_name">총 금액</span>
                                    <span class="ordering_detail_pay_price" id="total"></span>
                                </span>                                
                            </span>
                            <span class="ordering_detail_pay_con operator_center">
                                <span class="ordering_detail_pay_inner">
                                    <span class="ordering_detail_pay_name">포인트</span>
                                    <span class="ordering_detail_pay_price use_point"></span>
                                </span>                                
                            </span>
                            <span class="ordering_detail_pay_con operator_right">
                                <span class="ordering_detail_pay_inner">
                                    <span class="ordering_detail_pay_name">총 결제금액</span>
                                    <span class="ordering_detail_pay_price last_price"></span>
                                </span>                                
                            </span>
                            <span class="ordering_detail_pay_con">
                                <span class="ordering_detail_pay_inner">
                                    <span class="ordering_detail_pay_name">미수금 금액</span>
                                    <span class="ordering_detail_pay_price notpay"></span>
                                </span>                                
                            </span>
                        </span>
                    </span>    
                    <span class="ordering_detail_request">
                        <span class="ordering_detail_title">요청사항</span>
                        <span class="ordering_detail_request_text">유통기한이 충분히 남은 제품으로 출고 부탁드립니다 (최소 1년 이상)
                            그리고 혹시 재고가 없을 경우, 입고 예정일을 함께 안내해 주시기 바랍니다
                        배송은 저녁 시간에 약국이 문을 닫으므로, 오전 중 배송 부탁드립니다</span>
                    </span>     
                    <span class="ordering_detail_request">
                        <span class="ordering_detail_title">취소사유</span>
                        <span class="ordering_detail_cancle_text">발주 정보 오류 (수량/약품명/거래처)</span>
                        <span class="ordering_detail_request_text" id="cancle" >없습니다.</span>
                    </span>     
                    <span class="ordering_detail_request">
                        <span class="ordering_detail_title">반려사유</span>
                        <span class="ordering_detail_request_text" id="back">요청하신 품목은 현재 재고가 부족하여 공급이 불가해 부득이하게 발주를 반려합니다</span>
                    </span>    
                </span>
            </span>
        </span>
    </span>

    <span class="popup_wrap ordering_cancle_popup">
        <span class="popup_radio_wrap">
            <span class="popup_radio">
                <input type="radio" name="ordering_cancle" id="ordering_cancle_btn1">
                <label for="ordering_cancle_btn1">동일 주문 중복 접수</label>
            </span>
            <span class="popup_radio">
                <input type="radio" name="ordering_cancle" id="ordering_cancle_btn2">
                <label for="ordering_cancle_btn2">배송지 잘못 입력</label>
            </span>
            <span class="popup_radio">
                <input type="radio" name="ordering_cancle" id="ordering_cancle_btn3">
                <label for="ordering_cancle_btn3">가격 등록 오류</label>
            </span>
            <span class="popup_radio">
                <input type="radio" name="ordering_cancle" id="ordering_cancle_btn5">
                <label for="ordering_cancle_btn5">기타 사유 (직접 입력)</label>
            </span>
        </span>
        <span class="popup_textbox"><textarea placeholder="주문취소 사유를 입력해주세요"></textarea></span>
        <span class="popup_btn_wrap">
            <span class="popup_btn">닫기</span>
            <span class="popup_btn delete_btn">주문취소</span>
        </span>
    </span>

</body>

<script>
   
    console.log("${bcncOrderNo}");

    let bcncOrderNo = "${bcncOrderNo}";
    let bcncOrderSttus = "";
    let dlvySttus = "";
    fetch("/pharmacist/ordering/detailData?bcncOrderNo="+ bcncOrderNo , {
        method : "GET"
    }).then((res) => { 
        return res.json();
    }).then((result) => {
        document.querySelector(".ordering_write_code").textContent = result.bcncOrderNo;
        document.querySelector("#orderCheck").textContent = "발주일 " + result.detailList[0].bcncOrderDt;
        if(result.detailList[0].dlivyDt != null && result.detailList[0].dlivyDt != ""){
            document.querySelector("#dlvCheck").textContent = "출고일 " + result.detailList[0].dlivyDt;
        }else{
            document.querySelector("#dlvCheck").textContent = "";
        }
        document.querySelectorAll(".ordering_state_tab ").forEach((el) => {
            if(el.textContent == result.detailList[0].bcncOrderSttus || el.textContent == result.detailList[0].dlvySttus){
                el.className += " ordering_state_tab_on";
            }
            
        });
        let html = ``;
        let total = 0;
        let usePoint = 0;
        for(let i=0; i<result.detailList.length; i++){
            html += `
                <tr>
                    <td>[` + result.detailList[i].mdcinSn + `] ` + result.detailList[i].prductNm +`</td>
                    <td>`+ result.detailList[i].bcncOrderQy +`</td>
                    <td>`+ (result.detailList[i].sumPrice).toLocaleString("ko-KR") + "원" +`</td>
                </tr>
            `;
            total += result.detailList[i].sumPrice;
        }
        document.querySelector(".ordering_detail_list_table").querySelector("tbody").innerHTML = html;

        document.querySelector("#priceCheck").textContent = result.bcncSetleDetailList[0].bcncSetleDt;
        if(result.atmcOrderBeginDe != null && result.atmcOrderBeginDe != ""){
            document.querySelector("#auto").textContent = result.atmcOrderBeginDe;
        }

        document.querySelector("#order").textContent = result.bcncSetleDetailList[0].bcncSetleMthd;
        document.querySelector("#dlvNo").textContent = result.detailList[0].dlvyInvcNo;
        document.querySelector("#total").textContent = total.toLocaleString("ko-KR") + "원";

        for(let i=0; i<result.bcncSetleDetailList.length; i++){
            if(result.bcncSetleDetailList[i].bcncSetleMthd == "포인트결제"){
                document.querySelector(".use_point").textContent = (result.bcncSetleDetailList[i].setlePc).toLocaleString("ko-KR") + "원";
            }else if(result.bcncSetleDetailList[i].bcncSetleMthd != "후불결제"){
                document.querySelector(".last_price").textContent = (result.bcncSetleDetailList[i].setlePc).toLocaleString("ko-KR") + "원";
                document.querySelector(".use_point").textContent =  "0원";
                document.querySelector(".notpay").textContent = "0원";
            }else{
                document.querySelector(".notpay").textContent = (result.bcncSetleDetailList[i].setlePc).toLocaleString("ko-KR") + "원";
            }
        }
        
        if(result.detailList[0].bcncOrderRequstCn != null && result.detailList[0].bcncOrderRequstCn != ""){
            document.querySelector(".ordering_detail_request_text").textContent = result.detailList[0].bcncOrderRequstCn;
        }else{
            document.querySelector(".ordering_detail_request_text").textContent = "요청사항이 없습니다.";
        }

        if(result.bcncCanclResnSj != null && result.bcncCanclResnSj != ""){
            document.querySelector(".ordering_detail_cancle_text").textContent = result.bcncCanclResnSj;
            document.querySelector("#cancle").textContent = result.bcncCanclResn;
        }else{
            document.querySelector(".ordering_detail_cancle_text").textContent = "없습니다.";
            document.querySelector("#cancle").textContent = "없습니다.";
        }

        if(result.detailList[0].bcncOrderRm != null && result.detailList[0].bcncOrderRm != ""){
            document.querySelector("#back").textContent = result.detailList[0].bcncOrderRm;
        }else{
            document.querySelector("#back").textContent = "없습니다.";
        }

        bcncOrderSttus = result.detailList[0].bcncOrderSttus;
        dlvySttus = result.detailList[0].dlvySttus;
    });
    
    $(".popup_btn").click(function(){
        $(".ordering_cancle_popup").hide();
    }); 

    document.querySelector(".ordering_cancle_btn").addEventListener("click", function(){
        console.log("클릭" + document.querySelector(".ordering_cancle_popup") );
        if(bcncOrderSttus != "반려" 
            && bcncOrderSttus != "취소"
            && dlvySttus != "배송중"
            && dlvySttus != "배송완료"){
            document.querySelector(".ordering_cancle_popup").style.display = "block";
            document.querySelector(".popup_textbox").querySelector("textarea").value = "";
        }else{
            document.querySelector(".ordering_cancle_popup").style.display = "none";
            alert("취소할 수 없는 발주건 입니다.");
        }
    });

    document.querySelector(".delete_btn").addEventListener("click", function(){
        if(bcncOrderSttus != "반려" 
            && bcncOrderSttus != "취소"
            && dlvySttus != "배송중"
            && dlvySttus != "배송완료"){
            document.querySelector(".ordering_cancle_popup").style.display = "none";
        }else{
            document.querySelector(".ordering_cancle_popup").style.display = "none";
            alert("취소할 수 없는 발주건 입니다.");
            return;
        }

        let bcncCanclResnSj = "";
        let bcncCanclResn = document.querySelector(".popup_textbox").querySelector("textarea").value;
        document.querySelectorAll(".popup_radio").forEach((el) => {
            if(el.querySelector("input").checked){
                bcncCanclResnSj = el.querySelector("input").nextElementSibling.textContent;
                return;
            }
        });
        console.log("bcncCanclResnSj : " + bcncCanclResnSj);
        
        console.log("bcncCanclResn : " + bcncCanclResn);
        if(bcncCanclResnSj == null || bcncCanclResnSj == "" || bcncCanclResn == null || bcncCanclResn == ""){
            alert("사유선택과 사유내용을 입력해주세요");
            return;
        }

        let data = {
            bcncOrderNo : bcncOrderNo,
            bcncCanclResnSj : bcncCanclResnSj,
            bcncCanclResn : bcncCanclResn
        }

        fetch("/pharmacist/ordering/orderCancle", {
            method : "POST",
            body : JSON.stringify(data),
            headers : {
                "Content-Type" : "application/json; charset=UTF-8",
                "${_csrf.headerName}": "${_csrf.token}"
            }
        }).then((res) => {
            return res.json();
        }).then((result) => {
            if(result.status == "OK"){
                alert("발주취소를 완료했습니다.");
                location.href = "/pharmacist/ordering/detail?bcncOrderNo="+bcncOrderNo;
            }else{
                alert("발주취소를 실패했습니다.");
            }
        });
    });  

    document.querySelector(".ordering_check").addEventListener("click", function(){
        location.href = "/pharmacist/ordering/management";
    });
</script>


</html>