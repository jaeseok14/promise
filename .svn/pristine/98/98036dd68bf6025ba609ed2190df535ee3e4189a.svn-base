<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
  <!-- header -->
        <span class="top_wrap">
            <span class="top_left">
                <span class="logo_wrap">
                    <span class="logo"><img src="${pageContext.request.contextPath}/resources/admin/img/logo/main_logo.svg" alt="약속"></span>
                </span>
                <span class="login_user"><span>${adminMemberVO.userNm}(관리자)</span>님 안녕하세요.</span>
            </span>
            <span class="top_right">
                <span class="top_menu_wrap">
<%--                     <a href="/admin/chart" class="chart_btn"><span><img src="${pageContext.request.contextPath}/resources/admin/img/icon/graph.svg" alt="통계"></span></a> --%>
                    <a href="/admin/schedule" class="calendar_btn"><span><img src="${pageContext.request.contextPath}/resources/admin/img/icon/calendar.svg" alt="일정"></span></a>
                    <!-- <span class="alarm_btn alarm_btn_on"><span><img src="${pageContext.request.contextPath}/resources/admin/img/icon/alarm.svg" alt="알림"></span></span> -->
                    <a href="/admin/logout" class="logout_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/logout.svg" alt="로그아웃"></a>
                </span>
            </span>
        </span>

        <!-- menu -->
        <span class="menu_wrap">
            <a href="/admin/home" class="menu menu_on ${activeMenu eq 'home' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/home.svg" alt="홈"></span>
                <span class="menu_name">홈</span>
            </a>
            <a href="/admin/memberList" class="menu menu_on  ${activeMenu eq 'member' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/member.svg" alt="회원관리"></span>
                <span class="menu_name">회원관리</span>
            </a>
            <a href="/admin/map" class="menu menu_on ${activeMenu eq 'map' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/navi.svg" alt="매출관리"></span>
                <span class="menu_name">약국관리</span>
            </a>
            <a href="/admin/saleList" class="menu menu_on  ${activeMenu eq 'sale' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/chart.svg" alt="매출관리"></span>
                <span class="menu_name">매출관리</span>
            </a>
            <a href="/admin/storageList" class="menu menu_on  ${activeMenu eq 'storage' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/storage.svg" alt="창고관리"></span>
                <span class="menu_name">창고관리</span>
            </a>
            <a href="/admin/orderingList" class="menu menu_on  ${activeMenu eq 'ordering' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/order.svg" alt="발주관리"></span>
                <span class="menu_name">발주관리</span>
            </a>
            <a href="/admin/deliveryList" class="menu menu_on  ${activeMenu eq 'delivery' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/order.svg" alt="출고관리"></span>
                <span class="menu_name">출고관리</span>
            </a>
            <%-- <a href="/admin/payment" class="menu menu_on  ${activeMenu eq 'payment' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/payment.svg" alt="결제관리"></span>
                <span class="menu_name">결제관리</span>
            </a> --%>
            <a href="/admin/orderList" class="menu menu_on  ${activeMenu eq 'order' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/cart.svg" alt="주문관리"></span>
                <span class="menu_name">주문관리</span>
            </a>
            <a href="/admin/division" class="menu menu_on ${activeMenu eq 'division' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/division.svg" alt="분류관리"></span>
                <span class="menu_name">분류관리</span>
            </a>
            <a href="/admin/foodList" class="menu menu_on ${activeMenu eq 'food' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/drug.svg" alt="약품관리"></span>
                <span class="menu_name">건기식관리</span>
            </a>
            <a href="/admin/drugList" class="menu menu_on ${activeMenu eq 'drug' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/drug.svg" alt="약품관리"></span>
                <span class="menu_name">의약품관리</span>
            </a>
            <a href="/admin/chat" class="menu menu_on  ${activeMenu eq 'chat' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/service.svg" alt="고객센터"></span>
                <span class="menu_name">고객센터</span>
            </a>
            <a href="/admin/boardList" class="menu menu_on  ${activeMenu eq 'board' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/board.svg" alt="게시판관리"></span>
                <span class="menu_name">게시판관리</span>
            </a>
            <a href="/admin/reviewList" class="menu menu_on  ${activeMenu eq 'review' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/board.svg" alt="리뷰관리"></span>
                <span class="menu_name">리뷰관리</span>
            </a>
            <a href="/admin/singoList" class="menu menu_on  ${activeMenu eq 'singo' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/board.svg" alt="신고관리"></span>
                <span class="menu_name">신고관리</span>
            </a>
            <%-- <a href="/admin/setting" class="menu menu_on ${activeMenu eq 'setting' ? 'active' : ''}">
                <span class="menu_img"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/system.svg" alt="시스템설정"></span>
                <span class="menu_name">시스템설정</span>
            </a> --%>
        </span>


        
 <style>
	.menu.active { background-color:#e0f0ff; color:#007bff; }
	.menu.active .menu_name { color:#007bff; }
</style>


        