<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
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
                <span class="section_title">창고관리</span>
                <span class="section_btn_wrap">
                  <button type="button" class="add_btn">창고 추가</button>
                </span>
              </span>
              <!-- filter -->
              <span class="section_filter_wrap">
                <span class="section_filter_top">
                  <span class="main_tab_wrap">
                    <span class="main_tab main_tab_on main_tab_all">
                      <span class="tab_name">전체</span>
<!--                       <span class="tab_num"><span>2</span></span> -->
                    </span>
                    <span class="main_tab main_tab1">
                      <span class="tab_name">서울</span>
<!--                       <span class="tab_num"><span>1</span></span> -->
                    </span>
                    <span class="main_tab main_tab3">
                      <span class="tab_name">부산</span>
<!--                       <span class="tab_num"><span>1</span></span> -->
                    </span>
                    <span class="main_tab main_tab2">
                      <span class="tab_name">대전</span>
<!--                       <span class="tab_num"><span>1</span></span> -->
                    </span>
                  </span>
                  <span class="section_search_wrap">
                    <span class="search_select_wrap">
                      <span class="search_select" id="stype">전체</span>
                      <span class="search_option_wrap">
                        <span class="search_option">전체</span>
                        <span class="search_option">창고명</span>
                        <span class="search_option">관리자명</span>
                      </span>
                    </span>
                    <span class="search_input">
                      <input type="text" placeholder="검색어를 입력해주세요" id="sword">
                    </span>
                    <button type="button" class="search_btn"><img
                        src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색"></button>
                  </span>
                </span>
              </span>
              <span class="section_table_wrap">
                <!-- content -->
                <table class="section_table" cellspacing="0" cellpadding="0">
                  <thead>
                    <tr>
                      <td class="td_check td_check_all"><input type="checkbox" /></td>
                      <!--                             <td class="td_num">No.</td> -->
                      <td class="td_id">창고번호</td>
                      <td class="td_name">창고명</td>
                      <td class="td_orderer">면적</td>
                      <td class="td_orderer">관리자</td>
                      <td class="td_state">사용여부</td>
                      <td class="td_view">상세보기</td>
                    </tr>
                  </thead>
                  <tbody id="listArea">
                    <!--                     비동기로 채워지는 부분 -->
                    <tr>
                      <td class="td_check"><input type="checkbox" /></td>
                      <!--                             <td class="td_num">2</td> -->
                      <td class="td_id">DJ002</td>
                      <td class="td_name">대전 창고1</td>
                      <td class="td_orderer">400평</td>
                      <td class="td_orderer">박영하</td>
                      <td class="td_state"><span class="order_state4">사용</span></td>
                      <td class="td_view">
                        <button type="button" onclick="storageDetail()">
                          <img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg"
                            alt="상세보기" />
                        </button>
                      </td>
                    </tr>
                    <tr>
                      <td class="td_check"><input type="checkbox" /></td>
                      <!--                             <td class="td_num">1</td> -->
                      <td class="td_id">DJ001</td>
                      <td class="td_name">서울 창고1</td>
                      <td class="td_orderer">400평</td>
                      <td class="td_orderer">박영하</td>
                      <td class="td_state"><span class="order_state2">폐쇄</span></td>
                      <td class="td_view">
                        <button type="button" onclick="storageDetail()">
                          <img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg"
                            alt="상세보기" />
                        </button>
                      </td>
                    </tr>
                  </tbody>
                </table>
                <!-- pagingnation -->
                <span class="section_page_wrap">
                  <span class="section_page_inner" id="pagingArea">
                    <!-- 비동기로 채워지는 부분  -->
                  </span>
                </span>
              </span>
            </span>
        </span>
        <form class="stock_popup" style="display: none;">
          <span>
            <span class="zone_popup_title">창고추가</span>
            <span class="zone_popup_container">
              <span class="zone_popup_con">
                <span class="zone_popup_name">창고명</span>
                <span class="zone_popup_input zone_popup_search_input">
                  <input type="text" placeholder="창고명을 입력해주세요" id="wrhousNm" required />
                </span>
              </span>
              <span class="zone_popup_con">
                <span class="zone_popup_name">기본주소</span>
                <span class="zone_popup_input zone_popup_search_input">
                  <input type="text" placeholder="기본주소를 입력해주세요" id="wrhousBassAdres" />
                </span>
              </span>
              <span class="zone_popup_con">
                <span class="zone_popup_name">상세주소</span>
                <span class="zone_popup_input zone_popup_search_input">
                  <input type="text" placeholder="상세주소를 입력해주세요" id="wrhousDetailAdres" />
                </span>
              </span>
              <span class="zone_popup_con">
                <span class="zone_popup_name">우편번호</span>
                <span class="zone_popup_input zone_popup_search_input">
                  <input type="text" placeholder="우편번호를 입력해주세요" id="wrhousZip" />
                </span>
              </span>
              <span class="zone_popup_con">
                <span class="zone_popup_name">사용여부</span>
                <span class="zone_popup_input zone_popup_search_input">
                  <select id="wrhousSttus">
                    <option value="사용" selected>사용</option>
                    <option value="폐쇄">폐쇄</option>
                  </select>
                </span>
              </span>
              <span class="zone_popup_con">
                <span class="zone_popup_name">비고</span>
                <span class="zone_popup_input zone_popup_search_input">
                  <input type="text" placeholder="비고를 입력해주세요" id="wrhousRm" />
                </span>
              </span>
              <span class="zone_popup_con">
                <span class="zone_popup_name">면적</span>
                <span class="zone_popup_input zone_popup_search_input">
                  <input type="text" placeholder="면적을 입력해주세요 (예시 : 400평)" id="wrhousAr" />
                </span>
              </span>
              <!-- 추후 비동기 요청으로 불러온 관리자 이름을 선택하도록 리팩토링 -->
              <span class="zone_popup_con">
                <span class="zone_popup_name">관리자 ID</span>
                <span class="zone_popup_input zone_popup_search_input">
                  <input type="hidden" id="userNo" value="1" required />
                  <input type="text" placeholder="관리자 id를 입력해주세요" value="a001" id="userNm" disabled />
                </span>
              </span>
            </span>
            <span class="zone_popup_btn_wrap">
              <span class="zone_popup_btn_inner">
                <span class="zone_popup_btn popup_close_btn">닫기</span>
                <span class="zone_popup_btn" onclick="addStorage()">추가</span>
              </span>
            </span>
          </span>
        </form>
      </body>
      <c:if test="${not empty errMsg}">
        <script>
          $(function () {
            alert(`${errMsg}`); // 서버에서 전달된 에러 메시지
          });
        </script>
      </c:if>
      <!-- script -->
      <script>
        $(function () {
          /* $변수 선언-------------------------------------------------------------------------*/

          /* DOMContentLoaded시 실행------------------------------------------------------------*/
          storageList(); // 첫 로딩시 전체 창고 목록 렌더링 비동기 요청
          // storageCount(); // 지역별 창고 개수 렌더링 비동기 요청


          /* 클라이언트 실행----------------------------------------------------------------------*/

          /** 지역별 탭 선택시
           * 	활성 탭 변경,
           *	지역별 필터링된 목록 비동기 요청
           *  @param {String} tabName - 탭 이름 (전체, 서울, 대전, ...)
           *  @return {void}
           */
          $(".main_tab").click(function () {
            // 활성 탭 변경
            $(".main_tab").removeClass("main_tab_on");
            $(this).addClass("main_tab_on");

            // 탭 이름 가져오기
            let tabName = $(this).find(".tab_name").text();

            // 검색 조건 가져오기
            let stype = $("#stype").text(); // 검색 타입
            let sword = $("#sword").val(); // 검색어
            // 지역별 필터링된 목록 비동기 요청
            storageList({ tabName, stype, sword });
          });

          // 검색 옵션 목록 열기/닫기
          $(".search_select").click(function () {
            $(".search_option_wrap").slideToggle();
          });

          // 검색 옵션 목록 클릭 시 텍스트 반영 + 목록 닫기
          $(".search_option").click(function () {
            var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
            $(".search_select").text(selectedText); // 선택된 텍스트로 변경
            $(".search_option_wrap").slideUp(); // 옵션 목록 닫기
          });
          /** 검색 버튼 클릭 시
           * 	검색 조건 가져오기,
           *	검색된 목록 비동기 요청
           *  @param {String} tabName - 활성 탭 이름
           *  @param {String} stype - 검색 타입 (전체, 창고명, 관리자명)
           *  @param {String} sword - 검색어
           *  @return {void}
           */
          $(".search_btn").click(function () {
            let tabName = $(".main_tab_on .tab_name").text(); // 활성 탭 이름
            let stype = $("#stype").text(); // 검색 타입
            let sword = $("#sword").val(); // 검색어
            // 검색된 목록 비동기 요청
            storageList({ tabName, stype, sword });
          });

          // 엔터키 눌렀을 때도 검색 버튼 클릭 이벤트 발생
          $("#sword").on("keypress", function (e) {
            if (e.key === "Enter") {
              $(".search_btn").click();
            }
          });
          // 검색 조건 초기화


          /** 페이징 버튼 클릭 시 해당 페이지 목록 비동기 요청
           * @param {Number} page - 클릭한 페이지 번호
           * @param {String} tabName - 활성 탭 이름
           * @description 현재 활성 탭 이름 가져오기
           * @example page=2 -> storageList(활성탭이름, 2)
           * @return {void}
           */
          $(document).on("click", ".section_page", function () {
            let page = $(this).data("page");
            let tabName = $(".main_tab_on .tab_name").text();
            storageList({ tabName, page });
          })

          /** 전체 체크박스 클릭 시 하위 체크박스 모두 체크/해제 */
          $(document).on(
            "change",
            ".td_check_all input[type='checkbox']",
            function () {
              var isChecked = $(this).is(":checked");
              $(".td_check input[type='checkbox']").prop("checked", isChecked);
            }
          );

          /** 개별 체크박스 상태 변경 시 전체 체크박스 상태 반영 */
          $(document).on("change", ".td_check input[type='checkbox']", function () {
            var total = $(".td_check input[type='checkbox']").length;
            var checked = $(".td_check input[type='checkbox']:checked").length;
            $(".td_check_all input[type='checkbox']").prop(
              "checked",
              total === checked
            );
          });

          /** 창고 추가 버튼 창고 추가 팝업 드러내기 */
          $(".add_btn").click(function () {
            $(".stock_popup").show();
          });

          /** 팝업 닫기 버튼 창고 추가 팝업 숨기기 */
          $(".popup_close_btn").on("click", function () {
            $(".stock_popup").hide();
            // 팝업 초기화
            $("#wrhousNm").val("");
            $("#wrhousBassAdres").val("");
            $("#wrhousDetailAdres").val("");
            $("#wrhousZip").val("");
            $("#wrhousSttus").val("사용");
            $("#wrhousRm").val("");
            $("#wrhousAr").val("");
            $("#userNo").val("1");
            $("#userNm").val("a001");
          });
        });

        /* 함수---------------------------------------------------------------------------------*/

        /**
         * @description 지역탭별 창고 목록 비동기 조회 후 listArea영역 목록 출력
         * @param {String} tabName - 탭 이름 (전체, 서울, 대전, ...)
         */
        function storageList({ tabName = "전체", page = 1, stype = "전체", sword = "" } = {}) {
          //   console.log("탭 이름 : ", tabName); // 디버깅
          // const jsonData = {
          //   tabName: tabName,
          //   page: page,
          //   stype: stype,
          //   sword: sword
          // };
          $.ajax({
            url: `/admin/storage/api/storages?tabName=\${tabName}&page=\${page}&stype=\${stype}&sword=\${sword}`, // 요청 URL
            method: "GET", // 요청 메서드
            // contentType: "application/json; charset=utf-8", // 요청 데이터 타입
            // data: JSON.stringify(jsonData), // 요청 데이터
            dataType: "json", // 응답 데이터 타입
            // // CSRF 토큰 헤더 설정
            // headers: {
            //   "${_csrf.headerName}": "${_csrf.token}",
            // },
            success: function (result) {
              console.log(result);
              // result -> pagingVO
              // pagingVO.dataList -> 창고 목록을 담은 VO의 리스트
              // pagingVO.pagingHTML -> 페이징 HTML 텍스트

              // 페이지 초기화
              const $listArea = $("#listArea");
              const $pagingArea = $("#pagingArea");
              $listArea.empty();
              $pagingArea.empty();
              // 창고 목록 렌더링
              // 창고가 있을 경우 목록 출력
              // 창고가 없을 경우 '조회된 창고가 없습니다' 문구 출력
              // const dataList = result.dataList;
              if (result != null && result != undefined) {
                result.dataList.forEach((item) => {
                  const row =
                    `<tr>
                    <td class="td_check"><input type="checkbox" /></td>
                    <td class="td_id">\${item.wrhousNo}</td>
                    <td class="td_name">\${item.wrhousNm}</td>
                    <td class="td_orderer">\${item.wrhousAr}</td>
                    <td class="td_orderer">\${item.userNm}</td>
                    <td class="td_state">
                      <span class="\${item.wrhousSttus === "사용" ? "order_state4" : "order_state2"}">
                        \${item.wrhousSttus === "사용" ? "사용" : "폐쇄"}
                      </span>
                    </td>
                    <td class="td_view">
                      <button type="button" onclick="storageDetail(\${item.wrhousNo})">
                        <img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="상세보기" />
                      </button>
                    </td>
                  </tr>`;
                  $listArea.append(row);
                });
                $pagingArea.html(result.pagingHTML);
                // console.log(result); // 디버깅
              } else {
                const noDataRow =
                  `<tr><td colspan="7" style="text-align: center; padding: 20px 0;">조회된 창고가 없습니다.</td></tr>`;
                $listArea.append(noDataRow); // '조회된 창고가 없습니다' 문구 출력
                // result -> 창고 목록을 담은 VO의 리스트 html 텍스트로 받아서 $listArea에 append()하기?
              }
            },
            error: function (error, status, thrown) {
              console.log(error);
              console.log(status);
              console.log(thrown);
              location.href = "/admin/storageList";
            }
          });
        }

        /**
         * @description 창고 추가 비동기 요청
         */
        function addStorage() {
          // 입력값 가져오기
          const wrhousNm = $("#wrhousNm").val();
          const wrhousBassAdres = $("#wrhousBassAdres").val();
          const wrhousDetailAdres = $("#wrhousDetailAdres").val();
          const wrhousZip = $("#wrhousZip").val();
          const wrhousSttus = $("#wrhousSttus").val();
          const wrhousRm = $("#wrhousRm").val();
          const wrhousAr = $("#wrhousAr").val();
          const userNo = $("#userNo").val();

          // 입력값 유효성 검사
          if (!wrhousNm) {
            alert("창고명을 입력해주세요.");
            $("#wrhousNm").focus();
            return;
          }
          if (!wrhousBassAdres) {
            alert("기본주소를 입력해주세요.");
            $("#wrhousBassAdres").focus();
            return;
          }
          if (!wrhousDetailAdres) {
            alert("상세주소를 입력해주세요.");
            $("#wrhousDetailAdres").focus();
            return;
          }
          if (!wrhousZip) {
            alert("우편번호를 입력해주세요.");
            $("#wrhousZip").focus();
            return;
          }
          if (!wrhousAr) {
            alert("면적을 입력해주세요.");
            $("#wrhousAr").focus();
            return;
          }
          if (!userNo) {
            alert("관리자 ID를 입력해주세요.");
            $("#userNo").focus();
            return;
          }

          // 요청 데이터 객체 생성
          const data = {
            wrhousNm: wrhousNm,
            wrhousBassAdres: wrhousBassAdres,
            wrhousDetailAdres: wrhousDetailAdres,
            wrhousZip: wrhousZip,
            wrhousSttus: wrhousSttus,
            wrhousRm: wrhousRm,
            wrhousAr: wrhousAr,
            userNo: userNo,
          };

          $.ajax({
            url: "/admin/storage/api/storage", // 요청 URL
            method: "POST", // 요청 메서드
            dataType: "json", // 응답 데이터 타입
            contentType: "application/json; charset=UTF-8", // 요청 데이터 타입
            data: JSON.stringify(data), // 요청 데이터
            // CSRF 토큰 헤더 설정
            headers: {
              "${_csrf.headerName}": "${_csrf.token}",
            },
            success: function (result) {
              if (result === "OK") {
                storageList(); // 창고 목록 갱신
                alert("창고가 성공적으로 추가되었습니다.");
                $(".stock_popup").hide(); // 팝업 닫기

                // 입력 필드 초기화
                $("#wrhousNm").val("");
                $("#wrhousBassAdres").val("");
                $("#wrhousDetailAdres").val("");
                $("#wrhousZip").val("");
                $("#wrhousSttus").val("사용");
                $("#wrhousRm").val("");
                $("#wrhousAr").val("");
                $("#userNo").val("1");
                $("#userNm").val("a001");

              } else {
                alert("창고 추가에 실패했습니다. 다시 시도해주세요.");
              }
            },
            error: function (error, status, thrown) {
              console.log(error);
              console.log(status);
              console.log(thrown);
              alert("오류가 발생했습니다. 다시 시도해주세요.");
            },
          });
        }

        /* 창고 상세 페이지 이동 */
        function storageDetail(wrhousNo) {
          // location.href = "/admin/storageDetail";
          location.href = "/admin/storageDetail/" + wrhousNo;
        }
     // 탭별 카운트 불러오는 함수
        async function getTabCount({ stype, sword }) {
            let result = {};
            if (!stype) {
                stype = document.querySelector("#stype").textContent; // 검색 타입
            }
            if (!sword) {
                sword = document.querySelector("#sword").value; // 검색어
            }
            let queryParams = `?stype=${stype}&sword=${sword}`;
            try {
                const response = await fetch("/admin/storage/api/tabcounts" + queryParams, {
                    method: "GET",
                });
                if (!response.ok) {
                    throw new Error("네트워크에 문제가 있습니다.");
                }
                result = await response.json();
                /* result : Map{
                    status: "success",
                    countMap: {
                        totalCount: 100,
                        approveCount: 50,
                        rejectCount: 30,
                        cancleCount: 20
                    }
                }
                */
                if (result.status == "success") {
                    return result.countMap;
                } else {
                    console.log("목록 조회 여부 :", result.status);
                    throw new Error("발주 탭 카운트 조회에 실패했습니다.");
                }
            } catch (error) {
                console.error(error);
                console.log(error.message);
            }
        }
      </script>

    </html>