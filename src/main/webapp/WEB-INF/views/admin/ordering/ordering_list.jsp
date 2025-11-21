<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <!-- head태그 -->
    <%@include file="/WEB-INF/views/adminModule/head.jsp" %>
        <style>
            .section_table td.td_name_left {
                text-align: left;
            }

            .section_table td.td_price {
                text-align: right;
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
                                        <span class="tab_num"><span id="totalCount">４</span></span>
                                    </span>
                                    <span class="main_tab main_tab1">
                                        <span class="tab_name">요청</span>
                                        <span class="tab_num"><span id="requestCount">１</span></span>
                                    </span>
                                    <span class="main_tab main_tab1">
                                        <span class="tab_name">승인</span>
                                        <span class="tab_num"><span id="approveCount">１</span></span>
                                    </span>
                                    <span class="main_tab main_tab3">
                                        <span class="tab_name">반려</span>
                                        <span class="tab_num"><span id="rejectCount">１</span></span>
                                    </span>
                                    <span class="main_tab main_tab2">
                                        <span class="tab_name">취소</span>
                                        <span class="tab_num"><span id="cancleCount">１</span></span>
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
                                        <span class="search_select" id="stype">주문제품</span>
                                        <span class="search_option_wrap">
                                            <span class="search_option">발주번호</span>
                                            <span class="search_option">거래처명</span>
                                            <span class="search_option">대표자명</span>
                                            <span class="search_option">주문제품</span>
                                            <span class="search_option">결제방식</span>
                                        </span>
                                    </span>
                                    <span class="search_input">
                                        <input type="text" placeholder="검색어를 입력해주세요" id="sword">
                                    </span>
                                    <button type="button" class="search_btn"><img
                                            src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg"
                                            alt="검색"></button>
                                </span>
                            </span>
                        </span>


                        <span class="section_table_wrap">
                            <!-- content -->
                            <table class="section_table" cellspacing="0" cellpadding="0">
                                <thead>
                                    <tr>
                                        <td class="td_check td_check_all"><input type="checkbox"></td>
                                        <td class="td_wholePrice">발주번호</td>
                                        <td class="td_brand">거래처명</td>
                                        <td class="td_orderer">대표자명</td>
                                        <td class="td_name">주문제품</td>
                                        <td class="td_price">총 주문수량</td>
                                        <td class="td_price">총 금액 (원)</td>
                                        <td class="td_type">결제방식</td>
                                        <td class="td_price">포인트사용 (pt)</td>
                                        <td class="td_date">발주일자</td>
                                        <td class="td_state">상태</td>
                                        <td class="td_view">상세보기</td>
                                    </tr>
                                </thead>
                                <tbody id="orderingArea">
                                    <!--                                     <tr> -->
                                    <!--                                         <td class="td_check"><input type="checkbox"></td> -->
                                    <!--                                         <td class="td_wholePrice">PHRAM-ORD-000004</td> -->
                                    <!--                                         <td class="td_brand">대덕인재약국</td> -->
                                    <!--                                         <td class="td_orderer">박영하</td> -->
                                    <!--                                         <td class="td_name">타이레놀 외 15정</td> -->
                                    <!--                                         <td class="td_price">150</td> -->
                                    <!--                                         <td class="td_price">15,000,000원</td> -->
                                    <!--                                         <td class="td_type">카카오페이</td> -->
                                    <!--                                         <td class="td_price">100,000pt</td> -->
                                    <!--                                         <td class="td_date">2025.07.25</td> -->
                                    <!--                                         <td class="td_state"><span class="order_state1">요청</span></td> -->
                                    <!--                                         <td class="td_view"> -->
                                    <!--                                         	<button type="button" onclick="orderingDetail()"> -->
                                    <%-- <img
                                        src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg"
                                        alt="상세보기"> --%>
                                        <!--                                        		</button> -->
                                        <!--                                       	</td> -->
                                        <!--                                     </tr> -->

                                </tbody>
                            </table>
                        </span>

                        <!-- pagingnation -->
                        <span class="section_page_wrap">
                            <span class="section_page_inner" id="pagingArea">
                                <span class="section_page page_off page_prev">이전</span>
                                <span class="section_page page_on">1</span>
                                <span class="section_page">2</span>
                                <span class="section_page">3</span>
                                <span class="section_page">4</span>
                                <span class="section_page">5</span>
                                <span class="section_page page_next">다음</span>
                            </span>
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
            src="${pageContext.request.contextPath}/resources/admin/js/ordering/OrderingList_UI_Rendering.js"></script>
        <script
            src="${pageContext.request.contextPath}/resources/admin/js/ordering/OrderingList_API_Service.js"></script>
        <script src="${pageContext.request.contextPath}/resources/admin/js/ordering/OrderingList_UI_Events.js"></script>

    </html>