<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>


<!DOCTYPE html>
<html>
  <%@include file="/WEB-INF/views/pharmModule/head.jsp" %>


<c:set var="brRaw" value="${member.userBrthdy}" />
<c:set var="brDigits" value="${fn:replace(fn:replace(brRaw,'/',''),'-','')}" />

<c:choose>
  <c:when test="${not empty brDigits and fn:length(brDigits) == 8}">
    <c:set var="brDisplay" value="${brDigits}" />
  </c:when>

  <c:when test="${not empty brDigits and fn:length(brDigits) == 6}">
    <fmt:parseDate value="${brDigits}" pattern="yyMMdd" var="bd" />
    <c:set var="brDisplay"><fmt:formatDate value="${bd}" pattern="yyyyMMdd"/></c:set>
  </c:when>

  <c:otherwise>
    <c:set var="brDisplay" value=""/>
  </c:otherwise>
</c:choose>

<body>
  <span class="wrap">
    <%@include file="/WEB-INF/views/pharmModule/header.jsp" %>

    <span class="bottom_wrap">
      <span class="my_store_wrap">
        <span class="my_store_inner">

          <span class="my_store_top">
            <span class="sub_title">내 정보</span>
          </span>

          <style>
            .my_store_wrap{height: unset;}
            .my_store_container{width:100%; display:inline-block; float:left;}
            .my_store_con{width:100%; display:inline-block; float:left; margin-bottom:12px;}
            .my_store_name{width: 100%;
						    display: inline-block;
						    float: left;
						    margin-bottom: 4px;
						    font-weight: 600;
						    margin-top: 10px;}
            .my_store_input input, .my_store_input select{
              width:100%; height:40px; border:1px solid #ddd; border-radius:6px; padding:0 10px; font-weight:600;
            }
            .my_store_grid{display:grid; grid-template-columns:1fr 1fr; gap:10px;}
            .my_store_btn_outwrap{width:100%; display:inline-block; float:left; margin-top:18px;}
            .my_store_btn_wrap .my_store_btn{width: calc(50% - 2.5px); height:40px; line-height:38px; border:1px solid #ddd; border-radius:6px; text-align:center; font-weight:600;}
            .cancel_btn{background:#eee;}
            .primary_btn{background:#333; color:#fff; border-color:#333;}
            .section_title{margin-top:16px; margin-bottom:20px; font-weight:700; font-size: 15;}
          </style>
			
			
		



          <span class="my_store_container" id="formArea">
            <!-- 기본 정보 -->
            <span class="section_title">기본 정보</span>
            
            <div class="my_store_grid">
              <span class="my_store_con">
                <span class="my_store_name">이름</span>
                <span class="my_store_input"><input id="userNm" type="text" value="${member.userNm}" placeholder="이름"></span>
              </span>
              <span class="my_store_con">
                <span class="my_store_name">로그인 ID</span>
                <span class="my_store_input"><input id="userLoginId" type="text" value="${member.userLoginId}" disabled></span>
              </span>
              <span class="my_store_con">
                <span class="my_store_name">생년월일</span>
                <span class="my_store_input"><input id="userBrthdy" type="text" value="${brDisplay}" placeholder="YYYYMMDD"></span>
              </span>
              <span class="my_store_con">
                <span class="my_store_name">이메일</span>
                <span class="my_store_input"><input id="userEmail" type="email" value="${member.userEmail}" placeholder="email@example.com"></span>
              </span>
              <span class="my_store_con">
                <span class="my_store_name">일반전화</span>
                <span class="my_store_input"><input id="userTelNo" type="text" value="${member.userTelNo}" placeholder="02-000-0000"></span>
              </span>
              <span class="my_store_con">
                <span class="my_store_name">휴대전화</span>
                <span class="my_store_input"><input id="userMbTelNum" type="text" value="${member.userMbTelNum}" placeholder="010-0000-0000"></span>
              </span>
            </div>

            <!-- 주소 -->
            <span class="section_title">주소</span>
            <div class="my_store_grid">
              <span class="my_store_con" style="grid-column: 1 / span 2;">
                <span class="my_store_name">기본주소</span>
                <span class="my_store_input"><input id="userBassAdres" type="text" value="${member.userBassAdres}" placeholder="기본주소"></span>
              </span>
              <span class="my_store_con" style="grid-column: 1 / span 2;">
                <span class="my_store_name">상세주소</span>
                <span class="my_store_input"><input id="userDetailAdres" type="text" value="${member.userDetailAdres}" placeholder="상세주소"></span>
              </span>
            </div>

            <!-- 기타 -->
            <span class="section_title">기타</span>
            <div class="my_store_grid">
              <span class="my_store_con">
                <span class="my_store_name">가입일</span>
                <span class="my_store_input"><input id="userSbscrDe" type="text" value="${member.userSbscrDe}" disabled></span>
              </span>
          
              <%-- <span class="my_store_con">
                <span class="my_store_name">SNS 수신동의</span>
                <span class="my_store_input">
                  <select id="smsYn">
                    <option value="N" ${member.smsYn!='Y'?'selected':''}>N</option>
                    <option value="Y" ${member.smsYn=='Y'?'selected':''}>Y</option>
                  </select>
                </span>
              </span> --%>
            </div>
          </span>

          <span class="my_store_btn_outwrap" id="saveBar">
            <span class="my_store_btn_wrap">
              <button type="button" class="my_store_btn cancel_btn" id="cancelBtn">취소</button>
              <button type="button" class="my_store_btn primary_btn" id="saveBtn">저장</button>
            </span>
          </span>

        </span>
      </span>
    </span>
  </span>

<script>
  const CTX_RAW = '<c:out value="${pageContext.request.contextPath}"/>' || '';
  const CTX     = (CTX_RAW === '/' ? '' : CTX_RAW);
  const BASE    = CTX + '/pharmacist/mypage';

  const csrfToken  = document.querySelector('meta[name="_csrf"]')?.content || '';
  const csrfHeader = document.querySelector('meta[name="_csrf_header"]')?.content || 'X-CSRF-TOKEN';
  const headers    = { 'Content-Type':'application/json;charset=UTF-8' };
  if (csrfToken) headers[csrfHeader] = csrfToken;

  function v(id){ return (document.getElementById(id)?.value || '').trim(); }
  function s(id){ return document.getElementById(id)?.value || null; }

  let dirty=false, saving=false;
  document.getElementById('formArea').addEventListener('input', ()=> dirty=true);
  document.getElementById('cancelBtn').addEventListener('click', ()=> { if(!dirty || confirm('변경을 취소할까요?')) location.reload(); });

  async function postJson(url, body){
    const r = await fetch(url,{method:'POST', headers, credentials:'same-origin', body:JSON.stringify(body)});
    const data = await r.json().catch(()=> ({}));
    if(!r.ok) throw new Error(data?.message || ('HTTP '+r.status));
    return data;
  }

  document.getElementById('saveBtn').addEventListener('click', async ()=>{
    if(saving) return; saving=true;

    try{
      // MemberVO에 '있는 것만' 보냄
      const payload = {
        userNm: v('userNm'),
        userBrthdy: v('userBrthdy'),
        userEmail: v('userEmail'),
        userTelNo: v('userTelNo'),
        userMbTelNum: v('userMbTelNum'),
        userBassAdres: v('userBassAdres'),
        userDetailAdres: v('userDetailAdres'),
        userTy: s('userTy') || null,
        userSttus: s('userSttus') || null,
        smsYn: s('smsYn') || 'N'
      };
      await postJson(BASE + '/save', payload);
      alert('저장 완료!');
      location.reload();
    }catch(e){
      console.error(e);
      alert(e.message || '저장 중 오류가 발생했습니다.');
    }finally{
      saving=false;
    }
  });
</script>
</body>
</html>
