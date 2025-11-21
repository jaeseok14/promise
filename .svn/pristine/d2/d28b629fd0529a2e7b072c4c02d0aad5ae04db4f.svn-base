<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html>

            <!-- head태그 -->
            <%@include file="/WEB-INF/views/adminModule/head.jsp" %>
                <style>
                    .input_con_tab.disabled,
                    .return_btn.disabled {
                        color: #ccc;
                        /* 회색 텍스트로 비활성화 느낌 */
                        pointer-events: none;
                        /* 클릭 이벤트 무시 */
                        cursor: default;
                        /* 기본 커서로 변경 */
                        opacity: 0.5;
                        /* 투명도 조절로 비활성화 효과 */
                        user-select: none;
                        /* 텍스트 선택 방지 */
                    }
                </style>

                <body>


                    <span class="wrap">
                        <!-- menu(header) -->
                        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>


                            <!-- section -->
                            <span class="section_wrap">
                                <span class="section_title_wrap">
                                    <span class="section_title">발주관리</span>
                                    <span class="order_state_info_wrap">
                                        <span class="order_state_info order_state_info1
                                        	<c:if test='${bcncOrderVO.bcncOrderSttus eq " 요청".trim()}'>
                                            order_state_info_on
                                            </c:if>">
                                            요청
                                        </span>
                                        <span class="order_state_info order_state_info2
                                        	<c:if test='${bcncOrderVO.bcncOrderSttus eq " 취소".trim()}'>
                                            order_state_info_on
                                            </c:if>">
                                            취소
                                        </span>
                                        <span class="order_state_info order_state_info3 
                                        	<c:if test='${bcncOrderVO.bcncOrderSttus eq " 반려".trim()}'>
                                            order_state_info_on
                                            </c:if>">
                                            반려
                                        </span>
                                        <span class="order_state_info order_state_info4 
                                        	<c:if test='${bcncOrderVO.bcncOrderSttus eq " 승인".trim()}'>
                                            order_state_info_on
                                            </c:if>">
                                            승인
                                        </span>
                                    </span>
                                    <span class="section_btn_wrap">
                                        <!--                                 <button type="button" class="add_btn" -->
                                        <!--                                     onclick="location.href='ordering_list.html'">저장</button> -->
                                    </span>
                                </span>

                                <span class="section_info_wrap">
                                    <span class="drug_info_wrap">
                                        <span class="drug_info_top">
                                            <span class="drug_info_code">ORDER NUM : ${bcncOrderVO.bcncOrderNo }</span>
                                            <span class="drug_info_date">발주일자 :
                                                <fmt:formatDate value="${bcncOrderVO.bcncOrderDt }"
                                                    pattern="yyyy-MM-dd" />
                                            </span>
                                        </span>
                                        <span class="input_container_wrap">
                                            <span class="input_title">발주자 정보</span>
                                            <span class="input_container">
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">회원번호 (약사)</span>
                                                    <span class="input_con_sub">
                                                        <input type="text" placeholder="회원번호"
                                                            value="${bcncOrderVO.bcncNo }" readonly>
                                                    </span>
                                                </span>
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">요청자명</span>
                                                    <span class="input_con_sub">
                                                        <input type="text" placeholder="요청자명"
                                                            value="${bcncOrderVO.bcncVO.bcncParmacstNm }" readonly>
                                                    </span>
                                                </span>
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">약국명</span>
                                                    <span class="input_con_sub">
                                                        <input type="text" placeholder="약국명"
                                                            value="${bcncOrderVO.bcncVO.bcncNm }" readonly>
                                                    </span>
                                                </span>
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">연락처</span>
                                                    <span class="input_con_sub">
                                                        <input type="text" placeholder="연락처"
                                                            value="${bcncOrderVO.bcncVO.member.userMbtlnum }" readonly>
                                                    </span>
                                                </span>
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">이메일</span>
                                                    <span class="input_con_sub">
                                                        <input type="text" placeholder="이메일"
                                                            value="${bcncOrderVO.bcncVO.member.userEmail }" readonly>
                                                    </span>
                                                </span>
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">주소</span>
                                                    <span class="input_con_sub">
                                                        <input type="text" placeholder="주소"
                                                            value="${bcncOrderVO.bcncVO.bcncAdres } ${bcncOrderVO.bcncVO.bcncDetailAdres}"
                                                            readonly>
                                                    </span>
                                                </span>
                                            </span>
                                            <span class="input_text_container input_con_read">
                                                <span class="input_text_con input_con_full" style="margin-bottom: 0;">
                                                    <span class="input_con_name">발주요청사항</span>
                                                    <span class="input_text_sub">
                                                        <textarea placeholder="요청사항이 존재하지 않습니다." readonly
                                                            id="bcncOrderRequstCn">${bcncOrderVO.bcncOrderRequstCn}</textarea>
                                                    </span>
                                                </span>
                                            </span>
                                        </span>

                                        <span class="input_container_wrap ordering_request">
                                            <span class="input_title">
                                                발주 정보
                                                <span class="auto_delivery"
                                                    style="display: inline-block; float: right;  color: #da0000">
                                                    <c:if test="${not empty bcncOrderVO.atmcOrderBeginDe}">자동발주
                                                        ${bcncOrderVO.atmcOrderBeginDe}</c:if>
                                                </span>
                                            </span>
                                            <span class="order_list_wrap">
                                                <span class="input_con_name">
                                                    발주내역
                                                    <span class="order_list_num">
                                                        ORDER NUM : ${bcncOrderVO.bcncOrderNo}
                                                    </span>
                                                </span>
                                                <span class="order_list_container">
                                                    <span class="order_list_container_inner">
                                                        <c:set var="totalOrderQy" value="0" />
                                                        <c:set var="totalPrdlstSlePc" value="0" />
                                                        <c:set var="totalprdlstUntpc" value="0" />
                                                        <c:forEach items="${bcncOrderVO.bcncOrderDetailList}"
                                                            var="bcncOrderDetailVO">
                                                            <span class="order_list_con">
                                                                <span class="order_list_con_inner">
                                                                    <span class="order_list_con_name">
                                                                        [${bcncOrderDetailVO.mdcinSn}]
                                                                        ${bcncOrderDetailVO.prductNm} X
                                                                        ${bcncOrderDetailVO.bcncOrderQy}
                                                                    </span>
                                                                    <span class="order_list_con_sub">
                                                                        <span class="unit_price">
                                                                            (단가:개당 ${bcncOrderDetailVO.prdlstUntpc}원 X
                                                                            ${bcncOrderDetailVO.bcncOrderQy} =
                                                                            <fmt:formatNumber pattern="#,##0"
                                                                                value="${bcncOrderDetailVO.prdlstUntpc * bcncOrderDetailVO.bcncOrderQy}" />
                                                                            원)
                                                                        </span>
                                                                        <fmt:formatNumber pattern="#,##0"
                                                                            value="${bcncOrderDetailVO.prdlstSlePc * bcncOrderDetailVO.bcncOrderQy}" />
                                                                        원
                                                                    </span>
                                                                </span>
                                                                <c:choose>
                                                                    <c:when
                                                                        test="${bcncOrderDetailVO.totalInvntryQy > bcncOrderDetailVO.bcncOrderQy}">
                                                                        <span class="storage_stock_wrap">
                                                                            <span class="storage_stock">보유수량 :
                                                                                ${bcncOrderDetailVO.totalInvntryQy}</span>
                                                                            <span
                                                                                class="storage_stock_state">출고가능</span>
                                                                        </span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span
                                                                            class="storage_stock_wrap storage_stock_empty">
                                                                            <span class="storage_stock">보유수량 :
                                                                                ${bcncOrderDetailVO.totalInvntryQy}</span>
                                                                            <span
                                                                                class="storage_stock_state">재고부족</span>
                                                                        </span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </span>
                                                            <c:set var="totalOrderQy"
                                                                value="${totalOrderQy + bcncOrderDetailVO.bcncOrderQy }" />
                                                            <c:set var="totalPrdlstSlePc"
                                                                value="${totalPrdlstSlePc + bcncOrderDetailVO.prdlstSlePc }" />
                                                            <c:set var="totalprdlstUntpc"
                                                                value="${totalprdlstUntpc + bcncOrderDetailVO.prdlstUntpc }" />
                                                        </c:forEach>
                                                    </span>
                                                    <span class="order_list_con order_list_total">
                                                        <span class="order_list_con_name">총 수량</span>
                                                        <span class="order_list_con_sub">${totalOrderQy }개</span>
                                                    </span>
                                                    <span class="order_list_con order_list_total_price">
                                                        <span class="order_list_con_name">총 결제금액</span>
                                                        <span class="order_list_con_sub">
                                                            <fmt:formatNumber pattern="#,##0"
                                                                value="${bcncOrderVO.setleTotamt}" />원
                                                        </span>
                                                    </span>
                                                    <c:set var="bcncSetleMthd" value="" />
                                                    <c:set var="setlePc" value="0" />
                                                    <c:set var="usedPoint" value="0" />
                                                    <c:forEach items="${bcncOrderVO.bcncSetleVO.bcncSetleDetailList }"
                                                        var="bcncSetleDetailVO">
                                                        <c:if
                                                            test="${bcncSetleDetailVO.bcncSetleMthd.trim() eq '포인트결제'.trim() }">
                                                            <c:set var="usedPoint"
                                                                value="${bcncSetleDetailVO.setlePc }" />
                                                        </c:if>
                                                    </c:forEach>
                                                    <c:choose>
                                                        <c:when
                                                            test="${empty bcncOrderVO.bcncSetleVO.bcncSetleDetailList}">
                                                            <c:set var="bcncSetleMthd" value="후불결제" />
                                                            <c:set var="setlePc"
                                                                value="${bcncOrderVO.setleTotamt - usedPoint }" />
                                                        </c:when>
                                                        <c:otherwise>
                                                            <c:forEach
                                                                items="${bcncOrderVO.bcncSetleVO.bcncSetleDetailList }"
                                                                var="bcncSetleDetailVO">
                                                                <c:choose>
                                                                    <c:when
                                                                        test="${bcncSetleDetailVO.bcncSetleMthd.trim() eq '카카오페이'.trim()}">
                                                                        <c:set var="bcncSetleMthd" value="카카오페이" />
                                                                        <c:set var="setlePc"
                                                                            value="${bcncSetleDetailVO.setlePc}" />
                                                                    </c:when>
                                                                    <c:when
                                                                        test="${bcncSetleDetailVO.bcncSetleMthd.trim() eq '토스페이'.trim()}">
                                                                        <c:set var="bcncSetleMthd" value="토스페이" />
                                                                        <c:set var="setlePc"
                                                                            value="${bcncSetleDetailVO.setlePc}" />
                                                                    </c:when>
                                                                </c:choose>
                                                            </c:forEach>
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <span
                                                        class="order_list_con order_list_total_price order_list_total">
                                                        <span class="order_list_con_name">포인트사용</span>
                                                        <span class="order_list_con_sub">
                                                            <fmt:formatNumber pattern="#,##0" value="${usedPoint }" />원
                                                        </span>
                                                    </span>
                                                    <c:if test="${not empty bcncSetleMthd}">
                                                        <span class="order_list_con order_list_total_price">
                                                            <span class="order_list_con_name">${bcncSetleMthd }</span>
                                                            <span class="order_list_con_sub">
                                                                <fmt:formatNumber pattern="#,##0" value="${setlePc }" />
                                                                원
                                                            </span>
                                                        </span>
                                                    </c:if>
                                                    <span class="order_list_con order_list_total order_list_profit">
                                                        <span class="order_list_con_name">미수금 금액</span>
                                                        <span class="order_list_con_sub">
                                                            <fmt:formatNumber pattern="#,##0"
                                                                value="${bcncOrderVO.unclamtChangeAmount}" />원
                                                        </span>
                                                    </span>
                                                    <span class="order_list_con order_list_profit">
                                                        <span class="order_list_con_name">영업이익(판매가 - 단가)</span>
                                                        <span class="order_list_con_sub">
                                                            <fmt:formatNumber pattern="#,##0"
                                                                value="${totalPrdlstSlePc - totalprdlstUntpc}" />원
                                                        </span>
                                                    </span>
                                                </span>
                                            </span>
                                            <span class="input_container">
                                                <!--                                         <span class="input_con input_con_full input_con_read"> -->
                                                <!--                                             <span class="input_con_name">결제방식</span> -->
                                                <!--                                             <span class="input_con_sub"> -->
                                                <%-- <c:set var="bcncSetleMthd" value="" /> --%>
                                                <%-- <c:if test="${empty bcncOrderVO.bcncSetleVO.bcncSetleDetailList}">
                                                    --%>
                                                    <%-- <c:set var="bcncSetleMthd" value="후불결제" /> --%>
                                                    <%-- </c:if> --%>
                                                        <%-- <c:forEach
                                                            items="${bcncOrderVO.bcncSetleVO.bcncSetleDetailList }"
                                                            var="bcncSetleDetailVO"> --%>
                                                            <%-- <c:choose> --%>
                                                                <%-- <c:when
                                                                    test="${empty bcncSetleMthd and bcncSetleDetailVO.bcncSetleMthd.trim() eq '포인트결제'.trim()}">
                                                                    --%>
                                                                    <%-- <c:set var="bcncSetleMthd" value="포인트결제" />
                                                                    --%>
                                                                    <!-- 		                                            		결제 총액이 포인트 결제액보다 크면 후불결제로. -->
                                                                    <%-- <c:if
                                                                        test="${bcncOrderVO.setleTotamt > bcncSetleDetailVO.setlePc }">
                                                                        --%>
                                                                        <%-- <c:set var="bcncSetleMthd" value="후불결제" />
                                                                        --%>
                                                                        <%-- </c:if> --%>
                                                                            <%-- </c:when> --%>
                                                                                <%-- <c:when
                                                                                    test="${bcncSetleDetailVO.bcncSetleMthd.trim() eq '카카오페이'.trim()}">
                                                                                    --%>
                                                                                    <%-- <c:set var="bcncSetleMthd"
                                                                                        value="카카오페이" /> --%>
                                                                                    <%-- </c:when> --%>
                                                                                        <%-- <c:when
                                                                                            test="${bcncSetleDetailVO.bcncSetleMthd.trim() eq '토스페이'.trim()}">
                                                                                            --%>
                                                                                            <%-- <c:set
                                                                                                var="bcncSetleMthd"
                                                                                                value="토스페이" /> --%>
                                                                                            <%-- </c:when> --%>
                                                                                                <%-- </c:choose> --%>
                                                                                                    <%-- </c:forEach>
                                                                                                        --%>
                                                                                                        <%-- <input
                                                                                                            type="text"
                                                                                                            placeholder="결제방식"
                                                                                                            value="${bcncSetleMthd }"
                                                                                                            readonly />
                                                                                                        --%>
                                                                                                        <!--                                            	</span> -->
                                                                                                        <!--                                         </span> -->
                                                                                                        <c:if
                                                                                                            test="${not empty bcncOrderVO.bcncOrderCanclDtlsVO }">
                                                                                                            <span
                                                                                                                class="input_con input_con_full input_con_read">
                                                                                                                <span
                                                                                                                    class="input_con_name">취소사유</span>
                                                                                                                <span
                                                                                                                    class="input_con_sub">
                                                                                                                    <input
                                                                                                                        type="text"
                                                                                                                        placeholder="취소사유"
                                                                                                                        value="${bcncOrderVO.bcncOrderCanclDtlsVO.bcncCanclResnSj }"
                                                                                                                        readonly />
                                                                                                                </span>
                                                                                                                <span
                                                                                                                    class="input_con_memo">
                                                                                                                    ${bcncOrderVO.bcncOrderCanclDtlsVO.bcncCanclResn
                                                                                                                    }
                                                                                                                </span>
                                                                                                            </span>
                                                                                                        </c:if>
                                            </span>
                                        </span>
                                        <span class="input_container_wrap ordering_check">
                                            <span class="input_title">처리 정보</span>
                                            <span class="input_container">
                                                <span class="input_con input_con_full">
                                                    <span class="input_con_name">
                                                        처리상태
                                                        <c:if test="${not empty bcncOrderVO.bcncOrderRm }">
                                                            <span>반려처리일 : 2025년 7월 26일</span>
                                                        </c:if>
                                                    </span>
                                                    <span class="input_con_tab_wrap">
                                                        <span class="input_con_tab ordering_cancle 
                                                            <c:if test='${bcncOrderVO.bcncOrderSttus.trim() eq "
                                                            반려".trim()}'>
                                                            input_con_tab_on
                                                            </c:if>
                                                            <c:if test='${bcncOrderVO.bcncOrderSttus.trim() eq "취소".trim()
                                                             or bcncOrderVO.bcncOrderSttus.trim() eq "승인".trim()}'>
                                                                disabled
                                                            </c:if>">
                                                            반려
                                                        </span>
                                                        <span class="input_con_tab ordering_approval 
                                                        	<c:if test='${bcncOrderVO.bcncOrderSttus.trim() eq "
                                                            승인".trim() }'>
                                                            input_con_tab_on
                                                            </c:if>
                                                            <c:if test='${bcncOrderVO.bcncOrderSttus.trim() eq "취소".trim()
                                                             or bcncOrderVO.bcncOrderSttus.trim() eq "반려".trim()}'>
                                                                disabled
                                                            </c:if>">
                                                            승인
                                                        </span>
                                                    </span>
                                                    <span class="input_text_sub ordering_cancle_sub">
                                                        <textarea id="bcncOrderRm" placeholder="반려 내용을 입력해주세요." <c:if
                                                            test="${bcncOrderVO.bcncOrderSttus.trim() ne '요청'.trim()}">readonly</c:if>
                                                        placeholder="반려 내용을 입력해주세요." >${bcncOrderVO.bcncOrderRm }</textarea>
                                                    </span>
                                                    <span class="return_btn ordering_return_btn"  data-receiver="${bcncOrderVO.bcncVO.userNo}" <c:if
                                                        test='${bcncOrderVO.bcncOrderSttus.trim() ne " 요청".trim()}'>
                                                        style="display: none;"
                                                        </c:if>>
                                                        처리
                                                    </span>
                                                </span>
                                            </span>
                                        </span>
                                    </span>
                                </span>
                            </span>
                    </span>

                    <!-- 승인/반료에 대한 팝업 -->
                    <span class="text_popup text_popup_cancle">
                        <span class="text_popup_sub">발주 반려를 처리하시겠습니까?</span>
                        <span class="text_popup_btn_wrap">
                            <span class="text_popup_btn text_popup_btn_cancle">취소</span>
                            <span class="text_popup_btn text_popup_btn_result">확인</span>
                        </span>
                    </span>

                    <span class="text_popup text_popup_check">
                        <span class="text_popup_sub">발주 승인을 처리하시겠습니까?</span>
                        <span class="text_popup_btn_wrap">
                            <span class="text_popup_btn text_popup_btn_cancle">취소</span>
                            <span class="text_popup_btn text_popup_btn_result">확인</span>
                        </span>
                    </span>

                    <span class="text_popup text_popup_result">
                        <span class="text_popup_sub">
                            발주 승인이 완료되었습니다.
                            출고를 준비해주세요!
                        </span>
                        <span class="text_popup_btn_wrap">
                            <span class="text_popup_btn text_popup_btn_full text_popup_btn_result">확인</span>
                        </span>
                    </span>

                </body>
                
                
                
                <!-- SockJS / STOMP 라이브러리 추가 (없으면 추가) -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/sockjs-client/1.4.0/sockjs.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/stomp.js/2.3.3/stomp.min.js"></script>


                <script>
                    const csrfHeaderName = "${_csrf.headerName}";
                    const csrfToken = "${_csrf.token}";
                    $(function () {
                        const bcncOrderSttus = $(".input_con_tab_on").text().trim();
                        if (bcncOrderSttus == "반려") {
                            $(".ordering_cancle_sub").show();
                        }
                    });
                    $(".ordering_cancle").click(function () {
                        $(".input_con_tab").removeClass("input_con_tab_on");
                        $(this).addClass("input_con_tab_on");
                        $(".ordering_cancle_sub").show();
                    });
                    $(".ordering_approval").click(function () {
                        $(".input_con_tab").removeClass("input_con_tab_on");
                        $(this).addClass("input_con_tab_on");
                        $(".ordering_cancle_sub").hide();
                    });


                    //             // 옵션 목록 열기/닫기
                    //             $(".input_con_select").click(function () {
                    //                 $(".input_con_option_wrap").slideToggle();
                    //             });

                    //             // 옵션 클릭 시 텍스트 반영 + 목록 닫기
                    //             $(".input_con_option").click(function () {
                    //                 var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
                    //                 $(".input_con_select").text(selectedText); // 선택된 텍스트로 변경
                    //                 $(".input_con_option_wrap").slideUp(); // 옵션 목록 닫기
                    //             });
                    // 처리 버튼 클릭: 비동기 요청, 발주 관리 테이블 발주 상태, 발주 반려 사유 수정
                    document.querySelector(".ordering_return_btn").addEventListener("click", async function () {

                        const bcncOrderNo = "${bcncOrderVO.bcncOrderNo}";
                        let bcncOrderRm = document.querySelector("#bcncOrderRm").value.trim();
                        const bcncOrderSttus = document.querySelector(".input_con_tab_on").textContent.trim();
                        if (!bcncOrderSttus) {
                            alert("승인 여부를 선택해주세요.");
                            return;
                        }
                        if (bcncOrderSttus === "승인") {
                            bcncOrderRm = "";
                        }
                        //             	console.log("선택된 상태값 : ",bcncOrderSttus == "" ? "WhiteSpace":bcncOrderSttus);
                        //             	console.log("반려 사유 : ",bcncOrderRm == "" ? "WhiteSpace":bcncOrderRm);
                        const response = await fetch("/admin/ordering/api/bcncorder", {
                            method: "PUT",
                            headers: {
                                [csrfHeaderName]: csrfToken,
                                "Content-Type": "application/json;charset=utf-8"
                            },
                            body: JSON.stringify({
                                bcncOrderNo,
                                bcncOrderRm,
                                bcncOrderSttus
                            }),
                        });
                        const result = await response.json();
                        /* result = {
                            status : "success",
                        	
                        }
                        */
                        /* result = {
                            status : "failed",
                        	
                        }
                        */
//                         if (result.status == "success") {
//                             sendNtcnAfterSuccess(bcncOrderNo, bcncOrderSttus, document.querySelector(".ordering_return_btn").dataset.receiver);
//                             location.href = "/admin/orderingList";
//                             alert("발주 요청 처리 완료");
//                         } else {
//                             alert("발주 요청 처리 실패.\n다시 시도해주세요.");
//                         }
                        
                        if (result.status == "success") {
                        	  const rid = document.querySelector(".ordering_return_btn").dataset.receiver;
                        	  
                        	  
                        	  
                        	    // === 알림 푸시 (간단·안전 버전) ===
                        	    try {
                        	      const rid = String(document.querySelector(".ordering_return_btn").dataset.receiver || "").trim();
                        	      if (!rid) {
                        	        console.warn("알림 수신자(receiver) 없음. 푸시 생략");
                        	      } else {
                        	        // 연결 없으면 즉시 연결
                        	        if (!window.__stomp || !window.__stompConnected) {
                        	          window.__sock = new SockJS('/ws');
                        	          window.__stomp = Stomp.over(window.__sock);
                        	          window.__stomp.debug = null;
                        	          await new Promise(res => window.__stomp.connect({}, () => {
                        	            window.__stompConnected = true; 
                        	            res();
                        	          }));
                        	        }
                        	        // 발송
                        	        window.__stomp.send("/pub/ntcn/send", {}, JSON.stringify({
                        	          receiver: rid,
                        	          message: `발주(${bcncOrderNo})가 ${bcncOrderSttus} 처리되었습니다.`,
                        	          linkUrl: `/pharmacist/ordering/detail?bcncOrderNo=${bcncOrderNo}`
                        	        }));
                        	      }
                        	    } catch (e) {
                        	      console.warn("알림 푸시 실패(무시):", e);
                        	    }
                        	    // === /알림 푸시 ===

                        	  
                        	  
                        	  
                        	  
                        	  alert("발주 요청 처리 완료");
                        	  location.href = "/admin/orderingList";
                        	} else {
                        	  alert("발주 요청 처리 실패.\n다시 시도해주세요.");
                        	}

                    });
                </script>


            </html>