<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

	 <!-- head태그 -->
	<%@include file="/WEB-INF/views/pharmModule/head.jsp" %>

<body>

    <span class="wrap">
                 <!-- header -->
                <%@include file="/WEB-INF/views/pharmModule/header.jsp" %>

        <span class="bottom_wrap">
            <span class="point_wrap">
                <span class="point_inner">
                    <span class="point_top">
                        <span class="frequency_title">다빈도</span>
                        <span class="frequency_date_wrap">
                            <span class="frequency_year_wrap">
                                <span class="frequency_year_select">
                                    <span class="frequency_year_select_name">2025년</span>
                                    <span class="frequency_year_select_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/toggle_arrow.svg" alt="토글"></span>
                                </span>
                                <span class="frequency_year_option_wrap">
                                    <span class="frequency_year_option">2025년</span>
                                    <span class="frequency_year_option">2024년</span>
                                    <span class="frequency_year_option">2023년</span>
                                </span>
                            </span>
                            <span class="frequency_month_wrap">
                                <span class="frequency_month_select">
                                    <span class="frequency_month_select_name">8월</span>
                                    <span class="frequency_month_select_img"><img src="${pageContext.request.contextPath}/resources/pharmacist/img/icon/toggle_arrow.svg" alt="토글"></span>
                                </span>
                                <span class="frequency_month_option_wrap">
                                    <span class="frequency_month_option">1월</span>
                                    <span class="frequency_month_option">2월</span>
                                    <span class="frequency_month_option">3월</span>
                                    <span class="frequency_month_option">4월</span>
                                    <span class="frequency_month_option">5월</span>
                                    <span class="frequency_month_option">6월</span>
                                    <span class="frequency_month_option">7월</span>
                                    <span class="frequency_month_option">8월</span>
                                    <span class="frequency_month_option">9월</span>
                                    <span class="frequency_month_option">10월</span>
                                    <span class="frequency_month_option">11월</span>
                                    <span class="frequency_month_option">12월</span>
                                </span>
                            </span>
                        </span>
                    </span>
                    <span class="frequency_notice">본 통계는 Promise의 발주 수량을 집계해 <a style="font-style: inherit; font-size: 13px;">상위 15개</a>에 대한 의약품 다빈도 통계 데이터입니다.</span>
                    <span class="frequency_list_wrap">
                        <table cellspacing="0" cellpadding="0">
                            <colgroup>
                                <col style="width: 80px;">
                                <col style="width: auto;">
                                <col style="width: 100px;">
                                <col style="width: 100px;">
                            </colgroup>
                            <thead>
                                <tr>
                                    <td>순번</td>
                                    <td>약품명</td>
                                    <td>발주수량</td>
                                    <td>비율(%)</td>
                                </tr>
                            </thead>
                            <tbody>
                            
                            </tbody>
                        </table>
                    </span>
                </span>
            </span>
        </span>
    </span>

    
</body>

