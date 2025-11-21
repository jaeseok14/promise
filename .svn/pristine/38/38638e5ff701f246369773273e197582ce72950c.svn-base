<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>
<%@taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
	<!-- head태그 -->
	<%@include file="/WEB-INF/views/pharmModule/login_head.jsp" %>
<body>
    <style>
        /* 고정 */
        .mobile_container{padding: 0;}
        .field_error { color:#e03333; display:none; font-size:0.95em; margin-top:6px; }
        .server_error { color:#e03333; display:none; margin:8px 0; }
    </style>

    <span class="out_wrap">
        <span class="pc_background_wrap">
            <span class="pc_background_video">
                <video src="${pageContext.request.contextPath}/resources/pharmacist/img/video/pc_background.mp4" autoplay muted></video>
            </span>
            <span class="pc_background_cover"></span>
        </span>
        <span class="wrap">
            <span class="inner">
                <span class="container">
                    <span class="pc_container">
                        <span class="pc_wrap">
                            <span class="pc_logo">
                                <img src="${pageContext.request.contextPath}/resources/pharmacist/img/logo/main_logo.svg" alt="로고">
                            </span>
                            <span class="pc_title">복용 중인 약과 함께 먹어도
                                괜찮은지 확인하고,
                                근처 약국에서 빠르게 픽업하세요!
                            </span>
                            <span class="pc_box_wrap">
                                <span class="pc_box">
                                    <span class="pc_box_icon"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/pharmacy.png" alt="약국"></span>
                                    <span class="pc_box_info">
                                        <span class="pc_box_title">내 손안의 약국 쇼핑몰</span>
                                        <span class="pc_box_text">원하는 약을 간편하게 검색하고,
                                            믿을 수 있는 약국에서 바로 구매하세요.</span>
                                    </span>
                                </span>
                                <span class="pc_box">
                                    <span class="pc_box_icon"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/drugs.png" alt="약"></span>
                                    <span class="pc_box_info">
                                        <span class="pc_box_title">약, 함께 먹어도 될까?</span>
                                        <span class="pc_box_text">혼합 복용 가능 여부를 즉시 확인!
                                            복용 중인 약과 상호작용 위험을 체크해드립니다.</span>
                                    </span>
                                </span>
                                <span class="pc_box">
                                    <span class="pc_box_icon"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/map.png" alt="지도"></span>
                                    <span class="pc_box_info">
                                        <span class="pc_box_title">내 주변 약국 찾기</span>
                                        <span class="pc_box_text">현재 위치 기반으로
                                            가장 가까운 약국을 바로 안내해드려요.</span>
                                    </span>
                                </span>
                            </span>
                        </span>
                    </span>

                    <span class="mobile_container">

                        <a href="http://192.168.36.118:5173" class="home_btn">
                            <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/home.svg" alt="메인으로">
                        </a>

                        <span class="login_wrap">
                            <span class="login_inner">
                                <span class="login_logo">
                                    <img src="${pageContext.request.contextPath}/resources/pharmacist/img/logo/main_logo.svg" alt="로고">
                                </span>
                                <span class="login_notice">간단한 회원가입으로
                                    모든 서비스를 이용해보세요!</span>

                                <style>
                                    .login_tab_wrap{width: 100%; display: inline-block; float: left; margin-bottom: 10px;}
                                    .login_tab{width: 50%; display: flex; justify-content: center; float: left; height: 15px; position: relative;}
                                    .login_tab:first-child::after{content: ""; width: 1px; height: 12px; display: inline-block; float: left; background-color: #ccc; position: absolute; top: 50%; right: 0; transform: translateY(-50%);}
                                    .login_tab_input{width: 15px; height: 100%; display: inline-block; float: left; margin-right: 7px;}
                                    .login_tab_input input{width: 100%; height: 100%; display: inline-block; float: left; cursor: pointer;}
                                    .login_tab_name{display: inline-block; float: left; font-size: 1em; height: 100%; line-height: 15px; font-weight: 600; color: #333;}
                                </style>

                                <span class="login_tab_wrap">
                                    <span class="login_tab">
                                        <span class="login_tab_input">
                                            <input type="radio" name="login_tab_btn" value="http://192.168.36.118:5173/login">
                                        </span>
                                        <span class="login_tab_name">일반</span>
                                    </span>
                                    <span class="login_tab">
                                        <span class="login_tab_input">
                                            <input type="radio" name="login_tab_btn" value="/pharmacist/login" checked="checked">
                                        </span>
                                        <span class="login_tab_name">약사</span>
                                    </span>
                                </span>

                                <script>
                                    document.querySelectorAll("input[name='login_tab_btn']").forEach(radio => {
                                        radio.addEventListener("change", e => {
                                            if (e.target.checked) {
                                                window.location.href = e.target.value;
                                            }
                                        });
                                    });
                                </script>

                                <!-- novalidate: 브라우저 기본 required 팝업 끄고 커스텀 메시지 사용 -->
                                <form action="/pharmacist/login" method="post" novalidate>
                                    <input type="hidden" value="pharm" name="userType">
                                    <sec:csrfInput/>
                                    <span class="login_input_container">
                                        <span class="login_input_con">
                                            <span class="login_input">
                                                <input type="text" placeholder="아이디" name="username" autocomplete="username">
                                            </span>
                                            <!-- 아이디 공란 에러 -->
                                            <span id="idError" class="field_error" aria-live="polite">아이디를 입력하세요.</span>
                                        </span>
                                        <span class="login_input_con">
                                            <span class="login_input">
                                                <input type="password" placeholder="비밀번호" name="password" autocomplete="current-password">
                                            </span>
                                            <!-- 비밀번호 공란 에러 -->
                                            <span id="pwError" class="field_error" aria-live="polite">비밀번호를 입력하세요.</span>
                                        </span>
                                    </span>

                                    <!-- 서버 인증 실패 에러 (값이 있을 때만 JS로 표시) -->
                                    <span id="loginErrorMsg" class="server_error" aria-live="polite">
                                        <c:out value="${error}"/>
                                    </span>

                                    <span class="login_sub_wrap">
                                        <a href="http://192.168.36.118:5173/find_account" class="login_find_account">아이디/비밀번호 찾기</a>
                                    </span>

                                    <button type="submit" class="login_btn" id="loginBtn">로그인</button>
                                </form>

                                <a href="http://192.168.36.118:5173/signup_user" class="signup_btn">회원가입</a>

                                <!-- <span class="login_sns_wrap">
                                    <span class="login_sns_bar">SNS 계정으로 로그인</span>
                                    <span class="login_sns_btn_wrap">
                                        <span class="login_sns_btn">
                                            <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/icon-kakao.png" alt="카카오 로그인">
                                        </span>
                                        <span class="login_sns_btn">
                                            <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/icon-naver.png" alt="네이버 로그인">
                                        </span>
                                    </span>
                                </span> -->

                                <span class="login_copyrights">© Promise Corp.</span>
                            </span>
                        </span>

                    </span>
                </span>
            </span>
        </span>
    </span>

</body>

<script>
$(function(){
  $(".login_auto_btn").each(function(i){
    const id = "alarm_toggle_" + (i+1);
    $(this).html(
      '<span class="alarm_toggle">' +
        '<input type="checkbox" id="'+id+'" class="alarm_toggle_input">' +
        '<label for="'+id+'" class="alarm_toggle_label"></label>' +
      '</span>' +
      '<span class="login_auto_name">자동로그인</span>'
    );
  });

  $(document).on("change", ".alarm_toggle_input", function(){
    const on = $(this).is(":checked");
    // TODO: 서버/로컬 저장 등 처리
  });
});

// ====== 클라이언트 공란 체크 + 서버 에러 표시 분리 ======
document.addEventListener('DOMContentLoaded', function () {
  const form   = document.querySelector('form[action="/pharmacist/login"]');
  if (!form) return;

  const idInput = form.querySelector('input[name="username"]');
  const pwInput = form.querySelector('input[name="password"]');
  const idErr   = document.getElementById('idError');
  const pwErr   = document.getElementById('pwError');
  const svrErr  = document.getElementById('loginErrorMsg');

  // 서버가 넘겨준 에러(잘못된 자격증명)가 있으면 표시
  if (svrErr && svrErr.textContent.trim().length > 0) {
    svrErr.style.display = 'block';
  }

  function hideFieldErrors() {
    if (idErr) idErr.style.display = 'none';
    if (pwErr) pwErr.style.display = 'none';
  }
  function hideServerError() {
    if (svrErr) svrErr.style.display = 'none';
  }

  // 입력 시작 시 해당 필드 에러/서버 에러 숨기기 (리액트처럼 즉시 반응)
  idInput.addEventListener('input', function(){
    if (idErr) idErr.style.display = 'none';
    hideServerError();
  });
  pwInput.addEventListener('input', function(){
    if (pwErr) pwErr.style.display = 'none';
    hideServerError();
  });

  // 제출 시 공란 검사 → 공란이면 커스텀 메시지 표시하고 제출 막기
  form.addEventListener('submit', function (e) {
    hideFieldErrors();
    // 서버 에러는 입력검증 시 숨김 (다시 판단)
    hideServerError();

    const id = (idInput?.value || '').trim();
    const pw = (pwInput?.value || '').trim();

    // 아이디 공란
    if (!id) {
      e.preventDefault();
      if (idErr) { idErr.style.display = 'block'; }
      idInput.focus();
      return;
    }
    if (!pw) {
        e.preventDefault();
        if (pwErr) { pwErr.style.display = 'block'; }
        pwInput.focus();
        return;
      }
    
  });
});
</script>

</html>
