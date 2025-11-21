<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri = "jakarta.tags.core" prefix="c" %>
<%@ taglib uri = "jakarta.tags.functions" prefix = "fn"%>
<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>


<!DOCTYPE html>
<html>

	<!-- head태그 -->
	<%@include file="/WEB-INF/views/adminModule/head.jsp" %>

<body>

    <style>
        .ui-widget.ui-widget-content{margin-top: -36px!important;}
    </style>

    <span class="wrap">
        <!-- menu(header) -->
        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>

        <!-- section -->
        <span class="section_wrap">
            <span class="section_title_wrap">
                <span class="section_title">약사회원 관리</span> 
                <span class="section_btn_wrap">
                    <button type="button" class="del_btn">삭제</button>
                    <button type="button" class="add_btn">저장</button>
                </span>
            </span>
            
            <span class="section_info_wrap">
                <span class="drug_info_wrap">
                    <span class="drug_info_top">
                        <!-- 거래처코드 -->
                        <span class="drug_info_code">사업자번호 : ${member.bcncCode}</span>
                    </span>

                    <!-- 회원 정보 -->
                    <span class="input_container_wrap storage_info_wrap">
                        <span class="input_title">회원 정보
                            <!-- 가입일(회원 가입일) -->
                            <span class="storage_date">가입일 : ${member.userSbscrDe}</span>
                        </span>

                        <span class="input_container">
                            <!-- 상태 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">상태</span>
                                <span class="input_con_sub">
                                    <span class="input_con_select_wrap input_con_select_wrap1">
                                        <!-- 현재값 표시 -->
                                        <span class="input_con_select">
                                            ${member.userSttus}
                                            <img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg" alt="선택하기">
                                        </span>
                                        <span class="input_con_option_wrap">
                                            <span class="input_con_option">사용</span>
                                            <span class="input_con_option">중지</span>
                                            <span class="input_con_option">탈퇴</span>
                                        </span>
                                    </span>
                                </span>
                            </span>

                            <!-- 아이디 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">아이디</span>
                                <span class="input_con_sub">
                                    <input type="text" placeholder="아이디" value="${member.userLoginId}">
                                </span>
                            </span>

                            <!-- 이름 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">이름</span>
                                <span class="input_con_sub">
                                    <input type="text" placeholder="이름" value="${member.userNm}">
                                </span>
                            </span>

                            <!-- 연락처 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">연락처</span>
                                <span class="input_con_sub">
                                    <input type="text" placeholder="연락처" value="${member.userMbTelNum}">
                                </span>
                            </span>

                            <!-- 이메일 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">이메일</span>
                                <span class="input_con_sub">
                                    <input type="text" placeholder="이메일" value="${member.userEmail}">
                                </span>
                            </span>
                            
							<span class="input_con input_con_full">
							  <span class="input_con_name">주소</span>
							  <span class="input_con_sub" style="position:relative; display:flex; gap:8px; align-items:center;">
							    <input id="addr" type="text" placeholder="주소" value="${member.bcncAdres}" style="flex:1;">
							    <button type="button" id="addrSearchBtn" class="btn_small">검색</button>
							
							
							    <span id="jusoPanel" class="juso-panel" style="display:none;"></span>
							  </span>
							</span>
							
							<span class="input_con input_con_full">
							  <span class="input_con_name">상세주소</span>
							  <span class="input_con_sub">
							    <input id="addrDetail" type="text" placeholder="상세주소 (동/호/층 등)" value="${member.userDetailAdres}">
							  </span>
							</span>
							
							<!-- 위경도 hidden -->
							<input type="hidden" id="lat" value="${member.bcncLa}">
							<input type="hidden" id="lng" value="${member.bcncLo}">
							
							<button type="button" id="btn" style="display:none;">주소로 위치찾기</button>


                            <!-- SMS 사용여부 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">SMS 사용여부</span>
                                <span class="input_con_sub">
                                    <span class="input_con_select_wrap input_con_select_wrap_sms">
                                        <!-- Y -> 사용 / N -> 중지 -->
                                        <span class="input_con_select">
                                            ${member.smsYn == 'Y' ? '사용' : '중지'}
                                            <img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg" alt="선택하기">
                                        </span>
                                        <span class="input_con_option_wrap">
                                            <span class="input_con_option">사용</span>
                                            <span class="input_con_option">중지</span>
                                        </span>
                                    </span>
                                </span>
                            </span>
                          <!-- 카테고리 -->
							<span class="input_con input_con_full">
							  <span class="input_con_name">카테고리<span>최대 5개까지 선택가능합니다</span></span>
							  <span class="input_con_sub">
							    <span class="category_tab_wrap" id="categoryTabWrap">
							      <c:forEach var="c" items="${categories}">
							        <span class="category_tab ${c.checked == 'Y' ? 'category_tab_on' : ''}"
							              data-no="${c.ctgryNo}">
							          ${c.ctgryNm}
							        </span>
							      </c:forEach>
							    </span>
							    <!-- 서버 전송용 히든 (번호 콤마/JSON) -->
							    <input type="hidden" id="categoryValues" name="categoryValues">
							    <input type="hidden" id="categoryValuesJson" name="categoryValuesJson">
							  </span>
							</span>
                        </span>
                    </span>

                    <!-- 거래처 정보 -->
                    <span class="input_container_wrap storage_info_wrap" style="margin-left: 30px;">
                        <span class="input_title">거래처 정보</span>
                        <span class="input_container">
                            <!-- 처리상태 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">처리상태</span>
                                <span class="input_con_sub">
                                    <span class="input_con_select_wrap input_con_select_wrap2">
                                        <!-- 현재값 표시 (DB: 대기/승인/거절) -->
                                       <span class="input_con_select">
										  <span class="current_value">${member.process}</span>
										  <img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg" alt="선택하기">
										</span>
                                        <span class="input_con_option_wrap">
                                            <!-- 필요 시 '대기'와 '전환대기' 둘 다 노출 -->
                                            <span class="input_con_option">대기</span>
                                            <span class="input_con_option">전환대기</span>
                                            <span class="input_con_option">승인</span>
                                            <span class="input_con_option">거절</span>
                                        </span>
                                    </span>
                                </span>
                            </span>

                            <!-- 운영여부 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">운영여부</span>
                                <span class="input_con_sub">
                                    <span class="input_con_select_wrap input_con_select_wrap3">
                                        <span class="input_con_select">
                                            ${member.runSttus}
                                            <img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg" alt="선택하기">
                                        </span>
                                        <span class="input_con_option_wrap">
                                            <span class="input_con_option">운영중</span>
                                            <span class="input_con_option">운영중지</span>
                                        </span>
                                    </span>
                                </span>
                            </span>

                            <!-- 거래처명 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">거래처명</span>
                                <span class="input_con_sub">
                                    <input type="text" placeholder="거래처명" value="${member.bcncNm}">
                                </span>
                            </span>

                            <!-- 거래처 연락처 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">거래처 연락처</span>
                                <span class="input_con_sub">
                                    <input type="text" placeholder="연락처(약국)" value="${member.bcncTelno}">
                                </span>
                            </span>

                            <!-- 사업자등록번호 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">사업자등록번호</span>
                                <span class="input_con_sub">
                                    <input type="text" placeholder="사업자등록번호" value="${member.bcncBizrnoNo}">
                                </span>
                            </span>

                            <!-- 면허번호 -->
                            <span class="input_con input_con_full">
                                <span class="input_con_name">면허번호</span>
                                <span class="input_con_sub">
                                    <input type="text" placeholder="면허번호" value="${member.bcncLcnsNo}">
                                </span>
                            </span>
							   <!-- 약국 주소(검색) -->
						    <span class="input_con input_con_full">
						      <span class="input_con_name">약국 주소</span>
						      <span class="input_con_sub" style="position:relative; display:flex; gap:8px; align-items:center;">
						        <input id="pharmAddr" type="text" placeholder="도로명/지번 주소" value="${member.bcncAdres}" style="flex:1;">
						        <button type="button" id="pharmAddrSearchBtn" class="btn_small">검색</button>
						        <span id="pharmJusoPanel" class="juso-panel" style="display:none;"></span>
						      </span>
						    </span>
						
						    <!-- 약국 상세주소 -->
						    <span class="input_con input_con_full">
						      <span class="input_con_name">약국 상세주소</span>
						      <span class="input_con_sub">
						        <input id="pharmAddrDetail" type="text" placeholder="상세주소 (동/호/층 등)" value="${member.bcncDetailAdres}">
						      </span>
						    </span>
						
						    <!-- 위경도 hidden -->
						    <input type="hidden" id="lat" value="${member.bcncLa}">
						    <input type="hidden" id="lng" value="${member.bcncLo}">
						
						    <!-- 거래처 지도 -->
						    <div class="input_con input_con_full">
						      <div class="input_con_name">거래처 지도</div>
						      <div class="input_con_sub">
						        <div class="storage_map"><div id="map" style="width:100%;height:170px;"></div></div>
						      </div>
						    </div>
							
							

                            <!-- 영업시간(예시 그대로) -->
                            <span class="input_con input_con_full" style="margin-bottom: 0;">
                                <span class="input_con_name">영업시간 <span class="input_time_holiday"><input type="checkbox" id="holiday_check"><label for="holiday_check">공휴일 휴무</label></span></span>
                                <span class="input_con_sub">
                                    <span class="input_time_container">
                                        <span class="input_time_con">
                                            <span class="input_time_check"><input type="checkbox"></span>
                                            <span class="input_time_day">월요일</span>
                                           <span class="input_time_input" style="display: flex; gap: 5px; align-items: center;">
                                           <input type="time" step="1800" placeholder="영업시간 입력" style="width: 150px;">
                                           <span>
                                           ~
                                           </span>
                                           <input type="time" step="1800" placeholder="마감시간 입력" style="width: 150px;">
                                           </span>
                                        </span>
                                        <span class="input_time_con">
                                            <span class="input_time_check"><input type="checkbox"></span>
                                            <span class="input_time_day">화요일</span>
                                            <span class="input_time_input" style="display: flex; gap: 5px; align-items: center;">
                                           <input type="time" step="1800" placeholder="영업시간 입력" style="width: 150px;">
                                           <span>
                                           ~
                                           </span>
                                           <input type="time" step="1800" placeholder="마감시간 입력" style="width: 150px;">
                                           </span>
                                        </span>
                                        <span class="input_time_con">
                                            <span class="input_time_check"><input type="checkbox"></span>
                                            <span class="input_time_day">수요일</span>
                                            <span class="input_time_input" style="display: flex; gap: 5px; align-items: center;">
                                           <input type="time" step="1800" placeholder="영업시간 입력" style="width: 150px;">
                                           <span>
                                           ~
                                           </span>
                                           <input type="time" step="1800" placeholder="마감시간 입력" style="width: 150px;">
                                           </span>
                                        </span>
                                        <span class="input_time_con">
                                            <span class="input_time_check"><input type="checkbox"></span>
                                            <span class="input_time_day">목요일</span>
                                             <span class="input_time_input" style="display: flex; gap: 5px; align-items: center;">
                                           <input type="time" step="1800" placeholder="영업시간 입력" style="width: 150px;">
                                           <span>
                                           ~
                                           </span>
                                           <input type="time" step="1800" placeholder="마감시간 입력" style="width: 150px;">
                                           </span>
                                        </span>
                                        <span class="input_time_con">
                                            <span class="input_time_check"><input type="checkbox"></span>
                                            <span class="input_time_day">금요일</span>
                                            <span class="input_time_input" style="display: flex; gap: 5px; align-items: center;">
                                           <input type="time" step="1800" placeholder="영업시간 입력" style="width: 150px;">
                                           <span>
                                           ~
                                           </span>
                                           <input type="time" step="1800" placeholder="마감시간 입력" style="width: 150px;">
                                           </span>
                                        </span>
                                        <span class="input_time_con">
                                            <span class="input_time_check"><input type="checkbox"></span>
                                            <span class="input_time_day">토요일</span>
                                            <span class="input_time_input" style="display: flex; gap: 5px; align-items: center;">
                                           <input type="time" step="1800" placeholder="영업시간 입력" style="width: 150px;">
                                           <span>
                                           ~
                                           </span>
                                           <input type="time" step="1800" placeholder="마감시간 입력" style="width: 150px;">
                                           </span>
                                        </span>
                                        <span class="input_time_con">
                                            <span class="input_time_check"><input type="checkbox"></span>
                                            <span class="input_time_day">일요일</span>
                                          <span class="input_time_input" style="display: flex; gap: 5px; align-items: center;">
                                           <input type="time" step="1800" placeholder="영업시간 입력" style="width: 150px;">
                                           <span>
                                           ~
                                           </span>
                                           <input type="time" step="1800" placeholder="마감시간 입력" style="width: 150px;">
                                           </span>
                                        </span>
                                    </span>
                                </span>
                            </span>
                        </span>
                    </span>

                    <!-- 포인트/발주(예시 표는 그대로, 상단 요약만 값 바인딩) -->
                    <span class="storage_item_wrap storage_item_wrap1">
                        <span class="storage_item_inner">
                            <span class="input_title">포인트 정보</span>
                            <span class="input_con_name">포인트 현황</span>
                            <span class="point_container">
                                <span class="potin_con">
                                    <span class="potin_con_inner">
                                        <span class="potin_con_name">포인트</span>
                                        <span class="potin_con_sub">${member.point}</span>
                                    </span>
                                </span>
                                <span class="potin_con">
                                    <span class="potin_con_inner">
                                        <span class="potin_con_name">미수금</span>
                                        <span class="potin_con_sub potin_con_sub_minus">${member.unClAmt}</span>
                                    </span>
                                </span>
                                <span class="potin_con">
                                    <span class="potin_con_inner">
                                        <span class="potin_con_name">총 거래금액</span>
                                        <span class="potin_con_sub">${member.totalAmt}</span>
                                    </span>
                                </span>
                            </span>

                            <!-- 아래 테이블/페이징은 샘플 그대로 유지 -->
                            <span class="point_list_wrap">
                                <span class="input_con_name">포인트 내역</span>
                                <span class="section_table_wrap member_table member_table1">
                                    <table class="section_table" cellspacing="0" cellpadding="0">
                                        <thead>
                                            <tr>
                                                <td class="td_num">No.</td>
                                                <td class="td_id">포인트ID</td> 
                                                <td class="td_name">포인트</td>   
                                                <td class="td_date">변경일자</td>    
                                                <td class="td_state">구분</td>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td class="td_num">5</td>
                                                <td class="td_id">3466233</td> 
                                                <td class="td_name td_notpay">- 100,000</td>  
                                                <td class="td_date">2025.07.25</td>    
                                                <td class="td_state"><span class="order_state2">환불</span></td>
                                            </tr>
                                            <tr>
                                                <td class="td_num">4</td>
                                                <td class="td_id">3466233</td> 
                                                <td class="td_name td_notpay">- 100,000</td>  
                                                <td class="td_date">2025.07.25</td>    
                                                <td class="td_state"><span class="order_state2">환불</span></td>
                                            </tr>
                                            <tr>
                                                <td class="td_num">3</td>
                                                <td class="td_id">3466233</td> 
                                                <td class="td_name td_notpay">- 100,000</td>  
                                                <td class="td_date">2025.07.25</td>    
                                                <td class="td_state"><span class="order_state2">환불</span></td>
                                            </tr>
                                            <tr>
                                                <td class="td_num">2</td>
                                                <td class="td_id">4567865</td> 
                                                <td class="td_name td_notpay">- 1000,000</td>  
                                                <td class="td_date">2025.07.25</td>    
                                                <td class="td_state"><span class="order_state3">사용</span></td>
                                            </tr>
                                            <tr>
                                                <td class="td_num">1</td>
                                                <td class="td_id">4566641</td> 
                                                <td class="td_name td_pay">+ 1,000,000</td>  
                                                <td class="td_date">2025.07.25</td>    
                                                <td class="td_state"><span class="order_state4">충전</span></td>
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

                        <%-- <span class="storage_item_inner">
                            <span class="input_title">발주내역 </span>
							<button type="button" class="btn_small"
							        onclick="location.href='${pageContext.request.contextPath}/admin/orderinglist?userNo=${member.userNo}'">
							  전체보기
							</button>

                            <!-- ▼▼▼ 여기부터 '발주내역' 표/페이징 추가 (다른 코드 미변경) ▼▼▼ -->
                            <span class="section_table_wrap" style="margin-top:12px;">
                                <table class="section_table" cellspacing="0" cellpadding="0">
                                    <thead>
                                        <tr>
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
                                    <tbody id="orderTbody">
                                        <tr>
                                            <td colspan="11" style="text-align:center;color:#888;">로딩중...</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </span>
                            <span class="section_page_wrap">
                                <span class="section_page_inner" id="orderPager"></span>
                            </span>
                            <!-- ▲▲▲ 발주내역 추가 끝 ▲▲▲ --> --%>

                        </span>
                    </span>
                </span>
            </span>
        </span>
    </span>

    <style>
        .storage_item_inner{width: 100%; display: inline-block; float: left; padding-bottom: 25px; margin-bottom: 25px; border-bottom: 5px solid #f5f6f7;}
        .storage_item_inner:last-child{margin-bottom: 0; padding-bottom: 0; border-bottom: 0;}
        .point_list_wrap{width: 100%; display: inline-block; float: left; margin-top: 4px;}
        .point_list_wrap .section_table_wrap{margin-top: 0;}
        .user_toggle{float: unset;}
        .user_toggle::before{display: none;}
        .point_container{width: 100%; display: inline-block; float: left; height: 35px; border: 1px solid #ddd; border-radius: 7px; margin-bottom: 15px;}
        .potin_con{width: 33.333%; display: flex; justify-content: center; float: left; border-right: 1px solid #ddd; height: 100%; line-height: 33px; font-size: 12px;}
        .potin_con:last-child{border-right: 0;}
        .potin_con_inner{display: inline-block; float: left; height: 100%;}
        .potin_con_name{display: inline-block; float: left; margin-right: 8px; font-weight: 600; color: #666;}
        .potin_con_sub{display: inline-block; float: left; font-weight: 800;}
        .potin_con_sub_minus{color: #e2424a;}
        .btn_small{height:32px;padding:0 10px;border:1px solid #ddd;border-radius:6px;background:#fff;cursor:pointer}
		.btn_small:hover{background:#f5f6f7}
		.juso-panel{
		  position:absolute; left:0; right:0; top:38px; z-index:9999;
		  max-height:260px; overflow:auto; background:#fff; border:1px solid #ddd; border-radius:6px;
		  box-shadow:0 6px 16px rgba(0,0,0,.08); padding:6px;
		}
		.juso-item{display:block; padding:8px 10px; border-radius:6px; cursor:pointer}
		.juso-item:hover{background:#f5f6f7}
		.juso-main{display:block; font-weight:700}
		.juso-sub{display:block; color:#666; font-size:12px; margin-top:2px}
		
    </style>

</body>












<script>
/* ===== 공통 유틸 ===== */
function toNum(v){
  v = (v||'').toString().trim();
  if (!v || v.toLowerCase()==='null' || v.toLowerCase()==='nan') return NaN;
  var n = parseFloat(v);
  return Number.isFinite(n) ? n : NaN;
}

/* JSP EL 안전 주입 */
const CTX     = '<c:out value="${pageContext.request.contextPath}"/>';
const USER_NO = <c:out value="${member.userNo}"/>;
const BCNC_NO = <c:out value="${member.bcncNo}"/>;

/* ===== Kakao SDK 로더 ===== */
function withKakao(cb){
  if (window.kakao && window.kakao.maps) { kakao.maps.load(cb); return; }
  var s = document.createElement('script');
  s.src = 'https://dapi.kakao.com/v2/maps/sdk.js?appkey=8f479f61ba44400e9542bc93de08f790&libraries=services&autoload=false';
  s.onload = function(){ kakao.maps.load(cb); };
  document.head.appendChild(s);
}
function withKakaoReady(cb){
  if (window.kakao && window.kakao.maps && window.kakao.maps.services){
    return kakao.maps.load(cb);
  }
  var s = document.createElement('script');
  s.src = 'https://dapi.kakao.com/v2/maps/sdk.js?appkey=8f479f61ba44400e9542bc93de08f790&libraries=services&autoload=false';
  s.onload = function(){ kakao.maps.load(cb); };
  document.head.appendChild(s);
}

/* 전역 지오코딩 */
async function geocodeWithKakao(addr){
  return new Promise(function(resolve){
    withKakaoReady(function(){
      var geocoder = new kakao.maps.services.Geocoder();
      geocoder.addressSearch(addr, function(result, status){
        if (status === kakao.maps.services.Status.OK && result && result.length){
          resolve({ lat: parseFloat(result[0].y), lng: parseFloat(result[0].x) });
        } else { resolve(null); }
      });
    });
  });
}

/* ===== DB에서 위도/경도 초기값(약국) ===== */
var initLat = toNum('<c:out value="${member.bcncLa}"/>'); // 위도
var initLng = toNum('<c:out value="${member.bcncLo}"/>'); // 경도

/* ===== 지도 생성 & 전역 갱신 함수 ===== */
withKakao(function(){
  var has = Number.isFinite(initLat) && Number.isFinite(initLng);
  var center = has ? new kakao.maps.LatLng(initLat, initLng)
                   : new kakao.maps.LatLng(36.351, 127.386); // 기본 좌표(대전)

  var map = new kakao.maps.Map(document.getElementById('map'), {
    center: center, level: 3
  });
  var marker = new kakao.maps.Marker({ position: center });
  marker.setMap(map);

  // 약국 주소/상세주소로 좌표 바뀔 때 지도 이동
  window.updateMapByLatLng = function(la, lo){
    var pos = new kakao.maps.LatLng(la, lo);
    map.setCenter(pos);
    marker.setPosition(pos);
  };
});

/* ===== 카테고리 (최대 5개) ===== */
$(function(){
  const MAX = 5;
  const $wrap = $('#categoryTabWrap');
  const $hidden = $('#categoryValues');
  const $hiddenJson = $('#categoryValuesJson');

  function syncHidden(){
    const ids = $wrap.find('.category_tab_on').map(function(){
      return Number($(this).data('no'));
    }).get();
    $hidden.val(ids.join(','));
    $hiddenJson.val(JSON.stringify(ids));
  }
  syncHidden();

  $wrap.on('click', '.category_tab', function(){
    const $t = $(this);
    const isOn = $t.hasClass('category_tab_on');
    const countOn = $wrap.find('.category_tab_on').length;

    if (!isOn && countOn >= MAX){
      alert('최대 ' + MAX + '개까지 선택 가능합니다.');
      return;
    }
    $t.toggleClass('category_tab_on');
    syncHidden();
  });
});

/* ===== 달력 ===== */
$(function(){
  $("#datepicker1").datepicker({dateFormat:'yy년 m월 dd일'});
});

/* ===== select 토글 공통 ===== */
$(document).ready(function(){
  $(".toggle_btn").on("click", function () { $(this).toggleClass("toggle_btn_on"); });

  $(".input_con_select_wrap1 .input_con_select").click(function(){
    $(this).siblings(".input_con_option_wrap").slideToggle();
  });
  $(".input_con_select_wrap1 .input_con_option").click(function(){
    var t = $(this).text();
    $(".input_con_select_wrap1 .input_con_select").text(t);
    $(".input_con_option_wrap").slideUp();
  });

  $(".input_con_select_wrap2 .input_con_select").click(function(){
    $(this).siblings(".input_con_option_wrap").slideToggle();
  });
  $(".input_con_select_wrap2 .input_con_option").click(function(){
    var t = $(this).text();
    $(".input_con_select_wrap2 .input_con_select .current_value").text(t);
    $(".input_con_option_wrap").slideUp();
  });

  $(".input_con_select_wrap3 .input_con_select").click(function(){
    $(this).siblings(".input_con_option_wrap").slideToggle();
  });
  $(".input_con_select_wrap3 .input_con_option").click(function(){
    var t = $(this).text();
    $(".input_con_select_wrap3 .input_con_select").text(t);
    $(".input_con_option_wrap").slideUp();
  });

  $(".input_con_select_wrap_sms .input_con_select").click(function(){
    $(this).siblings(".input_con_option_wrap").slideToggle();
  });
  $(".input_con_select_wrap_sms .input_con_option").click(function(){
    var t = $(this).text();
    $(".input_con_select_wrap_sms .input_con_select").text(t);
    $(".input_con_option_wrap").slideUp();
  });
});

/* ===== 영업시간 ===== */
var BSN_TIMES = [];
<c:forEach var="t" items="${bsnTimes}">
  BSN_TIMES.push({
    day:       '<c:out value="${t.day}"/>',
    beginTime: '<c:out value="${t.beginTime}"/>',
    closTime:  '<c:out value="${t.closTime}"/>',
    ceckYn:    '<c:out value="${t.ceckYn}"/>',
    rm:        '<c:out value="${t.rm}"/>'
  });
</c:forEach>

const DAY_LABELS = ['월요일','화요일','수요일','목요일','금요일','토요일','일요일'];
const DAY_SAVE   = ['월','화','수','목','금','토','일'];

function labelToDaySave(label){
  const i = DAY_LABELS.indexOf(label.trim());
  return i >= 0 ? DAY_SAVE[i] : label.trim();
}

function fillBsnTimes(times){
  $('.input_time_container .input_time_con').each(function(){
    const $row = $(this);
    const label = $row.find('.input_time_day').text().trim();
    const day   = labelToDaySave(label);
    const it    = (times || []).find(t => (t.day||'') === day);

    const $chk  = $row.find('.input_time_check input[type="checkbox"]');
    const $beg  = $row.find('input[type="time"]').eq(0);
    const $end  = $row.find('input[type="time"]').eq(1);

    if (it){
      $chk.prop('checked', (it.ceckYn||'N') === 'Y');
      if (it.beginTime && it.beginTime.length >= 4) $beg.val(it.beginTime);
      if (it.closTime  && it.closTime.length  >= 4) $end.val(it.closTime);
    }
  });
}

function readBsnTimes(){
  const out = [];
  let invalid = false;

  $('.input_time_container .input_time_con').each(function(){
    const $row  = $(this);
    const label = $row.find('.input_time_day').text().trim();
    const day   = labelToDaySave(label);

    const open  = $row.find('.input_time_check input[type="checkbox"]').prop('checked');
    const beg   = $row.find('input[type="time"]').eq(0).val() || null;
    const end   = $row.find('input[type="time"]').eq(1).val() || null;

    if (beg && end){
      const [bh,bm] = beg.split(':').map(Number);
      const [eh,em] = end.split(':').map(Number);
      if (bh*60 + bm > eh*60 + em){
        alert(label + '의 오픈시간은 마감시간보다 빠르거나 같아야 합니다.');
        invalid = true;
        return false; // break
      }
    }

    out.push({ day, beginTime: beg, closTime: end, ceckYn: open ? 'Y' : 'N', rm: null });
  });

  return invalid ? null : out;
}

// 최초 1회 세팅
$(function(){ fillBsnTimes(BSN_TIMES); });

/* ===== 주소 검색(행안부) - 약국 전용 바인딩 ===== */
(function(){
  const JUSO_API = "https://www.juso.go.kr/addrlink/addrLinkApiJsonp.do";
  const SEARCH_API_KEY = "devU01TX0FVVEgyMDI1MDgxMzIyMjEwNTExNjA2OTM=";

  // ★ 약국용 셀렉터 사용
  const $addr   = $("#pharmAddr");
  const $detail = $("#pharmAddrDetail");
  const $btn    = $("#pharmAddrSearchBtn");
  const $panel  = $("#pharmJusoPanel");

  // 주소 입력 시 좌표 초기화 + 디바운스 검색
  let timer = null;
  $addr.on("input", function(){
    $("#lat,#lng").val(""); // 약국용 히든 1쌍만 유지하세요!
    clearTimeout(timer);
    const q = this.value.trim();
    if(!q){ $panel.hide().empty(); return; }
    timer = setTimeout(function(){ searchJuso(q, 1); }, 250);
  });

  // 버튼 검색
  $btn.on("click", function(){
    const q = $addr.val().trim();
    if(q) searchJuso(q, 1);
  });

  // 외부 클릭 닫기
  $(document).on("click", function(e){
    if($(e.target).closest("#pharmJusoPanel,#pharmAddr,#pharmAddrSearchBtn").length === 0){
      $panel.hide();
    }
  });

  // 상세주소 변경 시 전체주소로 재지오코딩 → 지도 이동
  function geocodeFullAndUpdate(){
    const base = $addr.val().trim();
    const d    = $detail.val().trim();
    const full = [base, d].filter(Boolean).join(' ');
    if(!full) return;
    geocodeWithKakao(full).then(g => {
      if (g){
        $('#lat').val(g.lat);
        $('#lng').val(g.lng);
        window.updateMapByLatLng && window.updateMapByLatLng(g.lat, g.lng);
      }
    });
  }
  $detail.on('change blur', geocodeFullAndUpdate);
  $addr.on('blur', geocodeFullAndUpdate);

  function searchJuso(keyword, page){
    $.ajax({
      url: JUSO_API,
      type: "GET",
      dataType: "jsonp",
      data: {
        confmKey     : SEARCH_API_KEY,
        currentPage  : page || 1,
        countPerPage : 10,
        keyword      : keyword,
        resultType   : "json",
        addInfoYn    : "Y"
      },
      success: function(res){
        try{
          const list = (res && res.results && res.results.juso) || [];
          renderList(list);
        }catch(e){ renderError("파싱 오류"); }
      },
      error: function(){ renderError("네트워크 오류"); }
    });
  }

  function renderList(list){
    $panel.empty();
    if(!list || !list.length){ $panel.hide(); return; }

    list.forEach(function(it){
      const road  = it.roadAddr || it.roadAddrPart1 || "";
      const jibun = it.jibunAddr || "";
      const zip   = it.zipNo || "";
      const x     = it.entX || ""; // 경도
      const y     = it.entY || ""; // 위도

      const $item = $('<span class="juso-item"></span>');
      $item.append($('<span class="juso-main"></span>').text(road || jibun));
      $item.append($('<span class="juso-sub"></span>').text(
        (jibun && road ? jibun + " · " : "") + (road || jibun) + (zip ? " ("+zip+")" : "")
      ));

      $item.on("click", async function(){
        const addr = road || jibun;
        $addr.val(addr);

        // 1순위: 행안부 좌표, 2순위: (상세 포함) 카카오 지오코딩
        let lat = y && !isNaN(+y) ? parseFloat(y) : null;
        let lng = x && !isNaN(+x) ? parseFloat(x) : null;

        if ($detail.val().trim()){
          const full = [addr, $detail.val().trim()].join(' ');
          const gfull = await geocodeWithKakao(full);
          if (gfull){ lat = gfull.lat; lng = gfull.lng; }
        } else if (lat == null || lng == null){
          const g = await geocodeWithKakao(addr);
          if (g){ lat = g.lat; lng = g.lng; }
        }

        if (lat != null && lng != null){
          $("#lat").val(lat);
          $("#lng").val(lng);
          window.updateMapByLatLng && window.updateMapByLatLng(lat, lng);
        } else {
          alert("좌표를 찾지 못했습니다. 주소를 더 구체적으로 입력해 주세요.");
        }
        $panel.hide().empty();
      });

      $panel.append($item);
    });

    $panel.show();
  }

  function renderError(msg){
    $panel.html(
      '<span class="juso-item"><span class="juso-main" style="color:#d00">검색 실패</span>'
      + '<span class="juso-sub">'+ msg +'</span></span>'
    ).show();
  }
})();


//===== 회원 주소 검색 바인딩 (지도/좌표 갱신 없음) =====
(function(){
  const JUSO_API = "https://www.juso.go.kr/addrlink/addrLinkApiJsonp.do";
  const SEARCH_API_KEY = "devU01TX0FVVEgyMDI1MDgxMzIyMjEwNTExNjA2OTM=";

  const $addr   = $("#addr");          // 회원 주소
  const $detail = $("#addrDetail");    // 회원 상세주소
  const $btn    = $("#addrSearchBtn");
  const $panel  = $("#jusoPanel");

  let timer = null;
  $addr.on("input", function(){
    clearTimeout(timer);
    const q = this.value.trim();
    if(!q){ $panel.hide().empty(); return; }
    timer = setTimeout(function(){ searchJuso(q, 1); }, 250);
  });

  $btn.on("click", function(){
    const q = $addr.val().trim();
    if(q) searchJuso(q, 1);
  });

  $(document).on("click", function(e){
    if($(e.target).closest("#jusoPanel,#addr,#addrSearchBtn").length === 0){
      $panel.hide();
    }
  });

  function searchJuso(keyword, page){
    $.ajax({
      url: JUSO_API, type: "GET", dataType: "jsonp",
      data: { confmKey: SEARCH_API_KEY, currentPage: page||1, countPerPage: 10, keyword, resultType: "json" },
      success: function(res){
        const list = (res && res.results && res.results.juso) || [];
        renderList(list);
      },
      error: function(){ renderError("네트워크 오류"); }
    });
  }

  function renderList(list){
    $panel.empty();
    if(!list || !list.length){ $panel.hide(); return; }

    list.forEach(function(it){
      const road  = it.roadAddr || it.roadAddrPart1 || "";
      const jibun = it.jibunAddr || "";
      const zip   = it.zipNo || "";

      const $item = $('<span class="juso-item"></span>');
      $item.append($('<span class="juso-main"></span>').text(road || jibun));
      $item.append($('<span class="juso-sub"></span>').text(
        (jibun && road ? jibun + " · " : "") + (road || jibun) + (zip ? " ("+zip+")" : "")
      ));

      $item.on("click", function(){
        $addr.val(road || jibun);  // 회원 주소만 채움
        $panel.hide().empty();
      });

      $panel.append($item);
    });

    $panel.show();
  }

  function renderError(msg){
    $panel.html(
      '<span class="juso-item"><span class="juso-main" style="color:#d00">검색 실패</span>'
      + '<span class="juso-sub">'+ msg +'</span></span>'
    ).show();
  }
})();
/* ===== 저장 ===== */
$(function(){
  $('.add_btn').on('click', async function () {
    // 카테고리 선택
    const ctgryNos = JSON.parse($('#categoryValuesJson').val() || '[]');

    // 좌표 검증 (약국 기준)
    let la = parseFloat($('#lat').val());
    let lo = parseFloat($('#lng').val());
    la = Number.isFinite(la) ? la : null;
    lo = Number.isFinite(lo) ? lo : null;

    const addrText   = $('#pharmAddr').val().trim();        // ★ 약국 주소
    const detailText = $('#pharmAddrDetail').val().trim();  // ★ 약국 상세주소

    if (addrText && (la == null || lo == null)){
      alert('약국 주소 좌표가 없습니다. 검색 목록에서 선택하거나 상세주소 입력 후 잠시만 기다려 주세요.');
      return;
    }

    // 영업시간
    const times = readBsnTimes();
    if (times === null) return;

    // 페이로드 (약국 주소/상세주소 사용)
    const payload = {
      userNo: USER_NO,

      // 회원
      userSttus   : $('.input_con_select_wrap1 .input_con_select').text().trim(),
      userLoginId : $('input[placeholder="아이디"]').val().trim(),
      userNm      : $('input[placeholder="이름"]').val().trim(),
      userMbTelNum: $('input[placeholder="연락처"]').val().trim(),
      userEmail   : $('input[placeholder="이메일"]').val().trim(),
      userBassAdres   : $('#addr').val().trim(),
      userDetailAdres : $('#addrDetail').val().trim(),

      // 거래처(약국)
      bcncNo      : BCNC_NO,
      process     : $('.input_con_select_wrap2 .input_con_select').text().trim(),
      runSttus    : $('.input_con_select_wrap3 .input_con_select').text().trim(),
      bcncNm      : $('input[placeholder="거래처명"]').val().trim(),
      bcncTelno   : $('input[placeholder="연락처(약국)"]').val().trim(),
      bcncBizrnoNo: $('input[placeholder="사업자등록번호"]').val().trim(),
      bcncLcnsNo  : $('input[placeholder="면허번호"]').val().trim(),
      bcncAdres   : addrText,
      bcncDetailAdres: detailText,   // ★ 상세주소
      bcncLa      : la,
      bcncLo      : lo,

      // 알림
      smsYn: ($('.input_con_select_wrap_sms .input_con_select').text().trim() === '사용') ? 'Y' : 'N',

      // 카테고리
      ctgryNos: ctgryNos
    };

    // CSRF
    const csrfToken  = $('meta[name="_csrf"]').attr('content');
    const csrfHeader = $('meta[name="_csrf_header"]').attr('content') || 'X-CSRF-TOKEN';
    const headers = { 'Content-Type': 'application/json;charset=UTF-8' };
    headers[csrfHeader] = csrfToken;

    try {
      // (A) 기본정보 저장
      const resA = await fetch(CTX + '/admin/pharm/' + USER_NO, {
        method: 'POST', headers, body: JSON.stringify(payload)
      });
      const dataA = await resA.json();
      if (!resA.ok || dataA.result !== 'OK') throw new Error('기본정보 저장 실패');

      // (B) 영업시간 저장(배치 UPSERT)
      const resB = await fetch(CTX + '/admin/pharm/' + BCNC_NO + '/bsn-times', {
        method: 'POST', headers, body: JSON.stringify(times)
      });
      const dataB = await resB.json();
      if (!resB.ok || dataB.result !== 'OK') throw new Error('영업시간 저장 실패');

      alert('저장되었습니다.');
      location.reload();
    } catch (e) {
      console.error(e);
      alert(e.message || '저장 중 오류가 발생했습니다.');
    }
  });
});





//포인트
// 포인트 내역 로딩/페이징
(function(){
  const $tbody = document.querySelector('.point_list_wrap .section_table tbody');
  const $pager = document.querySelector('.point_list_wrap .section_page_inner');
  const PAGE_SIZE = 10;

  function fmtNumber(n){
    if (n == null) return '';
    return String(n).replace(/\B(?=(\d{3})+(?!\d))/g, ',');
  }

  function stateBadge(ty){
    ty = (ty||'').trim();
    if (ty === '충전') return '<span class="order_state4">충전</span>';
    return '<span class="order_state2">' + ty + '</span>';
  }

  function signedPoint(ty, p){
    ty = (ty||'').trim();
    var sign = (ty === '충전') ? '+' : ' ';
    var cls  = (sign === '+') ? 'td_pay' : 'td_notpay';
    return '<td class="td_name ' + cls + '">' + sign + ' ' + fmtNumber(p) + '</td>';
  }

  async function load(page){
    page = page || 1;
    var url = CTX + '/admin/pharm/' + BCNC_NO + '/points?page=' + page + '&size=' + PAGE_SIZE;
    var res = await fetch(url, { headers: { 'Accept':'application/json' }});
    var data = await res.json();

    var list  = data.list  || [];
    var total = data.total || 0;
    var size  = data.size  || PAGE_SIZE;
    var offset = (page-1)*size;

    // tbody
    if(!list.length){
      $tbody.innerHTML = '<tr><td></td><td colspan="4" style="text-align:center;color:#888;">포인트 내역이 없습니다.</td></tr>';
    }else{
      var html = '';
      for (var i=0; i<list.length; i++){
        var row = list[i];
        var no  = total - (offset + i); // 역순 번호
        html += ''
          + '<tr>'
          +   '<td class="td_num">' + no + '</td>'
          +   '<td class="td_id">' + row.bcncPointDtlsNo + '</td>'
          +     signedPoint(row.bcncPointTy, row.bcncChangePoint)
          +   '<td class="td_date">' + (row.bcncPointChangeDt || '') + '</td>'
          +   '<td class="td_state">' + stateBadge(row.bcncPointTy) + '</td>'
          + '</tr>';
      }
      $tbody.innerHTML = html;
    }

    // 페이징
    var totalPages = Math.max(1, Math.ceil(total/size));
    var start = Math.max(1, page-2);
    var end   = Math.min(totalPages, start+4);

    var pagesHtml = '';
    pagesHtml += '<span class="section_page ' + (page<=1?'page_off':'') + ' page_prev" data-go="' + (page-1) + '">이전</span>';
    for (var p=start; p<=end; p++){
      pagesHtml += '<span class="section_page ' + (p===page?'page_on':'') + '" data-go="' + p + '">' + p + '</span>';
    }
    pagesHtml += '<span class="section_page ' + (page>=totalPages?'page_off':'') + ' page_next" data-go="' + (page+1) + '">다음</span>';
    $pager.innerHTML = pagesHtml;

    // 클릭 바인딩
    Array.prototype.forEach.call($pager.querySelectorAll('.section_page'), function(el){
      var go = parseInt(el.getAttribute('data-go'),10);
      if(!isNaN(go) && go>=1 && go<=totalPages){
        el.addEventListener('click', function(){ load(go); });
      }
    });
  }

  // 최초 로딩
  load(1);
})();


// ===== 발주내역 로딩/페이징 (신규 추가) =====
(function(){
  const $tbody = document.getElementById('orderTbody');
  const $pager = document.getElementById('orderPager');
  const PAGE_SIZE = 10;

  function fmt(n){
    if(n == null) return '';
    return String(n).replace(/\B(?=(\d{3})+(?!\d))/g, ',');
  }
  function stateBadge(st){
    st = (st||'').trim();
    if (st === '요청') return '<span class="order_state1">요청</span>';
    if (st === '승인') return '<span class="order_state0">승인</span>';
    if (st === '반려') return '<span class="order_state3">반려</span>';
    if (st === '취소') return '<span class="order_state2">취소</span>';
    return '<span class="order_state2">' + st + '</span>';
  }

  async function load(page){
    page = page || 1;
    var qs = new URLSearchParams({ page: page, size: PAGE_SIZE, userNo: USER_NO }).toString();
    var url = CTX + '/admin/ordering?' + qs;
    var res = await fetch(url, { headers: { 'Accept': 'application/json' }});
    var data = await res.json();

    var list  = data.list  || [];
    var total = data.total || 0;
    var size  = (data.pageInfo && data.pageInfo.size) ? data.pageInfo.size : PAGE_SIZE;
    var totalPages = Math.max(1, Math.ceil(total / size));

    if (!list.length){
      $tbody.innerHTML = '<tr><td colspan="11" style="text-align:center;color:#888;">발주내역이 없습니다.</td></tr>';
    } else {
      var rows = '';
      for (var i=0;i<list.length;i++){
        var r = list[i];
        rows += ''
          + '<tr>'
          + '<td class="td_wholePrice">' + (r.orderingNo||'') + '</td>'
          + '<td class="td_brand">'      + (r.bcncNm||'')     + '</td>'
          + '<td class="td_orderer">'    + (r.ownerNm||'')    + '</td>'
          + '<td class="td_name">'       + (r.orderItems||'') + '</td>'
          + '<td class="td_price">'      + fmt(r.totalQty)    + '</td>'
          + '<td class="td_price">'      + fmt(r.totalAmt)    + '</td>'
          + '<td class="td_type">'       + (r.payMethod||'')  + '</td>'
          + '<td class="td_price">'      + fmt(r.usedPoint||0)+ '</td>'
          + '<td class="td_date">'       + (r.orderDe||'')    + '</td>'
          + '<td class="td_state">'      + stateBadge(r.state)+ '</td>'
          + '<td class="td_view"><button type="button" onclick="location.href=\'' + CTX + '/admin/ordering/detail?orderingNo=' + (r.orderingNo||'') + '\'"><img src="' + CTX + '/resources/admin/img/icon/search.svg" alt="상세보기"></button></td>'
          + '</tr>';
      }
      $tbody.innerHTML = rows;
    }

    var pageNum = page;
    var prev = pageNum - 1;
    var next = pageNum + 1;
    var start = Math.max(1, pageNum - 2);
    var end   = Math.min(totalPages, start + 4);

    var html = '';
    html += '<span class="section_page ' + (pageNum<=1?'page_off':'') + ' page_prev" data-go="' + prev + '">이전</span>';
    for (var p=start; p<=end; p++){
      html += '<span class="section_page ' + (p===pageNum?'page_on':'') + '" data-go="' + p + '">' + p + '</span>';
    }
    html += '<span class="section_page ' + (pageNum>=totalPages?'page_off':'') + ' page_next" data-go="' + next + '">다음</span>';
    $pager.innerHTML = html;

    Array.prototype.forEach.call($pager.querySelectorAll('.section_page'), function(el){
      var go = parseInt(el.getAttribute('data-go'),10);
      if(!isNaN(go) && go>=1 && go<=totalPages){
        el.addEventListener('click', function(){ load(go); });
      }
    });
  }

  load(1);
})();
</script>



</html>
