<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri = "jakarta.tags.core" prefix="c" %>
<%@ taglib uri = "jakarta.tags.functions" prefix = "fn"%>
<meta name="_csrf" content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>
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
                <span class="section_title">관리자회원 추가</span> 
                <span class="section_btn_wrap">
                    <button type="button" class="retire_btn">퇴사</button>
                    <button type="button" class="del_btn">삭제</button>
                    <button type="button" class="add_btn">저장</button>
                </span>
            </span>
            
            <span class="section_info_wrap">
                <span class="drug_info_wrap">
                    <span class="drug_info_top">
                        <span class="drug_info_code">관리자코드 : ${member.userNo }</span>
                      <span class="drug_info_date info_date_start">
						  입사일 :
						  <span>
						    <c:if test="${not empty member.ecnyDe}">
						      ${fn:substring(member.ecnyDe,0,4)}-${fn:substring(member.ecnyDe,4,6)}-${fn:substring(member.ecnyDe,6,8)} &nbsp; 
						    </c:if>
						  </span>
						</span>
						
						<span class="drug_info_date info_date_end" style="margin-left:12px;">
						  퇴사일 :
						  <span id="retireDeLabel">
						    <c:if test="${not empty member.retireDe}">
						      
						      ${fn:substring(member.retireDe,0,4)}-${fn:substring(member.retireDe,4,6)}-${fn:substring(member.retireDe,6,8)} &nbsp; 
						    </c:if>
						    <c:if test="${empty member.retireDe}">
						    &nbsp;&nbsp; &nbsp; -&nbsp; &nbsp; &nbsp; 
						    
						    </c:if>
						  </span>
						</span>

                    </span>

                    <span class="input_container adm_mem_container">
                        <span class="input_con">
                            <span class="input_con_name">아이디</span>
                            <span class="input_con_sub"><input type="text" id="userLoginId" placeholder="아이디" value="${member.userLoginId }"></span>
                        </span>
                        <span class="input_con">
                            <span class="input_con_name">입사일</span>
                            <span class="input_con_sub"><input type="text"  id="ecnyDe" placeholder="입사일" value="${member.ecnyDe }"></span>
                        </span>
                        <span class="input_con">
                            <span class="input_con_name">이름</span>
                            <span class="input_con_sub"><input type="text" id="userNm" placeholder="이름" value="${member.userNm }"></span>
                        </span>
                        <span class="input_con">
                            <span class="input_con_name">연락처</span>
                            <span class="input_con_sub"><input type="text" id="userMbTelNum" placeholder="연락처" value="${member.userMbTelNum }"></span>
                        </span>
                        <span class="input_con">
                            <span class="input_con_name">이메일</span>
                            <span class="input_con_sub"><input type="text" id="userEmail" placeholder="이메일" value="${member.userEmail }"></span>
                        </span>                         
                       <!-- 소속(부서) -->
						 <!-- 소속(부서) -->
								<span class="input_con">
								  <span class="input_con_name">소속</span>
								  <span class="input_con_sub">
								    <span class="input_con_select_wrap" id="deptSelectWrap">
								      <span class="input_con_select">
								        <span class="dept_current">
								          <c:out value="${empty member.deptNm ? '선택' : member.deptNm}"/>
								        </span>
								        <img src="${pageContext.request.contextPath}/resources/admin/img/icon/toggle_arrow.svg" alt="선택하기">
								      </span>
								
								      <span class="input_con_option_wrap">
								        <c:forEach var="d" items="${deptList}">
								          <span class="input_con_option" data-no="${d.DEPT_NO}">${d.DEPT_NM}</span>
								        </c:forEach>
								      </span>
								    </span>
								
								    <input type="hidden" id="deptNo" name="deptNo" value="${member.deptNo}">
								  </span>
								</span>

						</span>

                        <!-- <span class="input_con">
                            <span class="input_con_name">직급</span>
                            <span class="input_con_sub"><input type="text" placeholder="직급"></span>
                        </span> -->
                    </span>
                </span>
            </span>
        </span>
    </span>

</body>
<script>
  // === 컨텍스트패스 & CSRF ===
  const CTX         = '${pageContext.request.contextPath}';
  const CSRF_TOKEN  = document.querySelector('meta[name="_csrf"]').getAttribute('content');
  const CSRF_HEADER = document.querySelector('meta[name="_csrf_header"]').getAttribute('content');
  
  //yyyyMMdd 압축
  function ymdCompact(s){ return (s||'').replaceAll('-','').replaceAll('.','').trim(); }

  //빈값 제거
  function pruneEmpty(o){
	  const r = {};
	  Object.entries(o).forEach(([k,v])=>{
	    if(v !== '' && v !== null && v !== undefined) r[k]=v;
	  });
	  return r;
	}
  function getTodayYmd(){
	  const d = new Date();
	  const y = d.getFullYear();
	  const m = String(d.getMonth()+1).padStart(2,'0');
	  const dd = String(d.getDate()).padStart(2,'0');
	  return '' + y + m + dd;    // 예: 20250906
	}

  // === 부서 드롭다운 (전용 핸들러만 사용) ===
  $('#deptSelectWrap .input_con_select').on('click', function(){
    $(this).siblings('.input_con_option_wrap').slideToggle();
  });
  $('#deptSelectWrap').on('click', '.input_con_option', function(){
    const no = $(this).data('no');
    const nm = $(this).text().trim();
    $('#deptNo').val(no);
    $('#deptSelectWrap .dept_current').text(nm);
    $(this).closest('.input_con_option_wrap').slideUp();
  });

  

  // === 저장(수정) ===
	$('.add_btn').on('click', function(){
	  const raw = {
	    userNo:       ${member.userNo},
	    userLoginId:  $('#userLoginId').val()?.trim(),
	    userNm:       $('#userNm').val()?.trim(),
	    userMbTelNum: $('#userMbTelNum').val()?.trim(), // 빈문자면 제외됨
	    userEmail:    $('#userEmail').val()?.trim(),
	    ecnyDe:       ymdCompact($('#ecnyDe').val()),
	    deptNo:       $('#deptNo').val(),
	    userSttus:   '${member.userSttus}'
	  };
	  const payload = pruneEmpty(raw); // ★ 빈값 제거
	
	  if(!payload.deptNo){ alert('소속(부서)을 선택하세요.'); return; }
	
	  fetch(CTX + '/admin/admins/' + ${member.userNo}, {
	    method:'PUT',
	    headers: { 'Content-Type':'application/json', [CSRF_HEADER]: CSRF_TOKEN },
	    body: JSON.stringify(payload)
	  })
	  .then(r => r.ok ? r.json() : Promise.reject(r))
	  .then(() => alert('저장되었습니다.'))
	  .catch(err => alert('저장 중 오류가 발생했습니다.'));
	});

	//퇴사 처리
  $('.retire_btn').on('click', function(){
    const ymd = getTodayYmd();
    $('#retireDeLabel').text(
    	    ymd.slice(0,4) + '-' + ymd.slice(4,6) + '-' + ymd.slice(6,8)
    	  );

    fetch(CTX + '/admin/admins/' + ${member.userNo} + '/retire', {
      method:'PUT',
      headers:{ 'Content-Type':'application/json', [CSRF_HEADER]: CSRF_TOKEN },
      body: JSON.stringify({ retireDe: ymd })
    })
    .then(r => r.ok ? r.json() : Promise.reject(r))
    .then(() => alert('퇴사처리 완료!'))
    .catch(() => alert('퇴사처리 중 오류'));
  });
	
	
	
</script>


</html>