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
                <span class="section_title">결제관리</span>
                <span class="section_btn_wrap">
                    <button type="button" class="export_btn" style="margin-right: 0;">
                        <span class="export_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/download.svg" alt="Excel 다운로드"></span>
                        <span class="export_name">Excel 다운로드</span>
                    </button>
                </span>
            </span>

            <!-- filter -->    
            <span class="section_filter_wrap">
                <span class="section_filter_top">
                    <span class="main_tab_wrap">
                        <span class="main_tab main_tab1 main_tab_on">
                            <span class="tab_name">발주</span>
                            <span class="tab_num"><span>1</span></span>
                        </span>
                        <span class="main_tab main_tab2">
                            <span class="tab_name">포인트</span>
                            <span class="tab_num"><span>1</span></span>
                        </span>
                        <span class="main_tab main_tab3">
                            <span class="tab_name">주문</span>
                            <span class="tab_num"><span>1</span></span>
                        </span>
                    </span>
                    <span class="section_search_wrap">
                        <span class="search_select_wrap">
                            <span class="search_select">전체</span>
                            <span class="search_option_wrap">
                                <span class="search_option">전체</span>
                                <span class="search_option">거래처명</span>
                                <span class="search_option">대표자명</span>
                            </span>
                        </span>
                        <span class="search_input"><input type="text" placeholder="검색어를 입력해주세요"></span>
                        <button type="button" class="search_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색"></button>
                    </span>
                </span>
                <span class="section_filter_bottom">
                    <span class="sub_tab_wrap sub_tab_wrap1">
                        <span class="sub_tab sub_tab_on">전체</span>
                        <span class="sub_tab">미수금</span>
                    </span>
                    <span class="sub_tab_wrap sub_tab_wrap2">
                        <span class="sub_tab">전체</span>
                        <span class="sub_tab">충전</span>
                        <span class="sub_tab">사용</span>
                        <span class="sub_tab">환불</span>
                        <span class="sub_tab">취소</span>
                    </span>
                    <span class="sub_tab_wrap sub_tab_wrap3">
                        <span class="sub_tab">전체</span>
                        <span class="sub_tab">결제</span>
                        <span class="sub_tab">취소</span>
                        <span class="sub_tab">환불</span>
                    </span>
                </span>
            </span> 

            
            <span class="section_table_wrap section_table_wrap1">
                <!-- content -->
                <table class="section_table" cellspacing="0" cellpadding="0">
                    <thead>
                        <tr>
                            <td class="td_num">No.</td>
                            <td class="td_id">거래처코드</td> 
                            <td class="td_orderer">대표자명</td>
                            <td class="td_name">거래처명</td>
                            <td class="td_wholePrice">결제방식</td>  
                            <td class="td_wholePrice">결제금액</td>  
                            <td class="td_wholePrice">보유포인트</td>  
                            <td class="td_wholePrice">사용포인트</td>  
                            <td class="td_wholePrice">총 결제금액</td>  
                            <td class="td_wholePrice">미수금</td>  
                            <td class="td_date">변경일자</td>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td class="td_num">1</td>
                            <td class="td_id">12341234</td>
                            <td class="td_orderer">박영하</td>
                            <td class="td_name">대덕인재약국</td>
                            <td class="td_wholePrice">카카오페이</td>  
                            <td class="td_wholePrice">500,000</td>  
                            <td class="td_wholePrice">250,000</td>  
                            <td class="td_wholePrice">100,000</td>  
                            <td class="td_wholePrice">600,000</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_date">2025.07.24</td>
                        </tr>
                        <tr>
                            <td class="td_num">1</td>
                            <td class="td_id">45265874</td>
                            <td class="td_orderer">이재석</td>
                            <td class="td_name">서대전네거리약국</td>
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">500,000</td>  
                            <td class="td_wholePrice">500,000</td>  
                            <td class="td_wholePrice">600,000</td>  
                            <td class="td_wholePrice td_notpay">100,000</td>  
                            <td class="td_date">2025.07.24</td>
                        </tr>
                    </tbody>
                </table>
            </span>

            <span class="section_table_wrap section_table_wrap2">
                <!-- content -->
                <table class="section_table" cellspacing="0" cellpadding="0">
                    <thead>
                        <tr>
                            <td class="td_num">No.</td>
                            <td class="td_id">거래처코드</td> 
                            <td class="td_orderer">대표자명</td>
                            <td class="td_name">거래처명</td>
                            <td class="td_wholePrice">충전포인트</td>  
                            <td class="td_wholePrice">사용포인트</td>    
                            <td class="td_wholePrice">환불포인트</td>  
                            <td class="td_wholePrice">취소포인트</td>  
                            <td class="td_wholePrice">보유포인트</td>  
                            <td class="td_date">변경일자</td>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td class="td_num">4</td>
                            <td class="td_id">12341234</td>
                            <td class="td_orderer">박영하</td>
                            <td class="td_name">대덕인재약국</td>
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice td_notpay">- 100,000</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">0</td>  
                            <td class="td_date">2025.07.24</td>
                        </tr>
                        <tr>
                            <td class="td_num">3</td>
                            <td class="td_id">12341234</td>
                            <td class="td_orderer">박영하</td>
                            <td class="td_name">대덕인재약국</td>
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">+ 50,000</td>  
                            <td class="td_wholePrice">100,000</td>  
                            <td class="td_date">2025.07.24</td>
                        </tr>
                        <tr>
                            <td class="td_num">2</td>
                            <td class="td_id">12341234</td>
                            <td class="td_orderer">박영하</td>
                            <td class="td_name">대덕인재약국</td>
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice td_notpay">- 50,000</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">50,000</td>  
                            <td class="td_date">2025.07.24</td>
                        </tr>
                        <tr>
                            <td class="td_num">1</td>
                            <td class="td_id">12341234</td>
                            <td class="td_orderer">박영하</td>
                            <td class="td_name">대덕인재약국</td>
                            <td class="td_wholePrice">+ 100,000</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">100,000</td>  
                            <td class="td_date">2025.07.24</td>
                        </tr>
                    </tbody>
                </table>
            </span>

            
            <span class="section_table_wrap section_table_wrap3">
                <!-- content -->
                <table class="section_table" cellspacing="0" cellpadding="0">
                    <thead>
                        <tr>
                            <td class="td_num">No.</td>
                            <td class="td_id">거래처코드</td> 
                            <td class="td_orderer">대표자명</td>
                            <td class="td_name">거래처명</td>
                            <td class="td_wholePrice">결제방식</td>  
                            <td class="td_wholePrice">결제금액</td>   
                            <td class="td_wholePrice">주문취소</td>   
                            <td class="td_wholePrice">환불</td>   
                            <td class="td_wholePrice">총 결제금액</td>  
                            <td class="td_date">변경일자</td>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td class="td_num">3</td>
                            <td class="td_id">12341234</td>
                            <td class="td_orderer">박영하</td>
                            <td class="td_name">대덕인재약국</td>
                            <td class="td_wholePrice">토스페이</td>  
                            <td class="td_wholePrice">70,000</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice td_notpay">- 70,000</td>  
                            <td class="td_wholePrice">0</td>  
                            <td class="td_date">2025.07.24</td>
                        </tr>
                        <tr>
                            <td class="td_num">2</td>
                            <td class="td_id">12341234</td>
                            <td class="td_orderer">박영하</td>
                            <td class="td_name">대덕인재약국</td>
                            <td class="td_wholePrice">카카오페이</td>  
                            <td class="td_wholePrice">70,000</td>  
                            <td class="td_wholePrice td_notpay">- 70,000</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">0</td>  
                            <td class="td_date">2025.07.24</td>
                        </tr>
                        <tr>
                            <td class="td_num">1</td>
                            <td class="td_id">12341234</td>
                            <td class="td_orderer">박영하</td>
                            <td class="td_name">대덕인재약국</td>
                            <td class="td_wholePrice">카카오페이</td>  
                            <td class="td_wholePrice">70,000</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">-</td>  
                            <td class="td_wholePrice">70,000</td>  
                            <td class="td_date">2025.07.24</td>
                        </tr>
                    </tbody>
                </table>
            </span>
            <!-- pagingnation -->
            <span class="section_page_wrap">
                <span class="section_page_inner">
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

        $(".sub_tab_wrap1").show();
        $(".section_table_wrap").hide();
        $(".section_table_wrap1").show();
    
    $(".main_tab1").click(function() {
        $(".sub_tab_wrap").hide();
        $(".main_tab").removeClass("main_tab_on");
        $(this).addClass("main_tab_on");
        $(".sub_tab_wrap1").show();
        $(".sub_tab").removeClass("sub_tab_on");
        $(".sub_tab").removeClass("sub_tab_on");
        $(".sub_tab_wrap1").children(".sub_tab").eq(0).addClass("sub_tab_on");
        $(".section_table_wrap").hide();
        $(".section_table_wrap1").show();
    });
    $(".main_tab2").click(function() {
        $(".sub_tab_wrap").hide();
        $(".main_tab").removeClass("main_tab_on");
        $(this).addClass("main_tab_on");
        $(".sub_tab_wrap2").show();
        $(".sub_tab").removeClass("sub_tab_on");
        $(".sub_tab_wrap2").children(".sub_tab").eq(0).addClass("sub_tab_on");
        $(".section_table_wrap").hide();
        $(".section_table_wrap2").show();
    });
    $(".main_tab3").click(function() {
        $(".sub_tab_wrap").hide();
        $(".main_tab").removeClass("main_tab_on");
        $(this).addClass("main_tab_on");
        $(".sub_tab_wrap3").show();
        $(".sub_tab").removeClass("sub_tab_on");
        $(".sub_tab_wrap3").children(".sub_tab").eq(0).addClass("sub_tab_on");
        $(".section_table_wrap").hide();
        $(".section_table_wrap3").show();
    });
    
    $(".sub_tab").click(function() {
        $(".sub_tab").removeClass("sub_tab_on");
        $(this).addClass("sub_tab_on");
    });

    // 옵션 목록 열기/닫기
    $(".search_select").click(function() {
        $(".search_option_wrap").slideToggle();
    });

    // 옵션 클릭 시 텍스트 반영 + 목록 닫기
    $(".search_option").click(function() {
        var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
        $(".search_select").text(selectedText); // 선택된 텍스트로 변경
        $(".search_option_wrap").slideUp(); // 옵션 목록 닫기
    });

</script>

</html>