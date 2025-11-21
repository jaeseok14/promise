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
                <span class="section_title">주문관리</span> 
                <span class="order_state_info_wrap">
                    <span class="order_state_info order_state_info1 order_state_info_on">주문완료</span>
                    <span class="order_state_info order_state_info2">주문취소</span>
                    <span class="order_state_info order_state_info2">배송중</span>
                    <span class="order_state_info order_state_info2">배송완료</span>
                    <span class="order_state_info order_state_info4">반품요청</span>
                    <span class="order_state_info order_state_info4">반품거절</span>
                    <span class="order_state_info order_state_info4">반품승인</span>
                </span>
                <span class="section_btn_wrap">
                    <button type="button" class="add_btn">저장</button>
                </span>
            </span>
            
            <span class="section_info_wrap">
                <span class="drug_info_wrap">
                    <span class="drug_info_top">
                        <span class="drug_info_code" id="userOrderNo">orderNum</span>
                        <span class="drug_info_date" id="userOrderDt">주문일 : 2025년 7월 25일 </span>
                    </span>
                    <span class="input_container_wrap">
                        <span class="input_title">주문자 정보</span>
                        <span class="input_container">
                            <span class="input_con input_con_full input_con_read">
                                <span class="input_con_name">회원번호 (일반)</span>
                                <span class="input_con_sub"><input type="text" id="userNo" readonly></span>
                            </span>
                            <span class="input_con input_con_full input_con_read">
                                <span class="input_con_name">주문자명</span>
                                <span class="input_con_sub"><input type="text" id="userNm" readonly></span>
                            </span>
                            <span class="input_con input_con_full input_con_read">
                                <span class="input_con_name">연락처</span>
                                <span class="input_con_sub"><input type="text" id="userMbtlnum" readonly></span>
                            </span>
                            <span class="input_con input_con_full input_con_read">
                                <span class="input_con_name">이메일</span>
                                <span class="input_con_sub"><input type="text" id="userEmail" readonly></span>
                            </span>
                            <span class="input_con input_con_full input_con_read">
                                <span class="input_con_name">주소</span>
                                <span class="input_con_sub"><input type="text" id="userAdress" readonly></span>
                            </span>
                        </span>                        
                        <span class="input_text_container">
                            <span class="input_text_con input_con_full" style="margin-bottom: 0;">
                                <span class="input_con_name">배송요청사항</span>
                                <span class="input_text_sub">
                                    <textarea placeholder="내용을 입력해주세요" id="dlvyRequstMatter"></textarea>
                                </span>
                            </span>
                        </span>
                    </span>
                    <span class="input_container_wrap">
                        <span class="input_title">주문 정보</span>
                        <span class="input_container">                            
                            <span class="input_con input_con_half">
                                <span class="input_con_name">주문상태</span>
                                <span class="input_con_sub">
                                    <span class="input_con_select_wrap">
                                        <span class="input_con_select" id="userOrderSttus">주문완료<img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg" alt="선택하기"></span>
                                        <span class="input_con_option_wrap">
                                            <span class="input_con_option">주문완료</span>
                                            <span class="input_con_option">배송중</span>
                                            <span class="input_con_option">배송완료</span>
                                            <span class="input_con_option">주문취소</span>
                                            <span class="input_con_option">환불</span>
                                        </span>
                                    </span>
                                </span>
                            </span>
                            <span class="input_con input_con_half">
                                <span class="input_con_name">송장번호</span>
                                <span class="input_con_sub"><input type="text" id="userDlvyInvcNo"></span>
                            </span>
                        </span>
                        
                        <span class="order_list_wrap">
                            <span class="input_con_name">주문내역</span>                            
                            <span class="order_list_container" id="orderData">
                               
                            </span>                            
                        </span>
                        <span class="input_container">       
                            <span class="input_con input_con_full input_con_read">
                                <span class="input_con_name">결제방식</span>
                                <span class="input_con_sub"><input type="text" id="userSetleMthd" readonly></span>
                            </span>       
                            <span class="input_con input_con_full input_con_read">
                                <span class="input_con_name">취소사유</span>
                                <span class="input_con_sub"><input type="text" id="userCanclRrsn" readonly></span>                                                                
                                <span class="input_con_memo" id="userCanclRrsnCn"></span>
                            </span>                 
                        </span>
                    </span>
                    <span class="input_container_wrap">
                        <span class="input_title">반품정보</span>
                        <span class="input_container">       
                            <span class="input_con input_con_full input_con_read">
                                <span class="input_con_name">반품사유<span id="rtngudReqstDt"></span></span>                                
                                <span class="input_con_memo" id="rtngudResn"> </span>
                            </span>  
                            <span class="input_con input_con_full" id="backProcess" style="display:none;">
                                <span class="input_con_name">반품처리</span>
                                <span class="input_con_tab_wrap" id="rtngudSttus">
                                    <span class="input_con_tab">거절</span>
                                    <span class="input_con_tab">승인</span>
                                </span>
                                <span class="input_text_sub">
                                    <textarea id="rtngudRm"></textarea>
                                </span>
                                <span class="return_btn">처리</span>
                            </span>               
                        </span>
                    </span>
                </span>
            </span>
        </span>


    </span>


