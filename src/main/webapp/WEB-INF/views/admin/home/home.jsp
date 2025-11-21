<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
  
<!DOCTYPE html>
<html>
<script type="text/javascript">
var userNo = ${userNo};
</script>
	 <!-- head태그 -->
	<%@include file="/WEB-INF/views/adminModule/head.jsp" %>

<body>


    <span class="wrap">
		<!-- menu(header) -->
        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>


        <!-- section -->
        <span class="section_wrap home_wrap">
            <span class="home_top_wrap">
                <span class="home_chart_half">
                    <span class="home_chart_con_top">
                        <span class="home_chart_con_name">지역별 거래처</span>
                    </span>
                    <div class="chart_box"><canvas id="chart1"></canvas></div>
                </span>
                <span class="home_chart_half">
                    <span class="home_chart_con_top">
                        <span class="home_chart_con_name">년월 매출</span>
                        <div class="sales_filter">
                            <select id="yearSelect"></select>
                            <!-- <select id="monthSelect">
                                <option value="0">전체</option>
                                <option value="1">1월</option>
                                <option value="2">2월</option>
                                <option value="3">3월</option>
                                <option value="4">4월</option>
                                <option value="5">5월</option>
                                <option value="6">6월</option>
                                <option value="7">7월</option>
                                <option value="8">8월</option>
                                <option value="9">9월</option>
                                <option value="10">10월</option>
                                <option value="11">11월</option>
                                <option value="12">12월</option>
                            </select> -->
                        </div>
                    </span>
                    <div class="sales_wrap">
                        <div class="chart_box"><canvas id="salesChart"></canvas></div>
                    </div>
                </span>
            </span>
            <span class="home_bottom_wrap">
            <!-- 
                <span class="home_bottom_calendar_wrap">
                    <button id="openAddBtn" class="sch_btn">일정 등록</button>
                    <div id="calendar"></div>
                </span>
 				-->
 			<%@include file="/WEB-INF/views/admin/home/schedule.jsp" %>
 			
                <span class="home_bottom_chart_wrap">
                    <span class="home_bottom_chart_inner">
                        <span class="home_bottom_chart_con home_bottom_chart_con1">
                            <span class="home_chart_con_name">보유 품목</span>
                            <div class="chart_box" style="height:100%; position:relative;">
                                <canvas id="categoryChart"></canvas>
                            </div>
                        </span>

                        <style>
                            .home_state_wrap{width: 100%; display: inline-block; float: left; height: 100%;}
                            .home_state{width: calc(33.333% - 6.666px); display: inline-block; float: left; height: 100%; border: 1px solid #ddd; border-radius: 7px; background-color: #fff; margin-right: 10px; padding: 15px 17px;}
                            .home_state:last-child{margin-right: 0;}
                            .home_state_name, .home_order_name{width: 100%; display: inline-block; float: left; font-size: 13px; font-weight: 600; height: 13px; line-height: 13px; margin-bottom: 15px;}
                            .home_state_num, .home_order_num{display: inline-block; color: #e2424a; font-weight: 800; margin-left: 5px;}
                            .home_state_btn, .home_order_btn{width: 13px; height: 13px; display: inline-block; float: right; line-height: 13px; font-weight: 800; font-size: 18px; cursor: pointer; color: #999; text-align: right;}
                            .home_state_sub_wrap, .home_order_sub_wrap{width: 100%; display: inline-block; float: left; height: calc(100% - 28px);}
                            .home_state_sub, .home_order_sub{width: 100%; display: inline-block; float: left; padding: 13px 0; border-top: 1px solid #eee;}
                            .home_state_sub_name{display: inline-block; float: left; height: 13px; line-height: 13px; font-size: 13px; font-weight: 600; color: #333;}
                            .home_state_sub_date{display: inline-block; float: right; height: 13px; line-height: 13px; font-size: 12px; color: #666;}
                            .home_order_wrap{width: 100%; height: 100%; display: inline-block; float: left;}
                            .home_order{width: calc(50% - 5px); display: inline-block; float: left; height: 100%; border: 1px solid #ddd; border-radius: 7px; background-color: #fff; margin-right: 10px; padding: 15px 17px;}
                            .home_order:last-child{margin-right: 0;}
                            .home_order_sub{display: flex;}
                            .home_order_sub_name{display: inline-block; float: left; flex: 1; font-size: 13px; font-weight: 600; height: 13px; color: #333;}
                            .home_order_sub_title{display: inline-block; float: left; flex: 6.5; font-size: 13px; line-height: 13px; color: #333; text-align: center;}
                            .home_order_sub_date{display: inline-block; float: left; flex: 2.5; font-size: 13px;  height: 13px; color: #666; text-align: right;}
                        </style>

                        <span class="home_bottom_chart_con home_bottom_chart_con2">
                            <span class="home_state_wrap">
                                <span class="home_state" >
                                    <span class="home_state_name">일반 문의<span class="home_state_num" id="boardNomalCnt"></span><span class="home_state_btn" id="boardNomalBtn">+</span></span>
                                    <span class="home_state_sub_wrap" id="boardNormal">
                                        
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">이재석</span>
                                            <span class="home_state_sub_date">2025.08.13</span>
                                        </span>
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">박영하</span>
                                            <span class="home_state_sub_date">2025.08.12</span>
                                        </span>
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">김소희</span>
                                            <span class="home_state_sub_date">2025.08.11</span>
                                        </span>
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">김예빈</span>
                                            <span class="home_state_sub_date">2025.08.10</span>
                                        </span>
                                    </span>
                                </span>
                                <span class="home_state">
                                    <span class="home_state_name">약사 문의<span class="home_state_num" id="boardMajorCnt"></span><span class="home_state_btn" id="boardMajorBtn">+</span></span>
                                    <span class="home_state_sub_wrap" id="boardMajor">
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">안주영</span>
                                            <span class="home_state_sub_date">2025.08.13</span>
                                        </span>
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">추승완</span>
                                            <span class="home_state_sub_date">2025.08.10</span>
                                        </span>
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">이재석</span>
                                            <span class="home_state_sub_date">2025.08.07</span>
                                        </span>
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">김지후</span>
                                            <span class="home_state_sub_date">2025.08.06</span>
                                        </span>
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">오형진</span>
                                            <span class="home_state_sub_date">2025.07.25</span>
                                        </span>
                                    </span>
                                </span>
                                <span class="home_state">
                                    <span class="home_state_name">신고<span class="home_state_num" id="sttelCnt"></span><span class="home_state_btn" id="singoBtn">+</span></span>
                                    <span class="home_state_sub_wrap" id="boardSingo">
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">추승완</span>
                                            <span class="home_state_sub_date">2025.08.13</span>
                                        </span>
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">추승완</span>
                                            <span class="home_state_sub_date">2025.08.13</span>
                                        </span>
                                        <span class="home_state_sub">
                                            <span class="home_state_sub_name">추승완</span>
                                            <span class="home_state_sub_date">2025.08.12</span>
                                        </span>
                                    </span>
                                </span>
                            </span>
                        </span>
                    </span>
                    <span class="home_bottom_chart_inner">
                        <span class="home_order_wrap">
                            <span class="home_order">
                                <span class="home_order_name">신규 주문 <span class="home_order_num" id="userOrderCnt"></span><span class="home_order_btn" id="userOrderBtn">+</span></span>
                                <span class="home_order_sub_wrap" id="userOrder">
                                    
                                    <span class="home_order_sub">
                                        <span class="home_order_sub_name">추승완</span>
                                        <span class="home_order_sub_title">텐텐맛 멀티비타민 츄정 5개입 외 2개</span>
                                        <span class="home_order_sub_date">2025.08.13</span>
                                    </span>
                                    <span class="home_order_sub">
                                        <span class="home_order_sub_name">추승완</span>
                                        <span class="home_order_sub_title">텐텐맛 멀티비타민 츄정 5개입 외 2개</span>
                                        <span class="home_order_sub_date">2025.08.13</span>
                                    </span>
                                    <span class="home_order_sub">
                                        <span class="home_order_sub_name">추승완</span>
                                        <span class="home_order_sub_title">텐텐맛 멀티비타민 츄정 5개입 외 2개</span>
                                        <span class="home_order_sub_date">2025.08.13</span>
                                    </span>
                                    <span class="home_order_sub">
                                        <span class="home_order_sub_name">추승완</span>
                                        <span class="home_order_sub_title">텐텐맛 멀티비타민 츄정 5개입 외 2개</span>
                                        <span class="home_order_sub_date">2025.08.13</span>
                                    </span>
                                </span>
                            </span>
                            <span class="home_order">
                                <span class="home_order_name">신규 발주 <span class="home_order_num" id="bcncOrderCnt"></span><span class="home_order_btn" id="bcncOrderBtn">+</span></span>
                                <span class="home_order_sub_wrap" id="bcncOrder">
                                    
                                    <span class="home_order_sub">
                                        <span class="home_order_sub_name">박영하</span>
                                        <span class="home_order_sub_title">대덕인재약국</span>
                                        <span class="home_order_sub_date">2025.08.12</span>
                                    </span>
                                    <span class="home_order_sub">
                                        <span class="home_order_sub_name">박영하</span>
                                        <span class="home_order_sub_title">대덕인재약국</span>
                                        <span class="home_order_sub_date">2025.08.03</span>
                                    </span>
                                </span>
                            </span>
                        </span>
                    </span>
                </span>
            </span>
        </span>

    </span>


    <!-- 일정 등록 모달 -->
    <div id="modalOverlay" class="overlay hidden" aria-hidden="true">
        <div class="modal" role="dialog" aria-modal="true" aria-labelledby="modalTitle">
            <div class="modal-header" id="modalTitle">일정 등록</div>

            <form id="eventForm">
            <div class="modal-body">
                <!-- 제목 -->
                <div class="field">
                <label class="label" for="titleInput">제목</label>
                <input id="titleInput" class="input" type="text" placeholder="예: 팀 미팅" required />
                </div>

                <!-- 내용 -->
                <div class="field">
                    <label class="label" for="contentInput">내용</label>
                    <textarea id="contentInput" class="input" rows="4" placeholder="메모/세부내용(선택)"></textarea>
                </div>

                <!-- 기간 -->
                <div class="field" style="display:flex; gap:8px; align-items:center;">
                <div style="flex:1;">
                    <label class="label" for="startInput">시작일</label>
                    <input id="startInput" class="date-input" type="date" required />
                </div>
                <div style="flex:1;">
                    <label class="label" for="endInput">종료일</label>
                    <input id="endInput" class="date-input" type="date" required />
                </div>
                </div>

                <!-- 색상(팔레트 스와치) -->
                <div class="field">
                <label class="label">배경색</label>
                <div id="colorPalette" style="display:flex; gap:8px;">
                    <!-- 스와치 버튼들 (data-color 로 색 저장) -->
                    <button type="button" class="swatch" data-color="#183152" aria-label="Deep Navy"></button>
                    <button type="button" class="swatch" data-color="#6D5B98" aria-label="Plum"></button>
                    <button type="button" class="swatch" data-color="#4B4FA0" aria-label="Indigo"></button>
                    <button type="button" class="swatch" data-color="#5A6B7A" aria-label="Steel"></button>
                    <button type="button" class="swatch" data-color="#3E78B2" aria-label="Ice Blue"></button>
                </div>
                <!-- 실제 선택값을 담는 인풋 -->
                <input id="colorInput" type="hidden" value="#6D5B98" />
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" id="cancelBtn" class="btn btn-ghost">취소</button>
                <button type="button" id="deleteBtn" class="btn btn-danger hidden">삭제</button>
                <button type="submit" id="submitBtn" class="btn btn-primary">추가</button>
            </div>
            </form>
        </div>
    </div>


</body>
<!-- FullCalendar v6 standard bundle (includes daygrid/timegrid/list/interaction) -->
<script src="https://cdn.jsdelivr.net/npm/fullcalendar@6.1.19/index.global.min.js"></script>
<!-- 모든 로케일 (한국어 포함) -->
<script src="https://cdn.jsdelivr.net/npm/@fullcalendar/core@6.1.19/locales-all.global.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>

    ////////////////////////////////////////////////////////////////
    // 거래처 약국 총 갯수 통계
    const ctx1 = document.getElementById('chart1');

    const bcncNm = [];
    const bcncCount = [];
    fetch("/admin/bcncCountChart", {
        method : "GET"
    }).then((res) => {
        return res.json();
    }).then((result) => {
        for(let i=0; i<result.length; i++){
            bcncNm.push(result[i].bcncNm);
            bcncCount.push(result[i].bcncCount);
        }

        new Chart(ctx1, {
            type: 'bar',
            data: {
                labels: bcncNm,
                datasets: [{
                    label: '거래처 수',
                    data: bcncCount,
                    borderWidth: 1,
                    backgroundColor: 'rgba(24, 49, 82, 0.8)', // 모든 막대 색상
                    borderColor: 'rgba(24, 49, 82, 1)' // 막대 테두리 색상
                }]
            },
            options: {
                responsive: true, // 부모 크기에 맞춰 다시 그리기
                maintainAspectRatio: false, // 세로 150px 고정에 맞게
                plugins: {
                    legend: {
                        position: 'top', // 위치는 그대로 위쪽
                        align: 'end' // ← 오른쪽 정렬
                    }
                },
                scales: {
                    x: {
                        ticks: {
                            autoSkip: true, // 공간 늘어나면 간격 자동 조절
                            maxRotation: 0, // 글자 기울어짐 방지(원하면 조절)
                            minRotation: 0
                        }
                    },
                    y: {
                        beginAtZero: true
                    }
                }
            }
        });
    });

/////////////////////////////////////////////////////////////
    
// 매출 통계  
    // --- 엘리먼트
    var yearSelect = document.getElementById('yearSelect');
    // var monthSelect = document.getElementById('monthSelect');
    var ctx = document.getElementById('salesChart').getContext('2d');

    let date = new Date;
    let year = date.getFullYear();

    let html = `<option value="`+year+`">` + year + `년</option>
                <option  value="`+(year-1)+`">` + (year-1) + `년</option>
    `;
    yearSelect.innerHTML = html;

    let yearSelectList = yearSelect.querySelectorAll("option");

    let priceChart = null;
    fetch("/admin/priceChartYear",{
        method : "GET"
    }).then((res) => {
        return res.json();
    }).then((result) => {
        let salesDatas = {};
        for(let i=0; i<yearSelectList.length; i++){
            if(result[0].year == yearSelectList[i].value){
                yearSelect.value = yearSelectList[i].value;
            }

        }

        let totalPrice = Array(12).fill(0);
        let labels = ["1월", "2월", "3월", "4월", "5월", "6월", "7월", "8월", "9월", "10월", "11월", "12월"];
        for(let i=0; i<result.length; i++){
            let month = result[i].month;
            totalPrice[month-1] = result[i].totalPrice;
        }

        // --- 차트 생성 (초기에 데이터 채워서 생성)
        priceChart = new Chart(ctx, {
            type: 'bar',
            data: {
                // labels: init.labels,
                labels: labels,
                datasets: [{
                    label: '매출액',
                    // data: init.data,
                    data: totalPrice,
                    borderWidth: 1,
                    backgroundColor: 'rgba(109, 91, 152, 0.8)',
                    borderColor: 'rgba(109, 91, 152, 1)'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                // 기본 속도 + 아래→위: X 슬라이드 제거, Y는 0픽셀에서 시작
                animations: {
                    x: {
                        duration: 0
                    },
                    y: {
                        from: function(ctx) {
                            var yScale = ctx.chart.scales.y;
                            return yScale ? yScale.getPixelForValue(0) : 0;
                        }
                        // duration/easing 미지정 → 기본값 사용
                    }
                },
                plugins: {
                    legend: {
                        position: 'top',
                        align: 'end'
                    },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                var v = context.parsed.y || 0;
                                return ' ' + v.toLocaleString('ko-KR') + '원';
                            }
                        }
                    }
                },
                scales: {
                    x: {
                        ticks: {
                            autoSkip: false,
                            maxRotation: 0,
                            minRotation: 0,
                            callback: function(value) {
                                const label = this.getLabelForValue(value); // 예: "1월" 또는 "1일"
                                const isLine = this.chart.config.type === 'line';
                                if (isLine) {
                                    const num = String(label).match(/\d+/);
                                    return num ? num[0] : label; // 라인일 때는 숫자만
                                }
                                return label; // bar일 때는 원래 라벨 그대로
                            }
                        }
                    },
                    y: {
                        beginAtZero: true,
                        ticks: {
                            callback: v => v.toLocaleString('ko-KR')
                        }
                    }
                },
                indexAxis: 'x'
            }
        });
    });
   
    document.addEventListener("change", function(el){
        if(el.target.matches("#yearSelect")){
            // console.log(monthSelect.value);
           /*  if(monthSelect.value == 0){ */
                let salesDatas = {};
                console.log(el.target.options[el.target.selectedIndex].value);
                
                let year = el.target.options[el.target.selectedIndex].value;
                
                fetch("/admin/priceChartYear?year=" + year,{
                method : "GET"
                }).then((res) => {
                    return res.json();
                }).then((result) => {
                    for(let i=0; i<yearSelectList.length; i++){
                        if(result[0].year == yearSelectList[i].value){
                            yearSelect.value = yearSelectList[i].value;
                        }
                    }
                    
                    let totalPrice = Array(12).fill(0);
                    for(let i=0; i<result.length; i++){
                        let month = result[i].month;
                            totalPrice[month-1] = result[i].totalPrice;
                        }
                        priceChart.data.datasets[0].data = totalPrice;
                    priceChart.update();
                    
                });
            /* } *//* else{
                let year = yearSelect.value;
                let month = monthSelect.value;
                console.log("month : " + month);
                let now = new Date();
                let backYear = now.getFullYear()-1;

                let days = new Date(backYear, month, 0).getDate();

                console.log("days : " + days);

                let titles = [];
                for(let i=0; i<days; i++){
                    titles.push(i+"일");
                }
                priceChart.data.labels = titles;
                fetch("/admin/priceChartDay?year=" + year + "&month=" + month,{
                    method : "GET"
                }).then((res) => {
                    return res.json();
                }).then((result) => {
                    for(let i=0; i<yearSelectList.length; i++){
                        if(result[0].year == yearSelectList[i].value){
                            yearSelect.value = yearSelectList[i].value;
                        }
                    }
                    
                    let totalPrice = Array(days).fill(0);
                    for(let i=0; i<result.length; i++){
                            let day = result[i].day;
                            totalPrice[day-1] = result[i].totalPrice;
                        }
                        priceChart.data.datasets[0].data = totalPrice;
                    priceChart.update();
                });
            } */
        }
        
        /* if(el.target.matches("#monthSelect")){
            console.log(el.target.value);
            console.log(yearSelect.value);

        } */
    });


///////////////////////////////////////////////////////////////////////
    
    // 제품 갯수 통계
    // 카운트 값만 바꿔서 쓰세요
    let healthCnt = 120; // 건강기능식품
    let otcCnt = 340; // 일반의약품
    let rxCnt = 210; // 전문의약품
    let catCtx = document.getElementById('categoryChart').getContext('2d');
    fetch("/admin/drugCountChart", {
        method : "GET"
    }).then((res) => {
        return res.json();
    }).then((result) => {
        healthCnt = result.htfs;
        otcCnt = result.mdcinNomal;
        rxCnt = result.mdcinMajor;

        const categoryChart = new Chart(catCtx, {
            type: 'doughnut', // 원형 차트. 꽉 찬 파이는 'pie'
            data: {
                labels: ['건강기능식품', '일반의약품', '전문의약품'],
                datasets: [{
                    data: [healthCnt, otcCnt, rxCnt],
                    backgroundColor: [
                        'rgba(109, 91, 152, 0.8)', // 건강기능식품
                        'rgba(24, 49, 82, 0.8)', // 일반의약품
                        'rgba(158, 194, 230, 0.8)' // 전문의약품
                    ],
                    borderColor: [
                        'rgba(109, 91, 152, 1)',
                        'rgba(24, 49, 82, 1)',
                        'rgba(158, 194, 230, 1)'
                    ],
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false, // 컨테이너 높이에 맞춤
                cutout: '60%', // 도넛 두께 (pie면 필요 X)
                plugins: {
                    legend: {
                        position: 'top',
                        align: 'center',
                        labels: {
                            boxWidth: 10, // ← 범례 바의 가로 크기 (기본 ~40)
                            boxHeight: 10, // ← 세로 크기
                            padding: 10 // ← 항목 간 간격
                        }
                    },
                    tooltip: {
                        callbacks: {
                            label: (ctx) => {
                                const label = ctx.chart.data.labels?.[ctx.dataIndex];
                                const value = Number(ctx.dataset.data?.[ctx.dataIndex]);
                                return label+ `: ` + value.toLocaleString("ko-KR") +`개`;
                            }
                        }
                    }
                }
            }
        });
    }); 

/////////////////////////////////////////////////////////////////////////
// 게시판 리스트 뿌리기
  fetch("/admin/homeBoard", {
    method : "GET"
  }).then((res) => {
    return res.json();
  }).then((result) => {
    let userOrderList = ``; 
    let bcncOrderList = ``;  
    let boardNomalList = ``;
    let boardMajorList = ``;
    let stteList = ``;

    let cnt1 = 0;
    let cnt2 = 0;
    let cnt3 = 0;
    let cnt4 = 0;
    let cnt5 = 0;

    for(let i=0; i<result.userOrderList.length; i++){
        if(cnt1 == 5){
            break;
        }
        userOrderList += `
            <span class="home_order_sub">
                <span class="home_order_sub_name">`+result.userOrderList[i].userNm+`</span>
                <span class="home_order_sub_title">`+(result.userOrderList[i].prductNm).substring(7,0)+"..."+ `</span>
                <span class="home_order_sub_date">`+result.userOrderList[i].userOrderDt+`</span>
            </span>
        `;
        cnt1++;
    }

    for(let i=0; i<result.bcncOrderList.length; i++){
        if(cnt2 == 5){
            break;
        }
        bcncOrderList += `
            <span class="home_order_sub">
                <span class="home_order_sub_name">`+result.bcncOrderList[i].bcncParmacstNm+`</span>
                <span class="home_order_sub_title">`+result.bcncOrderList[i].bcncNm+`</span>
                <span class="home_order_sub_date">`+result.bcncOrderList[i].bcncOrderDtStr+`</span>
            </span>
        `;
        cnt2++;
    }

    for(let i=0; i<result.boardNomalList.length; i++){
        if(cnt3 == 5){
            break;
        }
        boardNomalList += `
            <span class="home_state_sub">
                <span class="home_state_sub_name">`+result.boardNomalList[i].bbsWriterNm+`</span>
                <span class="home_state_sub_date">`+result.boardNomalList[i].bbsWritngDt+`</span>
            </span>
        `;
        cnt3++;
    }

    for(let i=0; i<result.boardMajorList.length; i++){
        if(cnt4 == 5){
            break;
        }
        boardMajorList += `
            <span class="home_state_sub">
                <span class="home_state_sub_name">`+result.boardMajorList[i].bbsWriterNm+`</span>
                <span class="home_state_sub_date">`+result.boardMajorList[i].bbsWritngDt+`</span>
            </span>
        `;
        cnt4++;
    }

    for(let i=0; i<result.stteList.length; i++){
        if(cnt5 == 5){
            break;
        }
        stteList += `
            <span class="home_state_sub">
                <span class="home_state_sub_name">`+result.stteList[i].userNm+`</span>
                <span class="home_state_sub_date">`+result.stteList[i].sttemntDe+`</span>
            </span>
        `;
        cnt5++;
    }

    document.querySelector("#boardNormal").innerHTML = boardNomalList;
    document.querySelector("#boardMajor").innerHTML = boardMajorList;
    document.querySelector("#userOrder").innerHTML = userOrderList;
    document.querySelector("#bcncOrder").innerHTML = bcncOrderList;
    document.querySelector("#boardSingo").innerHTML = stteList;
    document.querySelector("#userOrderCnt").innerHTML = result.userOrderCnt;
    document.querySelector("#bcncOrderCnt").innerHTML = result.bcncOrderCnt;
    document.querySelector("#boardNomalCnt").innerHTML = result.boardNomalCnt;
    document.querySelector("#boardMajorCnt").innerHTML = result.boardMajorCnt;
    document.querySelector("#sttelCnt").innerHTML = result.sttelCnt;
  });  
    
  document.querySelector("#boardNomalBtn").addEventListener("click", function(){
    location.href = "/admin/boardList?bbsTy="+"1:1 문의(일반)";
  });

  document.querySelector("#boardMajorBtn").addEventListener("click", function(){
    location.href = "/admin/boardList?bbsTy="+"1:1 문의(약사)";
  });

  document.querySelector("#singoBtn").addEventListener("click", function(){
    location.href = "/admin/singoList";
  });

  document.querySelector("#userOrderBtn").addEventListener("click", function(){
    let userOrderSttus = "주문";
    location.href = "/admin/orderList?userOrderSttus="+ userOrderSttus;
  });

  document.querySelector("#bcncOrderBtn").addEventListener("click", function(){
    location.href = "/admin/singoList";
  });

      


</script>


</html>