<script>
  // 공통 닫기 함수
  function closeYear(){
    $(".frequency_year_option_wrap").stop(true,true).slideUp(150);
    $(".frequency_year_select").removeClass("open");
  }
  function closeMonth(){
    $(".frequency_month_option_wrap").stop(true,true).slideUp(150);
    $(".frequency_month_select").removeClass("open");
  }

  // 연도 셀렉 열기/닫기 (다른 쪽은 닫기)
  $(".frequency_year_select").on("click", function(e){
    e.stopPropagation();
    var $list = $(".frequency_year_option_wrap");
    var willOpen = !$list.is(":visible");
    closeMonth(); // 다른 드롭다운 닫기
    if(willOpen){
      $list.stop(true,true).slideDown(150);
      $(".frequency_year_select").addClass("open");
    }else{
      closeYear();
    }
  });

  // 월 셀렉 열기/닫기 (다른 쪽은 닫기)
  $(".frequency_month_select").on("click", function(e){
    e.stopPropagation();
    var $list = $(".frequency_month_option_wrap");
    var willOpen = !$list.is(":visible");
    closeYear();
    if(willOpen){
      $list.stop(true,true).slideDown(150);
      $(".frequency_month_select").addClass("open");
    }else{
      closeMonth();
    }
  });

  // 옵션 클릭 시: 텍스트 반영 + 닫기 (+ 회전 해제)
  $(".frequency_year_option").on("click", function(e){
    e.stopPropagation();
    var selectedText = $(this).text();
    // ❗ 기존 .frequency_year_select에 .text() 하던 버그 수정 (화살표 사라지는 문제 방지)
    $(".frequency_year_select_name").text(selectedText);
    closeYear();
  });

  $(".frequency_month_option").on("click", function(e){
    e.stopPropagation();
    var selectedText = $(this).text();
    $(".frequency_month_select_name").text(selectedText);
    closeMonth();
  });

  // 바깥 클릭하면 전부 닫기
  $(document).on("click", function(){
    closeYear();
    closeMonth();
  });

  const years = "${year}";
  const months = "${month}";
  console.log(years + ", " + months);

  if(years != null && months != null && years > 0 && months > 0){
    let data = {
      year : years,
      month : months
    }

    let param = new URLSearchParams(data);

    fetch("/pharmacist/chartData?" + param.toString(),{
      method : "GET"  
    }).then((res) => {
      return res.json();
    }).then((result) => {
      console.log(result);
        if(result.pharmChartVOList != null && result.pharmChartVOList.length > 0){
          let tbody = document.querySelector(".frequency_list_wrap").querySelector("tbody");
          let html = ``;
          let cnt = 1;
          for(let i=0; i<result.pharmChartVOList.length; i++){
            if(cnt == 16){
              break;
            }
            html += `
            <tr>
              <td>`+ cnt +`</td>
                <td>`+ result.pharmChartVOList[i].prductNm +`</td>
                <td>`+ result.pharmChartVOList[i].qty.toLocaleString('ko-KR') +`</td>
                <td>`+ ((result.pharmChartVOList[i].qty/result.total)*100).toFixed(1) + '%' +`</td>
            </tr>`;
            cnt++;
          }
          console.log(html);
          tbody.innerHTML = html;
          let frequency_year_select_name = document.querySelector(".frequency_year_select_name");
          let frequency_month_select_name = document.querySelector(".frequency_month_select_name");
          frequency_year_select_name.textContent = years + "년";
          frequency_month_select_name.textContent = months + "월";
        }  
        else{
          let tbody = document.querySelector(".frequency_list_wrap").querySelector("tbody");
          let html = `<tr>
                        <td colspan="4">조회된 결과가 없습니다.</td>
                      </tr>`;
          tbody.innerHTML = html;
          let frequency_year_select_name = document.querySelector(".frequency_year_select_name");
          let frequency_month_select_name = document.querySelector(".frequency_month_select_name");
          frequency_year_select_name.textContent = years + "년";
          frequency_month_select_name.textContent = months + "월";
        }                  
    });
  }else{
    fetch("/pharmacist/chartData", {
      method : "GET",
      Accept : "application/json"
    }).then(res => {
      return res.json();
    }).then((result) => {
      if(result.pharmChartVOList.length > 0){
          let tbody = document.querySelector(".frequency_list_wrap").querySelector("tbody");
          let html = ``;
          let cnt = 1;
          for(let i=0; i<result.pharmChartVOList.length; i++){
              if(cnt == 16){
                  break;
              }
              html += `
              <tr>
                  <td>`+ cnt +`</td>
                  <td>`+ result.pharmChartVOList[i].prductNm +`</td>
                  <td>`+ result.pharmChartVOList[i].qty.toLocaleString('ko-KR') +`</td>
                  <td>`+ ((result.pharmChartVOList[i].qty/result.total)*100).toFixed(1) + '%' +`</td>
              </tr>`;
              cnt++;
          }
          tbody.innerHTML = html;
          let frequency_year_select_name = document.querySelector(".frequency_year_select_name");
          let frequency_month_select_name = document.querySelector(".frequency_month_select_name");
          frequency_year_select_name.textContent = result.year + "년";
          frequency_month_select_name.textContent = result.month + "월";
      }
    });
  }


  document.addEventListener("DOMContentLoaded", () => {
    document.querySelectorAll(".frequency_year_option").forEach((el) => {
      el.addEventListener("click", function(){
        console.log("클릭");
        let year = document.querySelector(".frequency_year_select_name").textContent.replace("년", "").trim();
        let month = document.querySelector(".frequency_month_select_name").textContent.replace("월", "").trim();
        console.log("year : " + year);
        
        let data = {
          year : year,
          month : month
        }

        let param = new URLSearchParams(data);

        fetch("/pharmacist/chartData?" + param.toString(),{
          method : "GET"  
        }).then((res) => {
          return res.json();
        }).then((result) => {
          console.log(result);
            if(result.pharmChartVOList != null && result.pharmChartVOList.length > 0){
              let tbody = document.querySelector(".frequency_list_wrap").querySelector("tbody");
              let html = ``;
              let cnt = 1;
              for(let i=0; i<result.pharmChartVOList.length; i++){
                if(cnt == 16){
                  break;
                }
                html += `
                <tr>
                  <td>`+ cnt +`</td>
                    <td>`+ result.pharmChartVOList[i].prductNm +`</td>
                    <td>`+ result.pharmChartVOList[i].qty.toLocaleString('ko-KR') +`</td>
                    <td>`+ ((result.pharmChartVOList[i].qty/result.total)*100).toFixed(1) + '%' +`</td>
                </tr>`;
                cnt++;
              }
              console.log(html);
              tbody.innerHTML = html;
            }  
            else{
              let tbody = document.querySelector(".frequency_list_wrap").querySelector("tbody");
              let html = `<tr>
                            <td colspan="4">조회된 결과가 없습니다.</td>
                          </tr>`;
              tbody.innerHTML = html;
            }                  
        }); 
      });
    });

    document.querySelectorAll(".frequency_month_option").forEach((el) => {
      el.addEventListener("click", function(){
        console.log("클릭");
        let year = document.querySelector(".frequency_year_select_name").textContent.replace("년", "").trim();
        let month = document.querySelector(".frequency_month_select_name").textContent.replace("월", "").trim();
        console.log("month : " + month);
        
        let data = {
          year : year,
          month : month
        }

        let param = new URLSearchParams(data);

        fetch("/pharmacist/chartData?" + param.toString(),{
          method : "GET"  
        }).then((res) => {
          return res.json();
        }).then((result) => {
          console.log(result);
            if(result.pharmChartVOList != null && result.pharmChartVOList.length > 0){
              let tbody = document.querySelector(".frequency_list_wrap").querySelector("tbody");
              let html = ``;
              let cnt = 1;
              for(let i=0; i<result.pharmChartVOList.length; i++){
                if(cnt == 16){
                  break;
                }
                html += `
                <tr>
                  <td>`+ cnt +`</td>
                    <td>`+ result.pharmChartVOList[i].prductNm +`</td>
                    <td>`+ result.pharmChartVOList[i].qty.toLocaleString('ko-KR') +`</td>
                    <td>`+ ((result.pharmChartVOList[i].qty/result.total)*100).toFixed(1) + '%' +`</td>
                </tr>`;
                cnt++;
              }
              console.log(html);
              tbody.innerHTML = html;
            }  
            else{
              let tbody = document.querySelector(".frequency_list_wrap").querySelector("tbody");
              let html = `<tr>
                            <td colspan="4">조회된 결과가 없습니다.</td>
                          </tr>`;
              tbody.innerHTML = html;
            }                  
        }); 
      });
    });
  });
</script>



</html>