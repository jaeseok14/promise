<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c" %>
<%@taglib uri="jakarta.tags.functions" prefix="fn" %>
<%@taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>
<!DOCTYPE html>
<html>

  <!-- head태그 -->
  <%@include file="/WEB-INF/views/adminModule/head.jsp" %>

<body>
  <style>
    .field_error { color:#e03333; display:none; font-size:0.95em; margin-top:6px; }
    .server_error { color:#e03333; display:none; margin:8px 0; }
  </style>

  <span class="login_wrap">
    <span class="pc_background_wrap">
      <span class="pc_background_video">
        <video src="${pageContext.request.contextPath}/resources/admin/img/video/pc_background.mp4" autoplay muted></video>
      </span>
      <span class="pc_background_cover"></span>
    </span>

    <span class="login_box">
      <form id="adminLoginForm" action="/admin/login" method="post" novalidate>
        <input type="hidden" value="admin" name="userType">
        <span class="login_logo"><img src="${pageContext.request.contextPath}/resources/admin/img/logo/main_logo.svg" alt="로고"></span>

        <span class="login_input_wrap">
          <span class="login_input">
            <input type="text" placeholder="아이디" name="username" id="username" value="a001" autocomplete="username">
          </span>
          <!-- ▶ 아이디 공란 에러 span -->
          <span id="idErr" class="field_error" aria-live="polite">아이디를 입력하세요.</span>

          <span class="login_input">
            <input type="password" autocomplete="off" placeholder="비밀번호" name="password" id="password" value="1234" autocomplete="current-password">
          </span>
          <!-- ▶ 비밀번호 공란 에러 span -->
          <span id="pwErr" class="field_error" aria-live="polite">비밀번호를 입력하세요.</span>

          <!-- 서버 에러 문구(상단 공용) -->
          <c:if test="${not empty error}">
            <span id="inlineServerError" class="server_error">${error}</span>
          </c:if><br>

          <label style="display:inline-flex;align-items:center;gap:6px;cursor:pointer;">
            <input type="checkbox" name="remember-me">자동 로그인
          </label>

          <sec:csrfInput/>
        </span>

        <button type="submit" class="login_btn">로그인</button>
        <span class="login_notice">관리자 연락처 : 010-5445-4662</span>
      </form>
    </span>
  </span>

  <!-- 팝업들: 기본 숨김 -->
  <span class="text_popup login_id_check" style="display:none">
    <span class="text_popup_sub">일치하는 아이디가 없습니다</span>
    <span class="text_popup_btn_wrap">
      <span class="text_popup_btn text_popup_btn_full text_popup_btn_result">확인</span>
    </span>
  </span>

  <span class="text_popup login_pw_check" style="display:none">
    <span class="text_popup_sub">비밀번호가 일치하지 않습니다
      비밀번호를 잃어버리셨다면 관리자에게 문의해주세요</span>
    <span class="text_popup_btn_wrap">
      <span class="text_popup_btn text_popup_btn_full text_popup_btn_result">확인</span>
    </span>
  </span>

  <script>
    document.addEventListener('DOMContentLoaded', function () {
      const form     = document.getElementById('adminLoginForm');
      const idInput  = document.getElementById('username');
      const pwInput  = document.getElementById('password');

      // 필드별 에러 span
      const idErr    = document.getElementById('idErr');
      const pwErr    = document.getElementById('pwErr');

      // 서버 에러(상단 문구) + 팝업
      const svrErrEl = document.getElementById('inlineServerError');
      const idPopup  = document.querySelector('.text_popup.login_id_check');
      const pwPopup  = document.querySelector('.text_popup.login_pw_check');
      const okBtns   = document.querySelectorAll('.text_popup_btn_result');

      const show = el => { if (el) el.style.display = 'inline-block'; };
      const hide = el => { if (el) el.style.display = 'none'; };

      // 서버에서 온 에러 문구에 "아이디/비밀번호" 포함 여부로 팝업 선택
      const serverErr = '${fn:escapeXml(error)}';
      if (serverErr) {
        // 상단 문구 보이기
        if (svrErrEl) svrErrEl.style.display = 'block';

        const hasId = serverErr.indexOf('아이디') > -1;
        const hasPw = serverErr.indexOf('비밀번호') > -1;
        if (hasId) { show(idPopup); idInput?.focus(); }
        else if (hasPw) { show(pwPopup); pwInput?.focus(); }
      }

      // 입력 시 필드 에러/서버 에러 숨김
      idInput.addEventListener('input', function(){
        hide(idErr);
        hide(idPopup);
        hide(svrErrEl);
      });
      pwInput.addEventListener('input', function(){
        hide(pwErr);
        hide(pwPopup);
        hide(svrErrEl);
      });

      // 제출 시 공란 검사: 필드 span 먼저 사용, 포커스 부여
      form?.addEventListener('submit', function (e) {
        hide(idErr); hide(pwErr);
        hide(idPopup); hide(pwPopup);
        // 서버 에러는 입력검증 시 숨김
        hide(svrErrEl);

        const id = (idInput?.value || '').trim();
        const pw = (pwInput?.value || '').trim();

        if (!id) {
          e.preventDefault();
          show(idErr);
          idInput?.focus();
          return;
        }
        if (!pw) {
          e.preventDefault();
          show(pwErr);
          pwInput?.focus();
          return;
        }
        // 둘 다 입력됨 → 서버로 제출 (서버가 실패 판단 시 다음 렌더에서 svrErr/popup 노출)
      });

      // 팝업 확인 버튼 → 닫기
      okBtns.forEach(btn => btn.addEventListener('click', function () {
        hide(idPopup); hide(pwPopup);
      }));
    });
  </script>
</body>
</html>
