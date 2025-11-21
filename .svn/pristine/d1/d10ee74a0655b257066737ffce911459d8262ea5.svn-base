<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html>

            <!-- head태그 -->
            <%@include file="/WEB-INF/views/adminModule/head.jsp" %>
                <style>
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

                    .delivery_btn.disabled {
                        color: #ccc;
                        /* 회색 텍스트로 비활성화 느낌 */
                        pointer-events: none;
                        /* 클릭 이벤트 무시 */
                        cursor: default;
                        /* 기본 커서로 변경 */
                        /*                         opacity: 0.5; */
                        /* 투명도 조절로 비활성화 효과 */
                        user-select: none;
                        /* 텍스트 선택 방지 */
                    }

                    .storage_popup_btn {
                        cursor: pointer;
                    }
                </style>

                <body>
                    <c:set var="dlivyVO" value="${data.dlivyVO}" />
                    <c:set var="bcncVO" value="${dlivyVO.bcncVO}" />
                    <c:set var="bcncOrderDetailList" value="${data.bcncOrderDetailList}" />
                    <c:set var="dlivyDetailList" value="${data.dlivyDetailList}" />
                    <span class="wrap">
                        <!-- menu(header) -->
                        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>


                            <!-- section -->
                            <span class="section_wrap">
                                <span class="section_title_wrap">
                                    <span class="section_title">출고관리</span>
                                    <span class="order_state_info_wrap">
                                        <span
                                            class="order_state_info order_state_info1 <c:if test='${dlivyVO.dlivySttus.trim() eq "
                                            출고대기".trim() }'>order_state_info_on</c:if>">출고대기</span>
                                        <span
                                            class="order_state_info order_state_info1 <c:if test='${dlivyVO.dlivySttus.trim() eq "
                                            출고완료".trim() }'>order_state_info_on</c:if>">출고완료</span>
                                        <span
                                            class="order_state_info order_state_info4 <c:if test='${dlivyVO.dlivySttus.trim() eq "
                                            배송완료".trim() }'>order_state_info_on</c:if>">배송완료</span>
                                    </span>
                                    <span class="section_btn_wrap">
                                        <button type="button" class="del_btn" id="save_btn" 
                                            <c:if test="${dlivyVO.dlivySttus.trim() ne '출고완료'}">style="display:none;"</c:if>
                                        >배송정보 저장</button>
                                        <button type="button" class="add_btn" onclick="location.href='/admin/deliveryList'">목록으로</button>
                                    </span>
                                </span>

                                <span class="section_info_wrap">
                                    <span class="drug_info_wrap">
                                        <span class="drug_info_top">
                                            <input type="hidden" id="dlivyNo" value="${dlivyVO.dlivyNo}" />
                                            <input type="hidden" id="bcncOrderNo" value="${dlivyVO.dlivyRequstNo}"/>
                                            <span class="drug_info_code">DELIVERY NUM : ${dlivyVO.dlivyNo}</span>
                                            <span class="drug_info_date">출고일자 :
                                            <c:choose>
                                                <c:when test="${not empty dlivyVO.dlivyDt}">
                                                    <fmt:formatDate value='${dlivyVO.dlivyDt}' pattern='yyyy-MM-dd'/>
                                                </c:when>
                                                <c:otherwise>
                                                    미출고
                                                </c:otherwise>
                                            </c:choose>
                                            </span>
                                        </span>
                                        <span class="input_container_wrap">
                                            <span class="input_title">배송지정보</span>
                                            <span class="input_container">
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">회원번호 (약사)</span>
                                                    <span class="input_con_sub"><input type="text" placeholder="회원번호" value="${bcncVO.bcncNo}" readonly></span>
                                                </span>
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">받는사람</span>
                                                    <span class="input_con_sub"><input type="text" placeholder="받는사람" value="${bcncVO.bcncParmacstNm}" readonly></span>
                                                </span>
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">거래처명</span>
                                                    <span class="input_con_sub"><input type="text" placeholder="거래처명" value="${bcncVO.bcncNm}" readonly></span>
                                                </span>
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">연락처</span>
                                                    <span class="input_con_sub"><input type="text" placeholder="연락처" value="${dlivyVO.userMbtlnum}" readonly></span>
                                                </span>
                                                <span class="input_con input_con_full input_con_read">
                                                    <span class="input_con_name">주소</span>
                                                    <span class="input_con_sub"><input type="text" placeholder="주소" value="${bcncVO.bcncAdres} ${bcncVO.bcncDetailAdres != null ? bcncVO.bcncDetailAdres : ''}" readonly></span>
                                                </span>
                                            </span>
                                            <span class="input_text_container input_con_read">
                                                <span class="input_text_con input_con_full" style="margin-bottom: 0;">
                                                    <span class="input_con_name">발주요청사항</span>
                                                    <span class="input_text_sub">
                                                        <textarea placeholder="요청사항 없음" readonly>${dlivyVO.bcncOrderRequstCn}</textarea>
                                                    </span>
                                                </span>
                                            </span>
                                        </span>
                                        <!-- 출고 정보 영역 -->
                                        <span class="input_container_wrap delivery_request">
                                            <span class="input_title">출고정보</span>
                                            <span class="order_list_wrap">
                                                <span class="input_con_name">출고상세 <span>총 약품 수 : ${bcncOrderDetailList.size()}</span></span>
                                                <span class="delivery_wrap">
                                                    <span class="delivery_container">
                                                        <c:forEach items="${bcncOrderDetailList}" var="bcncOrderDetailVO">
                                                            <span class="delivery_con <c:if test='${dlivyVO.dlivySttus.trim() eq " 출고대기".trim() }'>delivery_con_shortage</c:if>">
                                                                <span class="delivery_info">
                                                                    <input type="hidden" class="dlivy_prduct_no" value="${bcncOrderDetailVO.prductNo}" />
                                                                    <input type="hidden" class="dlivy_dlivy_qty" value="${bcncOrderDetailVO.bcncOrderQy}" />
                                                                    <input type="hidden" class="dlivy_remain_qty" value="${bcncOrderDetailVO.bcncOrderQy}" />
                                                                    <span class="delivery_id">
                                                                        품목기준코드 ${bcncOrderDetailVO.mdcinSn }
                                                                        <span class="delivery_num_name">수량</span>
                                                                    </span>
                                                                    <span class="delivery_name">
                                                                        ${bcncOrderDetailVO.prductNm}
                                                                        <span class="delivery_num">
                                                                            ${bcncOrderDetailVO.bcncOrderQy}
                                                                        </span>
                                                                    </span>
                                                                </span>
                                                                <c:choose>
                                                                    <c:when test='${dlivyVO.dlivySttus.trim() eq "출고대기".trim() }'>
                                                                        <span class="delivery_btn delivery_btn_on" data-prduct-no="${bcncOrderDetailVO.prductNo}"
                                                                            >출고진행할 창고와 재고를 선택해주세요.
                                                                        </span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span class="delivery_btn disabled" data-prduct-no="${bcncOrderDetailVO.prductNo}"
                                                                            >출고완료</span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                                <!-- 출고 완료 시 출고된 정보 렌더링 영역 -->
                                                                <span class="delivery_storage_info_wrap">
                                                                    <c:forEach items="${data.dlivyDetailList }" var="dlivyDetailVO">
                                                                        <c:if test='${bcncOrderDetailVO.prductNo == dlivyDetailVO.prductNo}'>
                                                                            <span class="delivery_storage_info">
                                                                                <input type="hidden" class="delivery_storage_lot_no" value="${dlivyDetailVO.lotNo}"/>
                                                                                <input type="hidden" class="delivery_storage_wrhous_no" value="${dlivyDetailVO.wrhousNo}" />
                                                                                <input type="hidden" class="delivery_storage_wrhous_nm" value="${dlivyDetailVO.wrhousNm}" />
                                                                                <span class="delivery_storage_info_name"
                                                                                    >${dlivyDetailVO.wrhousNm}</span>
                                                                                <span class="delivery_storage_info_num">${dlivyDetailVO.dlivyQy}</span>
                                                                            </span>
                                                                        </c:if>
                                                                    </c:forEach>
                                                                </span>
                                                                <span class="delivery_info_notice" 
                                                                    <c:if test='${dlivyVO.dlivySttus.trim() ne "출고대기".trim() }'>style="display:none;"</c:if>
                                                                    >발주요청 수량보다 선택된 출고수량이 적습니다!
                                                                </span>
                                                            </span>
                                                        </c:forEach>
                                                    </span>
                                                </span>
                                            </span>
                                        </span>
                                        <span class="input_container_wrap delivery_check">
                                            <!-- 우상단 처리정보 영역 -->
                                            <span class="delivery_check_wrap">
                                                <span class="input_title">처리정보</span>
                                                <span class="input_container">
                                                    <span class="input_con input_con_full">
                                                        <span class="input_con_name">
                                                            출고확인
                                                            <span>발주요청일자 : <fmt:formatDate value="${dlivyVO.bcncOrderDt}" pattern="yyyy-MM-dd" /></span>
                                                        </span>
                                                        <span class="delivery_check_table_wrap">
                                                            <table class="delivery_check_table" cellspacing="0" cellpadding="0">
                                                                <thead>
                                                                    <tr>
                                                                        <td class="td_num">품목</td>
                                                                        <td class="td_name">약품명</td>
                                                                        <td class="td_qty">요청수량</td>
                                                                        <td class="td_qty">출고수량</td>
                                                                    </tr>
                                                                </thead>
                                                                <tbody id="dlivy_check_tbody">
                                                                    <c:forEach items="${bcncOrderDetailList}" var="bcncOrderDetailVO" varStatus="status">
                                                                        <tr>
                                                                            <td class="td_num">
                                                                                ${status.index + 1}
                                                                                <input type="hidden" class="dlivy_check_prductNo" value="${bcncOrderDetailVO.prductNo}" />
                                                                            </td>
                                                                            <td class="td_name">
                                                                                ${bcncOrderDetailVO.prductNm}</td>
                                                                            <td class="td_qty">
                                                                                ${bcncOrderDetailVO.bcncOrderQy}</td>
                                                                            <td class="td_qty dlivy_qty 
                                                                                <c:if test='${bcncOrderDetailVO.dlivyQy == 0}'>not_qty</c:if>"
                                                                                >${bcncOrderDetailVO.dlivyQy}</td>
                                                                        </tr>
                                                                    </c:forEach>
                                                                    <!--                                                                     <tr class="not_qty_wrap"> -->
                                                                    <!--                                                                         <td class="td_num">2</td> -->
                                                                    <!--                                                                         <td class="td_name">타이레놀정500밀리그람</td>   -->
                                                                    <!--                                                                         <td class="td_qty">100</td>   -->
                                                                    <!--                                                                         <td class="td_qty not_qty">90</td>   -->
                                                                    <!--                                                                     </tr> -->
                                                                </tbody>
                                                            </table>
                                                            <span class="delivery_check_table_notice" 
                                                                <c:if test='${dlivyVO.dlivySttus.trim() ne "출고대기".trim() }'>style="display:none;"</c:if>
                                                                >요청수량과 일치하지 않은 출고수량이 있습니다
                                                                두 수량이 일치해야 출고요청이 가능합니다!
                                                            </span>
                                                        </span>
                                                    </span>
                                                </span>
                                            </span>

                                            <span class="return_btn ordering_return_btn disabled" id="ordering_return_btn">출고요청</span>
                                            <c:if test="${dlivyVO.dlivySttus ne '출고대기'}">
                                                <span class="delivery_check_wrap" id="delivery_status" style="margin-top: 25px; padding-top: 25px; border-top: 5px solid #eee;">
                                                    <span class="input_title">배송상태</span>
                                                        <span class="input_container">
                                                            <span class="input_con input_con_half">
                                                                <span class="input_con_name">출고번호: ${dlivyVO.dlivyNo}</span>
                                                                <span class="input_con_sub">
                                                                    <span class="input_con_select_wrap">
                                                                        <span class="input_con_select">
                                                                            <c:choose>
                                                                                <c:when test="${not empty dlivyVO.dlvySttus}">
                                                                                    ${dlivyVO.dlvySttus}
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    배송전
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                            <img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg" alt="선택하기" />
                                                                        </span>
                                                                        <span class="input_con_option_wrap">
                                                                            <span class="input_con_option">배송전</span>
                                                                            <span class="input_con_option">배송중</span>
                                                                            <span class="input_con_option">배송완료</span>
                                                                        </span>
                                                                    </span>
                                                                </span>
                                                            </span>
                                                            <span class="input_con input_con_half">
                                                                <span class="input_con_name">송장번호</span>
                                                                <span class="input_con_sub">
                                                                    <input type="text" placeholder="송장번호" value="${dlivyVO.dlvyInvcNo}" id="dlvy_invc_no" maxlength="14"/>
                                                                </span>
                                                            </span>
                                                        </span>
                                                </span>
                                            </c:if>
                                        </span>
                                    </span>
                                </span>
                            </span>
                    </span>
                    <!-- 팝업 영역 -->
                    <span class="storage_popup">
                        <span class="storage_popup_top">
                            <span class="storage_popup_title">'어린이타이레놀산160밀리그램' 출고지 설정</span>
                            <input type="hidden" id="storage_popup_prduct_no" />
                            <span class="storage_popup_img storage_popup_close">
                                <img src="${pageContext.request.contextPath}/resources/admin/img/icon/cancle.svg" alt="닫기">
                            </span>
                        </span>
                        <!-- 창고 목록 영역 -->
                        <span class="storage_popup_tab_wrap" id="storage_popup_tab_wrap">
                            <span class="storage_popup_tab storage_popup_tab_on">
                                <span class="storage_popup_name">대전 HUB</span>
                                <span class="storage_popup_addr">대전광역시 대덕구 회덕동 신탄진로 1</span>
                            </span>
                        </span>
                        <span class="storage_popup_table_wrap">
                            <span class="storage_popup_table">
                                <span class="delivery_check_table_wrap">
                                    <table class="delivery_check_table" cellspacing="0" cellpadding="0">
                                        <thead>
                                            <tr>
                                                <td class="td_name">로트번호 / 유효기간</td>
                                                <td class="td_qty">보유수량</td>
                                                <td class="td_qty">출고수량</td>
                                                <td class="td_btn">선택</td>
                                            </tr>
                                        </thead>
                                    </table>
                                </span>
                                <span class="delivery_check_table_wrap">
                                    <table class="delivery_check_table" cellspacing="0" cellpadding="0">
                                        <!-- 재고 목록 영역 -->
                                        <tbody id="delivery_check_tbody">
                                            <tr>
                                                <td class="td_name">20271225 / 2025.10.15</td>
                                                <td class="td_qty">100</td>
                                                <td class="td_qty"><input type="text" placeholder="수량기입"></td>
                                                <td class="td_btn">
                                                    <button type="button">
                                                        <img src="${pageContext.request.contextPath}/resources/admin/img/icon/delivery.svg" alt="출고선택">
                                                    </button>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </span>
                            </span>
                        </span>
                        <!-- 선택된 재고 목록 영역 -->
                        <span class="storage_popup_select_wrap" id="storage_popup_select_wrap">
                            <span class="storage_popup_select">
                                <span class="storage_popup_select_sub">대전 HUB / 20271225 / 60개</span>
                                <span class="storage_popup_select_delete">
                                    <span>
                                        <img src="${pageContext.request.contextPath}/resources/admin/img/icon/cancle_w.svg" alt="취소">
                                    </span>
                                </span>
                            </span>
                        </span>
                        <span class="storage_popup_qty_wrap">
                            <span>전체 출고 수량 (개): </span>
                            <span class="storage_popup_total_qty">0</span>
                            <br />
                            <span>재고 지정 출고 수량 (개): </span>
                            <span class="storage_popup_dlivy_qty">0</span>
                            <br />
                            <span>재고 미지정 출고 수량 (개): </span>
                            <span class="storage_popup_remain_qty">0</span>
                        </span>
                        <span class="storage_popup_btn"><span>설정하기</span></span>
                    </span>

                    <!-- 승인/반료에 대한 팝업 -->
                    <span class="text_popup text_popup_cancle">
                        <span class="text_popup_sub">출고요청을 진행하시겠습니까?</span>
                        <span class="text_popup_btn_wrap">
                            <span class="text_popup_btn text_popup_btn_cancle">취소</span>
                            <span class="text_popup_btn text_popup_btn_result">확인</span>
                        </span>
                    </span>

                    <span class="text_popup text_popup_result">
                        <span class="text_popup_sub">출고요청이 완료되었습니다</span>
                        <span class="text_popup_btn_wrap">
                            <span class="text_popup_btn text_popup_btn_full text_popup_btn_result">확인</span>
                        </span>
                    </span>

                </body>
                <script>
                    window.addEventListener('beforeunload', function () {
                        sessionStorage.clear();
                    });
                    const csrfHeaderName = "${_csrf.headerName}";
                    const csrfToken = "${_csrf.token}";
                    const contextPath = "${pageContext.request.contextPath}";
                    $(function () {
                    	const dlvyInvcNo = document.querySelector("#dlvy_invc_no");
                        const currentYear = new Date().getFullYear();
                        const currentMonth = new Date().getMonth();
                        const currentDay = new Date().getDay();
                        $(".input_calendar_selected").datepicker({
                            dateFormat: "yy-mm-dd",  // 원하는 날짜 포맷으로 설정 (예: 2027-09-01)
                            changeMonth: true,       // 월 선택 가능
                            changeYear: true,        // 년도 선택 가능
                            showButtonPanel: true,   // 하단 버튼 표시 (오늘, 닫기 등)
                            yearRange: `${currentYear}:${currentYear + 10}`,  // 선택 가능한 연도 범위 설정
                            defaultDate: new Date(currentYear, currentMonth, currentDay)
                        });
                        dlvyInvcNo.addEventListener("input",function(e){
                            let value = e.target.value;

                            // 숫자만 추출
                            value = value.replace(/\D/g,"");

                            // 최대 12자리만 허용
                            if(value.length > 14){
                                value = value.substr(0,15);
                            }

                            // ####-####-#### 형태로 변환하기
                            const parts = [];
                            if (value.length > 0){ parts.push(value.slice(0,4));}
                            if (value.length > 4){ parts.push(value.slice(4,8));}
                            if (value.length > 8){ parts.push(value.slice(8,12));}

                            // 완성하기
                            e.target.value = parts.join("-");

                        });
                    });



                </script>
                <script
                    src="${pageContext.request.contextPath}/resources/admin/js/delivery/detail/DeliveryDetail_UI_Rendering.js"></script>
                <script
                    src="${pageContext.request.contextPath}/resources/admin/js/delivery/detail/DeliveryDetail_API_Service.js"></script>
                <script
                    src="${pageContext.request.contextPath}/resources/admin/js/delivery/detail/DeliveryDetail_UI_Events.js"></script>


            </html>