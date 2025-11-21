<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!-- head태그 -->
<%@include file="/WEB-INF/views/adminModule/head.jsp" %>
<html>
<body>
    <span class="wrap">
        <!-- menu(header) -->
        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>

        <!-- section -->
        <span class="section_wrap map_section_wrap">
            <span class="section_title_wrap">
                <span class="section_title">약국지도</span>
                <span class="section_search_wrap" style="overflow: hidden;">
                    <span class="search_select_wrap">
                        <span class="search_select">약국코드</span>
                    </span>
                    <span class="search_input"><input type="text" placeholder="약국코드를 입력해주세요"></span>
                    <button type="button" class="search_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색"></button>
                </span>
            </span>
            <span class="map_wrap" style="position: relative;">
                <span class="map_background" id="map" style="width: 100%; height: 900px;"></span>
                
                <span class="my_navi_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/target.svg" alt="내 위치"></span>
                <span class="map_info_wrap" id="mainInfoWrap" style="display: none;">
                    <span class="map_info_title_wrap">
                        <span class="map_info_title" id="title">대전일반약국</span>                                                           
                        <span class="toggle_btn" id="toggle_btn">
                            <span class="toggle_circle"></span>
                        </span>
                    </span>
                    <span class="map_info_container" id="mainContainer">
                        <span class="map_info_con map_info_con_num" id="num"></span>
                        <span class="map_info_con map_info_con_address" id="address"></span>
                        <span class="map_info_con map_info_con_address_detail" id="address_detail"></span>
                        <span class="map_info_con map_info_con_phone" id="phone">010-5445-4662</span>
                        <span class="map_info_con">
                            <span class="map_info_time_wrap">
                                <span class="map_info_time_state" id="time_state"></span>
                                <span class="map_info_time" id="time"></span>
                            </span>                            
                        </span>
                    </span>
                    <span class="map_info_item_wrap">
                        <span class="section_table_wrap map_section_table_wrap1">
                            <!-- content -->
                            <table class="section_table" cellspacing="0" cellpadding="0">
                                <thead>
                                    <tr>
                                        <td class="td_id" style="width: 90px;">카테고리 번호</td>
                                        <td class="td_name">카테고리</td>  
                                    </tr>
                                </thead>
                            </table>
                        </span>
                        <span class="section_table_wrap map_section_table_wrap2">
                            <!-- content -->
                            <table class="section_table" cellspacing="0" cellpadding="0">
                                <tbody></tbody>
                            </table>
                        </span>
                    </span>
                </span>
            </span>
        </span>
    </span>

    <!-- Kakao SDK: services + clusterer -->
    <script type="text/javascript" src="https://dapi.kakao.com/v2/maps/sdk.js?appkey=e0aba8453e4c69c091402029b471c2b2&autoload=false&libraries=services,clusterer"></script>
    <script>
    // ====== 기본 상수/DOM 참조 ======
    const days = ["일","월","화","수","목","금","토"];

    // 약국 정보 element
    let bcncMapUi     = document.querySelector("#mainInfoWrap");
    let bcncNm        = document.querySelector("#title");
    let bcncNo        = document.querySelector("#num");
    let bcncAd        = document.querySelector("#address");
    let bcncAdDetail  = document.querySelector("#address_detail");
    let bcncTelno     = document.querySelector("#phone");
    let bcncMapYn     = document.querySelector("#toggle_btn");
    let bcncBeginSt   = document.querySelector("#time_state");
    let bcncTime      = document.querySelector("#time");
    let bcncCtgry     = document.querySelector(".map_section_table_wrap2 .section_table tbody");
    
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // jQuery 토글 버튼 UI
    $(document).ready(function() {
        $(".toggle_btn").on("click", function () {
            $(this).toggleClass("toggle_btn_on");
        });
    });

    // ====== 성능 모드(필요 시 조절) ======
    const USE_CLUSTERER = true; // true로 바꾸면 클러스터러 활성화
    const CHUNK_SIZE = 50;      // 프레임당 생성할 마커 수(200~800 권장)

    // ====== 전역 지도/상태 ======
    let map;                        // kakao.maps.Map
    let clusterer;                  // kakao.maps.MarkerClusterer
    let companyMarkerFlag = true    // 회사 마커 표시여부
    let companyMarker = null;       // 회사 위치 마커(옵션)
    let mainLatitude = 36.3249579;   // 기본값
    let mainLongitude = 127.4089795;

    let allData = [];               // 전체 약국 데이터
    let visibleMarkers = new Set(); // 현재 화면에 찍힌 마커
    let markerPool = [];            // 마커 재사용 풀
    const markerMeta = new WeakMap();
    const meta = markerMeta;        // 기존 코드 호환

    //검색 강조 관련 전역
    let specialMarker = null;         // 빨간색 검색 강조 마커
    let suppressedCodes = new Set();  // 같은 코드의 파란 마커 생성을 막기 위한 집합

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // ====== 유틸 ======
    const toLL = (la, lo) => new kakao.maps.LatLng(parseFloat(la), parseFloat(lo));

    function acquireMarker() {
        return markerPool.pop() || new kakao.maps.Marker();
    }

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    function releaseMarker(mk) {
        mk.setMap(null);
        markerMeta.delete(mk);
        markerPool.push(mk);
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // 거래처 번호로 검색을 할 때 검색한 거래처 번호를 받아서 기존의 파란마커를 지운다.
    function removeMarkersByCode(code) {

        // 현재 화면에 찍혀있는 마커들을 반복문으로 가져오면서 
        for (const mk of Array.from(visibleMarkers)) {
            const metaInfo = markerMeta.get(mk);
            if (metaInfo && String(metaInfo.code) === String(code)) {
                visibleMarkers.delete(mk);
                releaseMarker(mk);
            }
        }
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    const filterInView = (data) => {
        // 현재 보여지는 지도 화면의 위도와 경도의 영역을 반환해준다.
        const b = map.getBounds();
        // 반환된 영역을 기준으로 가지고 있는 allData에서의 위도와 경도가 영역에 포함되어지는지 contain 메서드를 사용해 true와 false로 판별하여 
        // 필터를 돌려 해당하는 위도와 경도만을  return해준다.
        return data.filter(p => b.contain(toLL(p.bcncLa, p.bcncLo)));
    };

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // 4.
    // 화면 밖이 아닌 화면에 보여지는 마커만을 생성하기 위해서 화면 이동시 전에 화면에 
    // 생성되어있던 마커들을 제거하기 위한 작업을 한다.
    function renderVisible(points) {

        // 화면 밖으로 나간 기존 마커 제거
        // visibleMarkers가 화면에 나타나 있는 마커들이 담긴 변수이다.
        // 반복문을 돌려 화면에 있는 마커들의 위도와 경도를 가져와 현재 화면에 없는 마커인지 판별을 해준다.
        for (const mk of Array.from(visibleMarkers)) {
            const pos = mk.getPosition();

            // getBounds로 현재 화면의 지도 영역을 가져와 지도에 있는 마커들의 위도와 경도로 현재 영역에 포함이 되는 마커인지 
            // 조건을 통해 포함이 안되는 마커들이면 제거를 해준다.
            if (!map.getBounds().contain(pos)) {
                visibleMarkers.delete(mk);

                // 조건에 맞는 마커들을 제거를 해주고 releaseMarker메서드에 제거된 데이터들을 던져준다.
                releaseMarker(mk);
            }
        }
        
        if (USE_CLUSTERER && clusterer) {
            clusterer.clear();   //여기서 한 번만 클리어
        }
        
        //필요한 포인트만 배치 추가
        batchAddMarkers(points);
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    function batchAddMarkers(points, i = 0) {
        const end = Math.min(i + CHUNK_SIZE, points.length);
        for (; i < end; i++) {
            const p = points[i];

            //빨간 마커로 강조 중인 동일 약국은 파란 마커 생성을 건너뜀
            if (suppressedCodes.has(String(p.bcncNo))) continue;

            const mk = acquireMarker();
            mk.setPosition(toLL(p.bcncLa, p.bcncLo));
//             mk.setMap(map);
            markerMeta.set(mk, { name: p.bcncNm, code: p.bcncNo });
            kakao.maps.event.addListener(mk, "click", clickHandler(mk));
            visibleMarkers.add(mk);
        }
        if (USE_CLUSTERER && clusterer) {
//             clusterer.clear();
            clusterer.addMarkers(Array.from(visibleMarkers));
        }
        if (i < points.length) {
            requestAnimationFrame(() => batchAddMarkers(points, i));
        }
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // 3.
    // 지도 화면을 렌더를 할 때 사용하는 메서드.
    let idleTimer = null;
    function rerenderInViewDebounced() {
        // setTimeout을 상용해 멈춤 현상을 줄이도록 과부화를 줄여준다.
        clearTimeout(idleTimer);
        idleTimer = setTimeout(() => {
            // 화면에 나타낼 마커에 대한 위도와 경도만을 가져온다.
            const inView = filterInView(allData);
            // 화면에 나타낼 마커에 대한 위도와 경도만을 renderVisible메서드에 던져준다.
            renderVisible(inView);
        }, 120);
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // 2.
    // 현재 접속한 ip를 기준으로 해서 접속한 곳을 회사마커라 생각하고 회사마커를 표시하기 위한 메서드다.
    function ensureCompanyMarker() {

        // 회사 마커 표시여부 체크를 하여 표시여부가 false이면 true가 되면서 회사 마커(옵션)을 null로 만든다.
        if(!companyMarkerFlag ){
            if (companyMarker) {
                companyMarker.setMap(null);
                return;
            }
        }

        // companyMarker안에 데이터가 있다면 회사 마커(옵션)에 해당하는 위도와 경도를 setPosion으로 
        // 마커를 나타낼 위치를 지정해주고 map객체를 담아준다.
        if (companyMarker) {
            companyMarker.setPosition(new kakao.maps.LatLng(mainLatitude, mainLongitude));
            companyMarker.setMap(map);
            return;
        }

        // companyMarker안에 데이터가 없다면 마커로 사용할 이미지에 대한 옵션을 설정해준다.
        // 이미지가 있는 경로를 설정해준다.
        const imageSrc = '${pageContext.request.contextPath}/resources/admin/img/icon/marker-red.svg';
        // 지도에 표시될 마커의 크기를 설정해준다.
        const imageSize = new kakao.maps.Size(24, 35);
        // 지도에서 표시될 마커의 확대와 축소에 따른 정밀도를 설정해준다.
        const imageOption = {offset: new kakao.maps.Point(12, 35)};

        // 설정을 해준 이미지와 위도와 경도를 사용해 이미지 변수와 마커 위치 변수에 카카오 맵에서 제공하는 메서드로 옵션정보를 담아준다.
        const markerImage = new kakao.maps.MarkerImage(imageSrc, imageSize, imageOption);
        const markerPosition = new kakao.maps.LatLng(mainLatitude, mainLongitude);

        // 옵션을 담은 변수들을 사용해 마커의 옵션 정보들로 사용하여 companyMarker변수에 마커의 모든 정보를 담아준다.
        companyMarker = new kakao.maps.Marker({
            position: markerPosition,
            image: markerImage
        });

        // companyMarker변수에 담은 정보들을 이제 map객체에 담는다.
        companyMarker.setMap(map);

        // meta데이터에서 해당하는 마커에 데이터를 지정해서 회사의 마커라는 정보를 담아준다.
        meta.set(companyMarker, { name: "회사", code: "master" });

        // 이렇게 담은 meta데이터를 통해서 해당하는 회사 마커를 클릭이벤트를 적용하여 마커에 해당하는 meta데이터를 꺼내는 메서드다.
        kakao.maps.event.addListener(companyMarker, "click", () => {
            const { name, code } = meta.get(companyMarker);
            // console.log("clicked:", name, code);
        });
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // ====== 지도 초기화 ======
    function initMap() {
        const mapContainer = document.getElementById('map');
        const mapOption = {
            center: new kakao.maps.LatLng(mainLatitude, mainLongitude),
            level: 1
        };
        map = new kakao.maps.Map(mapContainer, mapOption);

        if (USE_CLUSTERER) {
            clusterer = new kakao.maps.MarkerClusterer({
                map,	// 마커들을 클러스터로 관리하고 표시할 지도 객체 
                averageCenter: true, // 클러스터에 포함된 마커들의 평균 위치를 클러스터 마커 위치로 설정
                minLevel: 4,	// 클러스터 할 최소 지도 레벨
                gridSize: 200,  // 마커들을 더 넓은 영역 단위로 묶음
                disableClickZoom: false
            });
        }

        // 현재 위치로 이동 버튼
        function panTo() {
            const moveLatLon = new kakao.maps.LatLng(mainLatitude, mainLongitude);
            map.panTo(moveLatLon);
        }
        $(".my_navi_btn").off("click").on("click", panTo);

        // idle 시 뷰포트 렌더 갱신
        kakao.maps.event.addListener(map, 'idle', rerenderInViewDebounced);
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // 1.
    // ====== 데이터 로드 ======
    function loadAllPharmacies() {
        fetch("/admin/mapData", { method: "GET" })
            .then(res => res.json())
            .then(result => {
                // 지도에 표시할 약국들의 거래처 번호와 위도 경도 등을 가져와 allData에 저장을 한다.
                allData = Array.isArray(result) ? result : [];
                // 회사 마커는 별도
                ensureCompanyMarker();
                // 첫 렌더
                rerenderInViewDebounced();
            });
    }

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // ====== 클릭 핸들러 ======
    const clickHandler = (m) => () => {
        const { name, code } = meta.get(m) || {name: "", code: ""};
        console.log("clicked:", name, code);

        // 현재 날짜/시간
        let now = new Date();
        const dayName = days[now.getDay()];
        const hours = now.getHours();
        const minutes = now.getMinutes();

        const params = new URLSearchParams({ bcncNm: name, bcncNo: code });

        fetch("/admin/bcncDetailData?" + params.toString(), { method: "GET" })
            .then(res => res.json())
            .then(result => {
                bcncMapUi.style.display = "block";
                bcncNm.textContent = result.bcncNm || "";
                bcncNo.textContent = "거래처 코드 " + (result.bcncNo || "");
                bcncMapYn.className = bcncMapYn.className.replace("toggle_btn_on","").trim();
                bcncBeginSt.className = bcncBeginSt.className.replace("map_info_time_state_on", '').trim();

                if (result.mapYn === "Y") {
                    bcncMapYn.className += " toggle_btn_on";
                }

                bcncAd.textContent = (result.bcncAdres || "") + " " + (result.bcncZipNo || "");
                bcncAdDetail.textContent = result.bcncDetailAdres || "";
                if (result.bcncTelnoYn === "Y") {
                    bcncTelno.textContent = result.bcncTelno || "";
                }

                let time = "";
                let holiday = "";
                if (!result.bcncBsnTimeVOList || !(result.bcncBsnTimeVOList.length > 0)) {
                    bcncBeginSt.textContent = "정보없음";
                } else {
                    for (let i = 0; i < result.bcncBsnTimeVOList.length; i++) {
                        const row = result.bcncBsnTimeVOList[i];
                        if (!row.beginTime) {
                            holiday += row.day + " ";
                        }
                        if (row.day === dayName) {
                            let begin = "";
                            let close = "";
                            if (row.beginTime) {
                                const [h1, m1] = row.beginTime.split(":").map(Number);
                                begin = h1 * 60 + m1;
                                const [h2, m2] = row.closTime.split(":").map(Number);
                                close = h2 * 60 + m2;
                            }
                            const nowMin = hours * 60 + minutes;
                            if (begin !== "" && begin <= nowMin && nowMin <= close) {
                                bcncBeginSt.className += " map_info_time_state_on";
                                bcncBeginSt.textContent = "영업중";
                                time = row.beginTime + " ~ " + row.closTime;
                            } else if (begin !== "") {
                                bcncBeginSt.textContent = "영업종료";
                                time = row.beginTime + " ~ " + row.closTime;
                            } else {
                                bcncBeginSt.textContent = "휴무";
                                time = "";
                            }
                        }
                    }
                }
                if (!holiday) {
                    bcncTime.textContent = time;
                } else {
                    bcncTime.textContent = time + " (매주 " + holiday + "요일 휴무)";
                }

                // 카테고리 테이블
                let html = "";
                if (result.bcncCtgryVOList && result.bcncCtgryVOList.length > 0) {
                    for (let i = 0; i < result.bcncCtgryVOList.length; i++) {
                        html += `
                            <tr>
                                <td class="td_id" style="width:90px;">` + result.bcncCtgryVOList[i].ctgryNo + `</td>
                                <td class="td_name">` + result.bcncCtgryVOList[i].ctgryNm + `</td>
                            </tr>`;
                    }
                }
                bcncCtgry.innerHTML = html;
            });
    };

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // ====== 노출 여부 토글 저장 ======
    let mapYnFlag = false;
    document.addEventListener("DOMContentLoaded", function() {
        document.querySelector(".toggle_btn").addEventListener("click", function() {
            let codeText = document.querySelector(".map_info_con_num").textContent;
            // "거래처 코드 123" 형태에서 숫자만 추출
            let bcncNum = (codeText.match(/\\d+/) || [""])[0];

            setTimeout(() => {
                mapYnFlag = bcncMapYn.className.includes("toggle_btn_on");
                const data = { bcncNo: bcncNum, mapYnFlag: mapYnFlag };

                fetch("/admin/bcncMapYn", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/json; charset=UTF-8",
                        "${_csrf.headerName}": "${_csrf.token}"
                    },
                    body: JSON.stringify(data)
                })
                .then(res => res.json())
                .then(result => {
                    if (result.status === "OK") {
                        alert("지도 출력여부 수정완료");
                    }
                });
            }, 300);
        });
    });

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // ====== 검색 버튼 ======
    document.querySelector(".search_btn").addEventListener("click", function() {
        const bcncNumber = document.querySelector(".search_input input").value.trim();
        const params = new URLSearchParams({ bcncNo: bcncNumber });

       /*  companyMarkerFlag = false;
        if(companyMarker){companyMarker.setMap(null);} */

        fetch("/admin/bcncMapSearch?" + params.toString(), { method: "GET" })
            .then(res => res.json())
            .then(result => {
                bcncMapUi.style.display = "none";
                if (!result || !result.bcncLa || !result.bcncLo) {
                    alert("검색된 약국이 없습니다.");
                    return;
                }

                // 기존의 빨간마커 지우기
                if(companyMarker){
                    companyMarker.setMap(null);
                }

                // 같은 코드의 기존 파란 마커 제거 + 이후 스킵 설정
                removeMarkersByCode(bcncNumber);
                suppressedCodes.add(String(bcncNumber));

                mainLatitude = parseFloat(result.bcncLa);
                mainLongitude = parseFloat(result.bcncLo);
                const center = toLL(mainLatitude, mainLongitude);

                map.setLevel(1);
                map.setCenter(center);

                // 검색된 약국 강조 마커(빨간색)
                const imageSrc = '${pageContext.request.contextPath}/resources/admin/img/icon/marker-red.svg';
                const imageSize = new kakao.maps.Size(24, 35);
                const imageOption = { offset: new kakao.maps.Point(12, 35) };
                const markerImage = new kakao.maps.MarkerImage(imageSrc, imageSize, imageOption);

                // 이전 검색 마커 정리
                if (specialMarker) {
                    visibleMarkers.delete(specialMarker);
                    releaseMarker(specialMarker);
                    specialMarker = null;
                }

                const special = acquireMarker();
                special.setImage(markerImage);
                special.setPosition(center);
                special.setMap(map);
                special.setZIndex(99999); // 최상단
                meta.set(special, { name: "검색된 약국", code: bcncNumber });
                kakao.maps.event.addListener(special, "click", clickHandler(special));
                visibleMarkers.add(special);
                specialMarker = special;

                rerenderInViewDebounced();
            });
    });

    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

    // ====== 시작: 위치→지도→데이터 순 ======
    (function bootstrap() {
        if (navigator.geolocation) {
            navigator.geolocation.getCurrentPosition(function(pos) {
                mainLatitude = pos.coords.latitude;
                mainLongitude = pos.coords.longitude;
                kakao.maps.load(function() {
                    initMap();
                    ensureCompanyMarker();
                    loadAllPharmacies();
                });
            }, function(err) {
                console.log("Geolocation error:", err);
                kakao.maps.load(function() {
                    initMap();
                    ensureCompanyMarker();
                    loadAllPharmacies();
                });
            });
        } else {
            kakao.maps.load(function() {
                initMap();
                ensureCompanyMarker();
                loadAllPharmacies();
            });
        }
    })();
    </script>
</body>
</html>
