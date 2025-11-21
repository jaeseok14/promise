<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <!-- head태그 -->
    <%@include file="/WEB-INF/views/adminModule/head.jsp" %>
        <style>
            .section_table td.td_name_left {
                text-align: left;
            }
        </style>

        <body>

            <span class="wrap">
                <!-- menu(header) -->
                <%@include file="/WEB-INF/views/adminModule/header.jsp" %>

                    <!-- section -->
                    <span class="section_wrap">
                        <span class="section_title_wrap">
                            <span class="section_title">출고관리</span>
                            <span class="section_btn_wrap">
<!--                                 <button type="button" class="export_btn" style="margin-right: 0;"> -->
<!--                                     <span class="export_img"><img -->
<%--                                             src="${pageContext.request.contextPath}/resources/admin/img/icon/download.svg" --%>
<!--                                             alt="Excel 다운로드"></span> -->
<!--                                     <span class="export_name">Excel 다운로드</span> -->
<!--                                 </button> -->
                            </span>
                        </span>

                        <!-- filter -->
                        <span class="section_filter_wrap">
                            <span class="section_filter_top">
                                <span class="main_tab_wrap">
                                    <span class="main_tab main_tab_on main_tab_all">
                                        <span class="tab_name">전체</span>
                                        <span class="tab_num"><span id='totalCount'>4</span></span>
                                    </span>
                                    <span class="main_tab main_tab1">
                                        <span class="tab_name">출고대기</span>
                                        <span class="tab_num"><span id='pendingCount'>1</span></span>
                                    </span>
                                    <span class="main_tab main_tab1">
                                        <span class="tab_name">출고완료</span>
                                        <span class="tab_num"><span id='completedCount'>1</span></span>
                                    </span>
                                    <span class="main_tab main_tab2">
                                        <span class="tab_name">배송완료</span>
                                        <span class="tab_num"><span id='deliveredCount'>1</span></span>
                                    </span>
                                </span>
                                <!-- 기간 입력 필드(추가) 시작 -->
                                <span class="search_date_wrap">
                                    <input type="text" class="input_calendar_selected" id="startDe" placeholder="시작일"
                                        readonly>
                                    ~
                                    <input type="text" class="input_calendar_selected" id="endDe" placeholder="종료일"
                                        readonly>
                                </span>
                                <!-- 기간 입력 필드(추가) 끝 -->
                                <span class="section_search_wrap">
                                    <span class="search_select_wrap">
                                        <span class="search_select" id="stype">거래처명</span>
                                        <span class="search_option_wrap">
                                            <span class="search_option">출고번호</span>
                                            <span class="search_option">거래처명</span>
                                            <span class="search_option">대표자명</span>
                                            <span class="search_option">배송주소</span>
                                        </span>
                                    </span>
                                    <span class="search_input">
                                        <input type="text" placeholder="검색어를 입력해주세요" id="sword">
                                    </span>
                                    <button type="button" class="search_btn">
                                        <img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg"
                                            alt="검색">
                                    </button>
                                </span>
                            </span>
                        </span>


                        <span class="section_table_wrap">
                            <!-- content -->
                            <table class="section_table" cellspacing="0" cellpadding="0">
                                <thead>
                                    <tr>
                                        <td class="td_check td_check_all"><input type="checkbox"></td>
                                        <td class="td_brand">출고번호</td>
                                        <td class="td_brand">거래처명</td>
                                        <td class="td_orderer">대표자명</td>
                                        <td class="td_name">배송주소</td>
                                        <td class="td_price">총 출고수량</td>
                                        <td class="td_date">발주일자</td>
                                        <td class="td_date">출고일자</td>
                                        <td class="td_state">상태</td>
                                        <td class="td_view">상세보기</td>
                                    </tr>
                                </thead>
                                <tbody id="deliveryArea">
                                    <tr>
                                        <td colspan="10" class="">조회 가능한 출고 목록이 존재하지 않습니다.</td>
                                    </tr>
                                    <!--                                     <tr> -->
                                    <!--                                         <td class="td_check"><input type="checkbox"></td> -->
                                    <!--                                         <td class="td_brand">SH20250824-004-PH01</td> -->
                                    <!--                                         <td class="td_brand">대덕인재약국</td> -->
                                    <!--                                         <td class="td_orderer">박영하</td> -->
                                    <!--                                         <td class="td_name td_name_left">대전광역시 중구 계룡로 846, 1층</td> -->
                                    <!--                                         <td class="td_price">700</td> -->
                                    <!--                                         <td class="td_date">2025.07.24</td> -->
                                    <!--                                         <td class="td_date">-</td> -->
                                    <!--                                         <td class="td_state"><span class="order_state1">출고대기</span></td> -->
                                    <!--                                         <td class="td_view"> -->
                                    <!--                                             <button type="button" class="detailBtn" data-dlivy-no="27"> -->
                                    <%-- <img
                                        src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg"
                                        --%>
                                        <!--                                                     alt="상세보기"> -->
                                        <!--                                             </button> -->
                                        <!--                                         </td> -->
                                        <!--                                     </tr> -->
                                        <!--                                     <tr> -->
                                        <!--                                         <td class="td_check"><input type="checkbox"></td> -->
                                        <!--                                         <td class="td_brand">SH20250823-003-PH01</td> -->
                                        <!--                                         <td class="td_brand">대덕인재약국</td> -->
                                        <!--                                         <td class="td_orderer">박영하</td> -->
                                        <!--                                         <td class="td_name td_name_left">대전광역시 중구 계룡로 846, 1층</td> -->
                                        <!--                                         <td class="td_price">540</td> -->
                                        <!--                                         <td class="td_date">2025.07.24</td> -->
                                        <!--                                         <td class="td_date">2025.07.25</td> -->
                                        <!--                                         <td class="td_state"><span class="order_state1">출고요청</span></td> -->
                                        <!--                                         <td class="td_view"><button type="button" onclick="deliveryDetail()"><img -->
                                        <%-- src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg"
                                            --%>
                                            <!--                                                     alt="상세보기"></button></td> -->
                                            <!--                                     </tr> -->
                                            <!--                                     <tr> -->
                                            <!--                                         <td class="td_check"><input type="checkbox"></td> -->
                                            <!--                                         <td class="td_brand">SH20250821-001-PH01</td> -->
                                            <!--                                         <td class="td_brand">대덕인재약국</td> -->
                                            <!--                                         <td class="td_orderer">박영하</td> -->
                                            <!--                                         <td class="td_name td_name_left">대전광역시 중구 계룡로 846, 1층</td> -->
                                            <!--                                         <td class="td_price">460</td> -->
                                            <!--                                         <td class="td_date">2025.07.24</td> -->
                                            <!--                                         <td class="td_date">2025.07.25</td> -->
                                            <!--                                         <td class="td_state"><span class="order_state4">배송완료</span></td> -->
                                            <!--                                         <td class="td_view"><button type="button" onclick="deliveryDetail()"><img -->
                                            <%-- src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg"
                                                --%>
                                                <!--                                                     alt="상세보기"></button></td> -->
                                                <!--                                     </tr> -->
                                </tbody>
                            </table>
                        </span>

                        <!-- pagingnation -->
                        <span class="section_page_wrap">
                            <span class="section_page_inner" id="pagingArea">
                                <!-- <span class="section_page page_off page_prev">이전</span>
                                <span class="section_page page_on">1</span>
                                <span class="section_page">2</span>
                                <span class="section_page">3</span>
                                <span class="section_page">4</span>
                                <span class="section_page">5</span>
                                <span class="section_page page_next">다음</span>
                            </span> -->
                            </span>
                        </span>
                    </span>

        </body>
        <script>
            const csrfHeaderName = "${_csrf.headerName}";
            const csrfToken = "${_csrf.token}";
            const contextPath = "${pageContext.request.contextPath}";
            $(function () {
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
            });
        </script>
        <script
            src="${pageContext.request.contextPath}/resources/admin/js/delivery/list/DeliveryList_UI_Rendering.js"></script>
        <script
            src="${pageContext.request.contextPath}/resources/admin/js/delivery/list/DeliveryList_API_Service.js"></script>
        <script
            src="${pageContext.request.contextPath}/resources/admin/js/delivery/list/DeliveryList_UI_Events.js"></script>

    </html>