</body>
<!-- SockJS / STOMP (head.jsp에 없으니 여기서 추가) -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/sockjs-client/1.4.0/sockjs.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/stomp.js/2.3.3/stomp.min.js"></script>

<script>
/* ========= 알림 전송 공용 (STOMP 싱글톤) ========= */
if (!window.__stompInit) {
  window.__sock = new SockJS('/ws');
  window.__stomp = Stomp.over(window.__sock);
  window.__stomp.debug = null;
  window.__stompReady = new Promise(function (resolve) {
    window.__stomp.connect({}, function () { resolve(); });
  });
  window.__stompInit = true;
}

/** 알림 푸시
 * @param {string|number} receiver - 알림 수신자 userNo
 * @param {string} message - 알림 메시지
 * @param {string} linkUrl - 이동 URL
 */
async function pushNtcn(receiver, message, linkUrl) {
  try {
    await window.__stompReady;
    window.__stomp.send(
      '/pub/ntcn/send',
      {},
      JSON.stringify({
        receiver: String(receiver),
        message: message,
        linkUrl: linkUrl
      })
    );
  } catch (e) {
    console.warn('pushNtcn fail', e);
  }
}
</script>

<script>
/* ========= 기존 스크립트 + 알림 전송 추가 ========= */

let order_state_info = $(".order_state_info");  // 주문상태 태그들

let userOrder = $("#userOrderNo");              // 주문번호
let userOrderDt  = $("#userOrderDt");           // 주문일    
let userNo = $("#userNo");                      // 회원번호
let userNm = $("#userNm");                      // 회원이름
let userMbtlnum = $("#userMbtlnum");            // 회원휴대번호
let userEmail = $("#userEmail");                // 회원이메일
let userAdress = $("#userAdress");              // 배달주소
let dlvyRequstMatter = $("#dlvyRequstMatter");  // 배송요청사항 
let userDlvyInvcNo = $("#userDlvyInvcNo");      // 배송송장번호 
let orderData = $("#orderData");                // 주문내역 리스트
let userSetleMthd = $("#userSetleMthd");        // 결제방식   
let userCanclRrsn = $("#userCanclRrsn");        // 주문취소사유
let userCanclRrsnCn = $("#userCanclRrsnCn");    // 주문취소사유내용
let rtngudResn = $("#rtngudResn");              // 반품사유
let rtngudReqstDt = $("#rtngudReqstDt");        // 반품신청일
let rtngudSttus = $("#rtngudSttus");            // 반품상태 탭
let rtngudRm = $("#rtngudRm");                  // 반품비고(관리자작성)

let userOrderSttus = $("#userOrderSttus");      // 주문상태(드롭다운 텍스트)

$(".input_con_tab").click(function(){
  $(".input_con_tab").removeClass("input_con_tab_on");
  $(this).addClass("input_con_tab_on");
});

// 옵션 목록 열기/닫기
$(".input_con_select").click(function() {
  $(".input_con_option_wrap").slideToggle();
});

// 옵션 클릭 시 텍스트 반영 + 목록 닫기
$(".input_con_option").click(function() {
  var selectedText = $(this).text();
  $(".input_con_select").text(selectedText);
  $(".input_con_option_wrap").slideUp();
});

