// 문서 로딩 완료 시 이벤트
document.addEventListener("DOMContentLoaded", async function () {
    $("#startDe").val(getDateStringDaysAgo(7));
    $("#endDe").val(getCurrentDateString());
    handleDeliveryListEvent();
});
// 탭 클릭 활성화 UI적용
$(".main_tab").click(function () {
    $(".main_tab").removeClass("main_tab_on");
    $(this).addClass("main_tab_on");
});

// 검색 옵션 목록 열기/닫기
$(".search_select").on("click", function () {
    $(".search_option_wrap").slideToggle();
});

// 검색 옵션 클릭 시 텍스트 반영 + 목록 닫기
$(".search_option").click(function () {
    var selectedText = $(this).text(); // 클릭한 옵션의 텍스트
    $(".search_select").text(selectedText); // 선택된 텍스트로 변경
    $(".search_option_wrap").slideUp(); // 옵션 목록 닫기
});

// 검색 버튼 클릭 시 검색 수행
$(".search_btn").on("click", async function () {
    handleDeliveryListEvent();
});
// 검색어 입력 후 엔터키 눌렀을 때 검색 수행
$("#sword").on("keypress", async function (event) {
    if (event.key === "Enter") {
        handleDeliveryListEvent();
    }
});
// 전체 체크박스 클릭 시 하위 체크박스 모두 체크/해제
$(document).on("change", ".td_check_all input[type='checkbox']", function () {
    var isChecked = $(this).is(":checked");
    $(".td_check input[type='checkbox']").prop("checked", isChecked);
});

// 개별 체크박스 상태 변경 시 전체 체크박스 상태 반영
$(document).on("change", ".td_check input[type='checkbox']", function () {
    var total = $(".td_check input[type='checkbox']").length;
    var checked = $(".td_check input[type='checkbox']:checked").length;
    $(".td_check_all input[type='checkbox']").prop("checked", total === checked);
});
// 돋보기 아이콘 클릭 시 상세 페이지 이동
document.querySelector("#deliveryArea").addEventListener("click", function (event) {
    const targetTd = event.target.closest('td.td_view');
    if (targetTd && this.contains(targetTd)) {
        const button = targetTd.querySelector(".detailBtn");
        if (button) {
            const dlivyNo = button.getAttribute("data-dlivy-no");
            location.href = "/admin/deliveryDetail/" + dlivyNo;
        }
    }
})

// 페이지네이션 이벤트 위임
document.querySelector("#pagingArea").addEventListener("click", async function (event) {
    const target = event.target;
    if (target.classList.contains("section_page")) {
        const page = target.dataset.page;
        handleDeliveryListEvent({ page });
    }
})
// 상태 탭 클릭 이벤트
document.querySelectorAll(".main_tab_wrap > .main_tab").forEach(tab => {
    tab.addEventListener("click", async function (event) {
        // 기존 main_tab_on 클래스 제거
        document.querySelectorAll('.main_tab.main_tab_on').forEach(el => {
            el.classList.remove('main_tab_on');
        });

        this.classList.add('main_tab_on');

        const tabName = this.querySelector('.tab_name').textContent;
        handleDeliveryListEvent({ tabName });
    })

})
// ================================================================
// 목록 및 페이징 렌더링 함수
async function handleDeliveryListEvent({ tabName, stype, sword, page, startDe, endDe } = {}) {
    const result = await getDlivyList({ tabName, stype, sword, page, startDe, endDe });
    if (result.status == "failed") {
        renderTabCountAndPagingHtml({ pagingHtml: "" });
        renderDlivyList("조회 가능한 출고 목록이 존재하지 않습니다.");
        return;
    }
    // console.log("pagingHtml : ", result.pagingHtml);
    renderTabCountAndPagingHtml({ pagingHtml: result.pagingHtml, stype, sword, startDe, endDe });
    renderDlivyList(result);
    // console.log("pagingVO : ", result.pagingVO);
}