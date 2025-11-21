<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
  <%@ include file="/WEB-INF/views/pharmModule/head.jsp" %>
<body>
  <span class="wrap">
    <%@ include file="/WEB-INF/views/pharmModule/header.jsp" %>

    <span class="bottom_wrap">
      <span class="point_wrap">
        <span class="point_inner">
          <a href="/pharmacist/inquiryWrite" class="inquiry_write_btn">문의하기</a>

          <span class="point_top">
            <span class="sub_title">1:1 문의</span>
          </span>

          <span class="inquiry_section">
            <!-- 리스트 -->
            <span class="inquiry_list_wrap" id="inquiry-list"></span>

            <!-- 페이징 -->
            <span class="sub_pagination_wrap">
              <span class="sub_pagination_inner" id="pagination"></span>
            </span>
          </span>
        </span>
      </span>
    </span>
  </span>

  <script>
    // 비동기 목록 로드
    async function loadPage(page = 1) {
      try {
        const res = await fetch(`/pharmacist/inquiryListData?currentPage=\${page}`, {
          headers: { 'Accept': 'application/json' }
        });
        if (!res.ok) throw new Error('HTTP ' + res.status);
        const data = await res.json(); // PaginationInfoVO<PharmacistinquiryVO>

        renderList(data.dataList || []);
        renderPaging(data);
      } catch (e) {
        console.error(e);
        document.getElementById('inquiry-list').innerHTML = '<p>글이 존재하지 않습니다.</p>';
        document.getElementById('pagination').innerHTML = '';
      }
    }

    function esc(s){return String(s||'').replace(/[&<>"']/g, m=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[m]));}

    function renderList(list) {
      const wrap = document.getElementById('inquiry-list');
      if (!list.length) {
        wrap.innerHTML = '<p>데이터가 없습니다.</p>';
        return;
      }
      wrap.innerHTML = list.map(item => {
        const stateText = item.bbsYn === 'N' ? '답변대기' : '답변완료';
        const stateCls  = item.bbsYn === 'N' ? 'inquiry_list_ing' : 'inquiry_list_done';
        const dateText  = esc(item.bbsWritngDt);
        const title     = esc(item.bbsSj);
        const href      = `/pharmacist/inquiryView?bbsNo=\${item.bbsNo}`;
        return `
          <a href="\${href}" class="inquiry_list \${stateCls}">
            <span class="inquiry_list_top">
              <span class="inquiry_list_state">\${stateText}</span>
              <span class="inquiry_list_date">\${dateText}</span>
            </span>
            <span class="inquiry_list_title">\${title}</span>
          </a>
        `;
      }).join('');
    }

    function renderPaging(p) {
    	  const { startPage, endPage, totalPage, currentPage, blockSize } = p;
    	  const el = document.getElementById('pagination');
    	  const parts = [];

    	  // 이전 버튼: 한 페이지라도 앞이 있으면 노출
    	  if (currentPage > 1) {
    	    parts.push(`
    	      <span class="sub_page_prev" data-page="\${currentPage - 1}">
    	        <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/prev.svg" alt="이전">
    	      </span>
    	    `);
    	  }

    	  // 페이지 번호
    	  for (let i = startPage; i <= Math.min(endPage, totalPage); i++) {
    	    parts.push(
    	      i === currentPage
    	        ? `<span class="sub_page sub_page_on" data-page="\${i}">\${i}</span>`
    	        : `<span class="sub_page" data-page="\${i}">\${i}</span>`
    	    );
    	  }

    	  // 다음 버튼: 한 페이지라도 뒤가 있으면 노출
    	  if (currentPage < totalPage) {
    	    parts.push(`
    	      <span class="sub_page_next" data-page="\${currentPage + 1}">
    	        <img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/next.svg" alt="다음">
    	      </span>
    	    `);
    	  }

    	  el.innerHTML = parts.join('');
    	  el.querySelectorAll('[data-page]').forEach(node => {
    	    node.addEventListener('click', () => {
    	      const pg = parseInt(node.getAttribute('data-page'), 10);
    	      if (!isNaN(pg)) loadPage(pg);
    	    });
    	  });
    	}



    document.addEventListener('DOMContentLoaded', () => loadPage(1));
  </script>
</body>
</html>