let userOrderNo = "${userOrderNo}"; // 상세보기용 주문번호
console.log(userOrderNo);

//  알림 클릭 이동 URL (요구사항)
const orderResultLink = '/order_result?orderNo=' + userOrderNo;

$.ajax({
  url : "/admin/orderDetail/" + userOrderNo,
  method : "get",
  success : function(result){
    order_state_info.removeClass("order_state_info_on");
    if(result.rtngudVO != null && result.rtngudVO != ""){
      let sttus = rtngudSttus.find(".input_con_tab")
      for(let i=0; i<order_state_info.length; i++){
        if(result.rtngudVO.rtngudSttus == "요청"){
          if($(order_state_info[i]).text() == "반품요청"){
            $(order_state_info[i]).addClass("order_state_info_on");
          }
        }
        if(result.rtngudVO.rtngudSttus == "거절"){
          for(let i=0; i<sttus.length; i++){
            if($(sttus[i]).text() == "거절"){
              $(sttus[i]).addClass("input_con_tab_on");
            }
          }
          if($(order_state_info[i]).text() == "반품거절"){
            $(order_state_info[i]).addClass("order_state_info_on");
          }
        }
        if(result.rtngudVO.rtngudSttus == "승인"){
          for(let i=0; i<sttus.length; i++){
            if($(sttus[i]).text() == "승인"){
              $(sttus[i]).addClass("input_con_tab_on");
            }
          }
          if($(order_state_info[i]).text() == "반품승인"){
            $(order_state_info[i]).addClass("order_state_info_on");
          }
        }
      }
      rtngudResn.text(result.rtngudVO.rtngudResn);
      rtngudReqstDt.text(result.rtngudVO.rtngudReqstDt);
      rtngudRm.text(result.rtngudVO.rtngudRm);
    }else{
      rtngudResn.text("없음");
      rtngudReqstDt.text("");
      rtngudRm.text("");

      for(let i=0; i<order_state_info.length; i++){
        if(result.userOrderSttus == "주문완료"){
          if($(order_state_info[i]).text() == "주문완료"){
            $(order_state_info[i]).addClass("order_state_info_on");
          }
        }
        if(result.userOrderSttus == "주문취소"){
          if($(order_state_info[i]).text() == "주문취소"){
            $(order_state_info[i]).addClass("order_state_info_on");
          }
        }
        if(result.userOrderSttus == "배송중"){
          if($(order_state_info[i]).text() == "배송중"){
            $(order_state_info[i]).addClass("order_state_info_on");
          }
        }
        if(result.userOrderSttus == "배송완료"){
          if($(order_state_info[i]).text() == "배송완료"){
            $(order_state_info[i]).addClass("order_state_info_on");
          }
        }
      }

      $(".input_con_tab").off("click");
      $(".return_btn").off("click");
    }

    userOrder.text(userOrderNo);
    userOrderDt.text(result.userOrderDt);
    userNo.val(result.userNo);
    userNm.val(result.userNm);
    userMbtlnum.val(result.userMbtlnum);
    userEmail.val(result.userEmail);
    userAdress.val(result.userAdres);
    dlvyRequstMatter.val(result.dlvyRequstMatter);
    userDlvyInvcNo.val(result.userDlvyInvcNo);
    userSetleMthd.val(result.userSetleMthd);
    if(result.userOrderCanclDtlsVO == null || result.userOrderCanclDtlsVO == ""){
      userCanclRrsn.val("없음");
      userCanclRrsnCn.text("없음");
    }else{
      userCanclRrsn.val(result.userOrderCanclDtlsVO.userCanclResn);
      userCanclRrsnCn.text(result.userOrderCanclDtlsVO.userCanclResnCn);
    }

    let html = "";
    let total = 0;
    let profit = 0;
    for(let i=0; i<result.orderDataVOList.length; i++){
      let num = result.orderDataVOList[i].salep;
      total += result.orderDataVOList[i].salep;
      profit += result.orderDataVOList[i].unitp;
      let formatted = num.toLocaleString('ko-KR') + "원";
      html += `
        <span class="order_list_con">
          <span class="order_list_con_name">${result.orderDataVOList[i].prductNm} X ${result.orderDataVOList[i].userOrderQy}</span>
          <span class="order_list_con_sub">${formatted}</span>
        </span>
      `;
    }
    let formattedTotal = total.toLocaleString('ko-KR') + "원";
    let formattedProfic = profit.toLocaleString('ko-KR') + "원";

    html += `
      <span class="order_list_con order_list_total">
        <span class="order_list_con_name">총 결제금액</span>
        <span class="order_list_con_sub">${formattedTotal}</span>
      </span>
      <span class="order_list_con order_list_profit">
        <span class="order_list_con_name">영업이익(판매가 - 단가)</span>
        <span class="order_list_con_sub">${formattedProfic}</span>
      </span>
    `;
    orderData.append(html);
    userOrderSttus.text(result.userOrderSttus);

  },
  error : function(){
    // 필요시 처리
  }
});

