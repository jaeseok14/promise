<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
                <!DOCTYPE html>
                <html>

                <!-- head태그 -->
                <%@include file="/WEB-INF/views/adminModule/head.jsp" %>
                    <style>
                        .section_table td.td_name_left {
                            text-align: left;
                        }

                        td.td_center {
                            text-align: center;
                        }

                        td.td_number {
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
                                        <!-- 상태에 따라 약품추가/약품수정 -->
                                        <span class="section_title">창고관리</span>
                                        <span class="section_btn_wrap">
                                            <button type="button" class="del_btn" onclick="delStorage()">삭제</button>
                                            <button type="button" class="add_btn" onclick="updStorage()">저장</button>
                                        </span>
                                    </span>

                                    <span class="section_info_wrap">
                                        <span class="drug_info_wrap">
                                            <!-- 창고 정보 헤더 -->
                                            <span class="drug_info_top">
                                                <input type="hidden" value="${storage.wrhousNo}" id="wrhousNo" />
                                                <span class="drug_info_code">STORAGE NUM : ${storage.wrhousNo}</span>
                                                <span class="storage_btn_wrap">
<!--                                                     <button type="button" class="export_btn" -->
<!--                                                         style="margin-right: 0; border-radius: 5px; margin-right: 5px;"> -->
<!--                                                         <span class="export_img"><img -->
<%--                                                                 src="${pageContext.request.contextPath}/resources/admin/img/icon/download.svg" --%>
<!--                                                                 alt="약품 일괄등록"></span> -->
<!--                                                         <span class="export_name">약품 일괄등록</span> -->
<!--                                                     </button> -->
                                                    <span class="storage_btn storage_btn1">약품 추가</span>
                                                    <span class="storage_btn storage_btn2">위치 추가</span>
                                                </span>
                                            </span>
                                            <!-- 창고 정보 -->
                                            <span class="input_container_wrap storage_info_wrap">
                                                <span class="input_title">
                                                    창고 정보
                                                    <span class="storage_date">
                                                        <c:set var="wrhousDe" value="${storage.wrhousDe}" />
                                                        창고 등록일 :
                                                        ${fn:substring(wrhousDe, 0, 4)}년
                                                        ${fn:substring(wrhousDe, 4, 6)}월
                                                        ${fn:substring(wrhousDe, 6, 8)}일
                                                    </span>
                                                </span>
                                                <span class="input_container">
                                                    <span class="input_con input_con_full">
                                                        <span class="input_con_name">창고 사용여부</span>
                                                        <span class="input_con_sub">
                                                            <span class="input_con_select_wrap">
                                                                <span class="input_con_select" id="wrhousSttus">
                                                                    ${storage.wrhousSttus}
                                                                    <img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg"
                                                                        alt="선택하기" />
                                                                </span>
                                                                <span class="input_con_option_wrap">
                                                                    <span class="input_con_option">사용</span>
                                                                    <span class="input_con_option">폐쇄</span>
                                                                </span>
                                                            </span>
                                                        </span>
                                                    </span>

                                                    <span class="input_con input_con_full">
                                                        <span class="input_con_name">창고명</span>
                                                        <span class="input_con_sub">
                                                            <input type="text" placeholder="창고명"
                                                                value="${storage.wrhousNm}" id="wrhousNm">
                                                        </span>
                                                    </span>
                                                    <span class="input_con input_con_full" style="position: relative;">
                                                        <span class="input_con_name">창고 관리자</span>
                                                        <!-- 선택 시 input type="hidden"에 userNo 정보도 입력해야함. -->
                                                        <span class="input_con_sub manager_change">
                                                            <input type="hidden" id="userNo"
                                                                value="${storage.userNo}" />
                                                            <input type="text" placeholder="창고 관리자"
                                                                value="${storage.userNm}" id="userNm" readonly />
                                                        </span>
                                                        <!-- 비동기 요청으로 관리자 명단 입력해야함 -->
                                                        <span class="manager_change_wrap">
                                                            <span class="manager_change_title">창고관리자 변경</span>
                                                            <span class="manager_change_container">
                                                                <span class="manager_change_con">
                                                                    <span class="manager_change_id">영업부</span>
                                                                    <span class="manager_change_name">박영하</span>
                                                                </span>
                                                                <span class="manager_change_con">
                                                                    <span class="manager_change_id">영업부</span>
                                                                    <span class="manager_change_name">이재석</span>
                                                                </span>
                                                                <span class="manager_change_con">
                                                                    <span class="manager_change_id">영업부</span>
                                                                    <span class="manager_change_name">추승완</span>
                                                                </span>
                                                            </span>
                                                        </span>
                                                    </span>
                                                    <!-- 관리자 선택 시 해당 관리자의 연락처로 값 변경해야함 -->
                                                    <!-- 초기값은 WrhousVO에 관리자 연락처 필드 추가해서 한번에 조회하거나, userNo 정보를 비동기 요청으로 연락처 조회해와야 함-->
                                                    <span class="input_con input_con_full">
                                                        <span class="input_con_name">관리자 연락처</span>
                                                        <span class="input_con_sub">
                                                            <c:set var="userMbtlnum" value="${storage.userMbtlnum}" />
                                                            <c:set var="formattedMbtlnum"
                                                                value="${fn:substring(userMbtlnum, 0, 3)}-${fn:substring(userMbtlnum, 3, 7)}-${fn:substring(userMbtlnum, 7,11)}" />
                                                            <input type="text" placeholder="관리자 연락처"
                                                                value="${formattedMbtlnum}" id="userMbtlnum" readonly>
                                                        </span>
                                                    </span>
                                                    <!-- 주소 API로 정보 수정 필요-->
                                                    <span class="input_con input_con_full">
                                                        <span class="input_con_name">창고 면적(평)</span>
                                                        <span class="input_con_sub">
                                                            <input type="text" placeholder="창고 면적(평)"
                                                                value="${storage.wrhousAr}" id="wrhousAr" />
                                                        </span>
                                                    </span>
                                                    <span class="input_con input_con_full">
                                                        <span class="input_con_name">창고 주소</span>
                                                        <span class="input_con_sub">
                                                            <input type="hidden" value="${storage.wrhousBassAdres}"
                                                                id="wrhousBassAdres" />
                                                            <input type="hidden" value="${storage.wrhousDetailAdres}"
                                                                id="wrhousDetailAdres" />
                                                            <input type="hidden" value="${storage.wrhousZip}"
                                                                id="wrhousZip" />
                                                            <input type="text" placeholder="창고 주소"
                                                                value="${storage.wrhousBassAdres}, ${storage.wrhousDetailAdres}"
                                                                id="wrhousAdres" readonly />
                                                        </span>
                                                    </span>
                                                    <span class="input_con input_con_full" style="margin-bottom: 0;">
                                                        <span class="input_con_name">창고 지도</span>
                                                        <span class="input_con_sub">
                                                            <span class="storage_map">
                                                                <div id="daumRoughmapContainer1754809605138"
                                                                    class="root_daum_roughmap root_daum_roughmap_landing"
                                                                    style="width: 100%!important; height: 240px;"></div>
                                                                </div>
                                                            </span>
                                                        </span>
                                                    </span>
                                                    <span class="input_con input_con_full">
                                                        <span class="input_con_name">비고</span>
                                                        <span class="input_con_sub board_popup_textarea">
                                                            <textarea placeholder="비고" rows="10" cols="60"
                                                                id="wrhousRm">${storage.wrhousRm}</textarea>
                                                        </span>
                                                    </span>
                                                </span>
                                            </span>
                                            <!-- 창고 보유 약품 -->
                                            <span class="storage_item_wrap">
                                                <span class="input_title">
                                                    창고 보유 약품
                                                    <input type="hidden" id="page" />
                                                    <span class="section_search_wrap">
                                                        <span class="search_select_wrap">
                                                            <span class="search_select" id="stype">약품명</span>
                                                            <span class="search_option_wrap">
                                                                <span class="search_option">약품명</span>
                                                                <span class="search_option">약품번호</span>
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
                                                <span class="zone_tab_container" id="zone_tab_container">
                                                    <!-- 섹터 탭 $zoneTabCon -->
                                                    <span class="zone_tab_con zone_tab_con_on">
                                                        <input type="hidden" class="sectorSn" value="" />
                                                        <span class="zone_tab_name">
                                                            냉장보관
                                                            <span class="zone_setting">수정</span>
                                                        </span>
                                                        <span class="zone_tab_sub_wrap">
                                                            <input type="hidden" class="sectorTyNo" />
                                                            <span class="zone_tab_sub sector_type">냉장</span>
                                                            <span class="zone_tab_sub sector_area">300㎡</span>
                                                            <span class="zone_tab_sub sector_temp">0~10℃</span>
                                                        </span>
                                                    </span>
                                                </span>
                                                <!-- 섹터별 약품 목록 -->
                                                <span class="section_table_wrap">
                                                    <!-- content -->
                                                    <table class="section_table" cellspacing="0" cellpadding="0">
                                                        <thead>
                                                            <tr>
                                                                <td class="td_check td_check_all"><input
                                                                        type="checkbox"></td>
                                                                <td class="td_id">약품번호</td>
                                                                <td class="td_name ">약품명</td>
                                                                <td class="td_orderer">수량</td>
                                                                <td class="td_view">재고</td>
                                                                <!-- <td class="td_view">설정</td> -->
                                                            </tr>
                                                        </thead>
                                                        <tbody id="productArea">
                                                            <!-- 비동기로 채워지는 부분 -->
                                                            <tr>
                                                                <td class="td_check"><input type="checkbox"></td>
                                                                <td class="td_id">prductNo</td>
                                                                <td class="td_name td_name_left">prductNm</td>
                                                                <td class="td_orderer">totalQy</td>
                                                                <td class="td_view stock_list_view">
                                                                    <img src="${contextPath}/resources/admin/img/icon/search.svg"
                                                                        alt="상세보기">
                                                                </td>
                                                                <td class="td_view stock_view">
                                                                    <img src="${contextPath}/resources/admin/img/icon/setting.svg"
                                                                        alt="상세보기">
                                                                </td>
                                                            </tr>
                                                        </tbody>
                                                    </table>
                                                    <span class="section_page_wrap">
                                                        <span class="section_page_inner" id="pagingArea">
                                                            <!-- 비동기로 채워지는 부분  -->
                                                        </span>
                                                    </span>
                                                </span>
                                            </span>
                                        </span>
                                    </span>
                                </span>
                        </span>
                        <!-- 팝업: 위치 추가 / 수정-->
                        <span class="zone_popup">
                            <span class="zone_popup_title">
                                위치 추가
                                <span class="zone_popup_delete" id="zone_popup_delete">
                                    <img src="${pageContext.request.contextPath}/resources/admin/img/icon/trash.svg"
                                        alt="ZONE 삭제" />
                                </span>
                            </span>
                            <span class="zone_popup_container">
                                <input type="hidden" value="" id="zone_popup_sectorSn" />
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">위치명</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="위치명을 입력해주세요" id="zone_popup_sectorNm"
                                            class="popup_input_clear" />
                                    </span>
                                </span>
                                <!-- 섹터 타입 비동기 요청해서 선택하게끔 수정해야함 -->
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">유형</span>
                                    <span class="zone_popup_input zone_popup_sub">
                                        <span class="zone_popup_select_wrap">
                                            <input type="hidden" value="" id="zone_popup_sectorTyNo" />
                                            <span class="zone_popup_select" id="zone_popup_sectorTyNm">
                                                위치 유형을 선택하세요.
                                                <img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg"
                                                    alt="선택하기" />
                                            </span>
                                            <span class="zone_popup_option_wrap" id="zone_popup_option_wrap">
                                                <!-- 비동기로 채워질 부분-->
                                                <!-- <span class="zone_popup_option">
                                                    ${item.sectorTyNm} ( 최저 온도: ${item.lwetTp}℃, 최고 온도: ${item.topTp}℃ )
                                                    <input type="hidden" value="${item.sectorTyNo}"
                                                        class="zone_popup_sectorTyNo" />
                                                    <input type="hidden" value="${item.lwetTp}"
                                                        class="zone_popup_lwetTp" />
                                                    <input type="hidden" value="${item.topTp}"
                                                        class="zone_popup_topTp" />
                                                </span> -->
                                            </span>
                                        </span>
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">면적</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="면적을 입력해주세요" id="zone_popup_sectorAr"
                                            class="popup_input_clear" />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">최저 온도( ℃ )</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="위치 유형을 선택하세요." id="zone_popup_lwetTp"
                                            class="popup_input_clear" readonly />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">최고 온도( ℃ )</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="위치 유형을 선택하세요." id="zone_popup_topTp"
                                            class="popup_input_clear" readonly />
                                    </span>
                                </span>
                            </span>
                            <span class="zone_popup_btn_wrap">
                                <span class="zone_popup_btn_inner">
                                    <span class="zone_popup_btn zone_popup_btn_close">닫기</span>
                                    <span class="zone_popup_btn" id="sectorBtn">저장</span>
                                </span>
                            </span>
                        </span>

                        <!-- 팝업: 새 약품 추가 -->
                        <span class="stock_popup">
                            <span class="zone_popup_title">
                                약품 관리
                                <span class="stock_popup_delete">
                                    <img src="${pageContext.request.contextPath}/resources/admin/img/icon/trash.svg"
                                        alt="ZONE 삭제">
                                </span>
                            </span>
                            <span class="zone_popup_container">
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">창고명</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="창고명" id="stock_popup_wrhousNm"
                                            value="${storage.wrhousNm}" readonly />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">위치명</span>
                                    <span class="zone_popup_select_wrap" id="stock_popup_select_wrap">
                                        <input type="hidden" value="" id="stock_popup_sectorSn"
                                            class="popup_input_clear" />
                                        <span class="zone_popup_select" id="stock_popup_sectorNm">
                                            위치명을 선택하세요.
                                            <img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg"
                                                alt="선택하기" />
                                        </span>
                                        <span class="zone_popup_option_wrap" id="stock_popup_option_wrap">
                                            <!-- 비동기로 채워질 부분-->
                                        </span>
                                    </span>
                                </span>
                                <!-- End -->
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">약품명</span>
                                    <input type="hidden" class="popup_input_clear" id="stock_popup_prductNo" />
                                    <span class="zone_popup_input zone_popup_search_input">
                                        <input type="text" placeholder="약품명을 입력해주세요" class="popup_input_clear"
                                            id="stock_popup_prductNm" />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">입고 번호</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="약품을 선택해주세요." class="popup_input_clear"
                                            id="stock_popup_wrhousngNo" disabled />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">유통기한 일자</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="클릭하여 유통기한 일자를 선택해주세요."
                                            class="popup_input_clear input_calendar_selected"
                                            id="stock_popup_invntryUseTmlmtDe_show" readonly>
                                        <input type="hidden" class="popup_input_clear"
                                            id="stock_popup_invntryUseTmlmtDe" />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">수량</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="현재 위치에 입고된 수량을 입력해주세요" class="popup_input_clear"
                                            id="stock_popup_invntryQy">
                                    </span>
                                </span>

                                <span class="zone_popup_search_container">
                                    <!-- 비동기 출력 -->
                                    <span class="zone_popup_search_con">
                                        <span class="zone_popup_search_id">[564357]</span>
                                        <span class="zone_popup_search_name">타이레놀1</span>
                                        <span class="zone_popup_search_btn">선택하기</span>
                                    </span>
                                </span>



                            </span>
                            <span class="zone_popup_btn_wrap">
                                <span class="zone_popup_btn_inner">
                                    <span class="zone_popup_btn zone_popup_btn_close">닫기</span>
                                    <span class="zone_popup_btn" id="stock_popup_btn">저장</span>
                                </span>
                            </span>
                        </span>

                        <!-- 팝업: 재고 -->
                        <span class="stock_list_popup" style="width: 700px;">
                            <!-- css 도움 필요 -->
                            <span class="zone_popup_title">
                                재고관리
                                <span class="stock_list_popup_init td_view" style="cursor: pointer;">
                                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                    입력 초기화
                                    <img src="${contextPath}/resources/admin/img/icon/setting.svg" alt="초기화">
                                </span>
                            </span>
                            <span class="zone_popup_container">
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">창고명</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="창고명" value="${storage.wrhousNm}" disabled />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">위치명</span>
                                    <span class="zone_popup_input">
                                        <input type="hidden" class="popup_input_clear" id="stock_list_popup_sectorSn" />
                                        <input type="text" placeholder="위치명" class="popup_input_clear"
                                            id="stock_list_popup_sectorNm" disabled />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">약품명</span>
                                    <span class="zone_popup_input">
                                        <input type="hidden" class="popup_input_clear" id="stock_list_popup_prductNo" />
                                        <input type="text" placeholder="약품명" class="popup_input_clear"
                                            id="stock_list_popup_prductNm" disabled />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">로트번호</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="재고 추가 시 자동으로 생성됩니다." class="popup_input_clear"
                                            id="stock_list_popup_lotNo" disabled />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">입고번호</span>
                                    <span class="zone_popup_select_wrap">
                                        <input type="hidden" value="" id="stock_list_popup_wrhousngNo" />
                                        <span class="zone_popup_select" id="stock_list_popup_wrhousngNo_span">
                                            입고 번호를 선택하세요.
                                            <img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg"
                                                alt="선택하기" />
                                        </span>
                                        <span class="zone_popup_option_wrap" id="stock_list_popup_option_wrap">
                                            <!-- 비동기로 채워질 부분-->
                                            <!-- <span class="zone_popup_option">
                                                입고번호: [${item.wrhousngNo}], 입고일시: ${item.wrhousngDt}
                                                <input type="hidden" class="stock_list_wrhousngNo"/>
                                                <input type="hidden" class="stock_list_wrhousngDt"/>
                                            </span> -->
                                        </span>
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">입고일자</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="입고번호를 선택해주세요." class="popup_input_clear"
                                            id="stock_list_popup_wrhousngDt" disabled />
                                    </span>
                                </span>

                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">유통기한</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="유통기한을 설정해주세요."
                                            class="popup_input_clear input_calendar_selected"
                                            id="stock_list_popup_invntryUseTmlmtDe_show" readonly />
                                        <input type="hidden" class="popup_input_clear"
                                            id="stock_list_popup_invntryUseTmlmtDe" />
                                    </span>
                                </span>
                                <span class="zone_popup_con">
                                    <span class="zone_popup_name">수량</span>
                                    <span class="zone_popup_input">
                                        <input type="text" placeholder="수량을 입력해주세요." class="popup_input_clear"
                                            id="stock_list_popup_invntryQy" />
                                    </span>
                                </span>
                            </span>
                            <span class="stock_list_add">
                                <span>재고 추가</span>
                            </span>
                            <span class="section_table_wrap stock_list_wrap stock_list_wrap1">
                                <!-- content -->
                                <table class="section_table" cellspacing="0" cellpadding="0">
                                    <thead>
                                        <tr>
                                            <td class="td_date">로트번호</td>
                                            <td class="td_date">입고번호</td>
                                            <td class="td_date">입고일자</td>
                                            <td class="td_date">유통기한</td>
                                            <td class="td_name">수량</td>
                                            <td class="td_view">수정</td>
                                            <td class="td_view">삭제</td>
                                        </tr>
                                    </thead>
                                </table>
                            </span>
                            <span class="section_table_wrap stock_list_wrap stock_list_wrap2">
                                <!-- content -->
                                <table class="section_table" cellspacing="0" cellpadding="0">
                                    <tbody id="stock_list_popup_tbody">
                                        <!-- 비동기 렌더링 -->
                                        <tr>
                                            <td class="td_date">20271015</td>
                                            <td class="td_name">200</td>
                                            <td class="td_date">2025.10.15</td>
                                            <td class="td_date">2025.07.25</td>
                                            <td class="td_view stock_list_del"><img
                                                    src="${pageContext.request.contextPath}/resources/admin/img/icon/trash.svg"
                                                    alt="삭제"></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </span>
                            <span class="zone_popup_btn_wrap">
                                <span class="zone_popup_btn_inner">
                                    <span class="zone_popup_btn zone_popup_btn_close">닫기</span>
                                    <span class="zone_popup_btn">저장</span>
                                </span>
                            </span>
                        </span>
                        <!-- 팝업: 위치(섹터) 삭제-->
                        <span class="zone_popup_del stock_list_del_popup" id="zone_popup_del">
                            <span class="zone_popup_del_text">정말 삭제하시겠습니까?</span>
                            <span class="zone_popup_del_btn_wrap">
                                <input type="hidden" value="" class="popup_input_clear" id="zone_popup_del_id" />
                                <span class="zone_popup_del_btn">아니요</span>
                                <span class="zone_popup_del_btn" id="zone_popup_del_btn">예</span>
                            </span>
                        </span>

                        <!-- 팝업: 재고 삭제-->
                        <span class="zone_popup_del stock_list_del_popup" id="stock_list_del_popup">
                            <span class="zone_popup_del_text">정말 삭제하시겠습니까?</span>
                            <span class="zone_popup_del_btn_wrap">
                                <input type="hidden" value="" class="popup_input_clear" id="stock_popup_del_lotNo" />
                                <input type="hidden" value="" class="popup_input_clear"
                                    id="stock_popup_del_wrhousngNo" />
                                <span class="zone_popup_del_btn">아니요</span>
                                <span class="zone_popup_del_btn" id="stock_popup_del_btn">예</span>
                            </span>
                        </span>
                    </body>
                    <script>
                        const csrfHeaderName = "${_csrf.headerName}";
                        const csrfToken = "${_csrf.token}";
                        const contextPath = "${pageContext.request.contextPath}";
                        // 약품 추가 시 유통기한 일자 값 설정하는 jQuery datepicker (달력)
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
                    <script type="text/javascript"
                        src="//dapi.kakao.com/v2/maps/sdk.js?appkey=ad1bacdf86c03fe819f48bf91ed6e1e9&libraries=services"></script>

                    <script
                        src="${pageContext.request.contextPath}/resources/admin/js/storage/storageDetailStorageFunctions.js"></script>
                    <script
                        src="${pageContext.request.contextPath}/resources/admin/js/storage/storageDetailMedicineFunctions.js"></script>
                    <script
                        src="${pageContext.request.contextPath}/resources/admin/js/storage/storageDetail_UI_Handler.js"></script>

                </html>