/* 주문 상태 저장 클릭 */
$(".add_btn").click(function(){
  let dlvyRequstMatterCh = dlvyRequstMatter.val();
  let userOrderSttusCh = userOrderSttus.text().trim();  // "배송중" / "배송완료" 등
  let userDlvyInvcNoCh = userDlvyInvcNo.val();

  const data = {
    userOrderNo : userOrderNo,
    dlvyRequstMatter : dlvyRequstMatterCh,
    userOrderSttus : userOrderSttusCh,
    userDlvyInvcNo : userDlvyInvcNoCh,
  };

  $.ajax({
    url : "/admin/orderUpdate",
    method : "post",
    data : JSON.stringify(data),
    dataType : "json",
    contentType : "application/json; charset=UTF-8",
    headers : {"${_csrf.headerName}" : "${_csrf.token}"},
    success : async function(result){
      if(result.status == "OK"){
        /*  성공 시 알림 전송 */
        try {
          const receiver = $("#userNo").val(); // 회원 userNo
          if (userOrderSttusCh === "배송중") {
            await pushNtcn(receiver, `주문(${userOrderNo})이 배송중입니다.`, orderResultLink);
          } else if (userOrderSttusCh === "배송완료") {
            await pushNtcn(receiver, `주문(${userOrderNo}) 배송이 완료되었습니다.`, orderResultLink);
          }
        } catch (e) {
          console.warn("orderUpdate push fail (ignored):", e);
        }

        alert("주문상세정보 수정을 완료했습니다.");
        location.href = "/admin/orderDetail?userOrderNo="+ userOrderNo;
      }
    },
    error : function(){
      // 필요시 처리
    }
  });
});

/* 반품 처리 클릭 */
$(".return_btn").click(function(){
  let rtngudSttusCh = "";
  $(".input_con_tab").each(function(){
    if($(this).hasClass("input_con_tab_on")) rtngudSttusCh = $(this).text().trim();
  });
  let rtngudRmCh = rtngudRm.val();

  if(!rtngudSttusCh){
    alert("반품처리 상태를 선택하고 처리해주세요.");
    return;
  }

  const data = {
    userOrderNo : userOrderNo,
    rtngudSttus : rtngudSttusCh,
    rtngudRm : rtngudRmCh
  };

  $.ajax({
    url : "/admin/rtngudUpdate",
    method : "post",
    data : JSON.stringify(data),
    dataType : "json",
    contentType : "application/json; charset=UTF-8",
    headers : {"${_csrf.headerName}" : "${_csrf.token}"},
    success : async function(result){
      if(result.status == "OK"){
        /*  성공 시 알림 전송 */
        try {
          const receiver = $("#userNo").val();
          if (rtngudSttusCh === "승인") {
            await pushNtcn(receiver, `주문(${userOrderNo}) 반품이 승인되었습니다.`, orderResultLink);
          } else if (rtngudSttusCh === "거절") {
            await pushNtcn(receiver, `주문(${userOrderNo}) 반품이 거절되었습니다.`, orderResultLink);
          }
        } catch (e) {
          console.warn("rtngudUpdate push fail (ignored):", e);
        }

        alert("반품상세정보 수정을 완료했습니다.");
      } else {
        alert("반품정보 수정 실패");
      }
      location.href = "/admin/orderDetail?userOrderNo="+ userOrderNo;
    },
    error : function(){
      // 필요시 처리
    }
  });
});
</script>




</html>