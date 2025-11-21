<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Promise - 약전문쇼핑몰</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/user/css/index.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/user/css/jquery-ui.css">
    <link rel="icon" href="${pageContext.request.contextPath}/resources/user/img/logo/favicon.svg" type="image/x-icon">
    <script src="${pageContext.request.contextPath}/resources/user/js/jquery-3.7.1.js"></script>
    <script src="${pageContext.request.contextPath}/resources/user/js/jquery-ui.js"></script>
    <!-- Link Swiper's CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
</head>
<body>

    <style>
        /* 고정 */
        .swiper{width: 100%; height: 100%; padding: 10px 0 15px 0}
        .swiper-slide{text-align: center; background: transparent; display: flex; justify-content: center; align-items: center; box-shadow: rgba(0, 0, 0, 0.24) 0px 3px 8px; border-radius: 20px;}
        .swiper-slide img{display: block; width: 100%; height: 100%; object-fit: cover; border-radius: 20px;}
        .swiper-pagination-fraction{width: unset; padding: 0 10px; height: 25px; line-height: 27px; font-size: 11px; border-radius: 12.5px; font-weight: 700; background-color: #3333338e; color: #eee; top: unset; bottom: 25px; left: unset; right: 55px;}
    </style>

    <span class="out_wrap">
        <span class="main_menu_wrap">
            <span class="main_menu_inner">
                <span class="main_menu_container">
                    <span class="main_menu_con main_menu_con_on">
                        <span class="main_menu_con_inner">
                            <span class="main_menu_con_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/home.svg" alt="홈"></span>
                            <span class="main_menu_con_name">홈</span>
                        </span>
                    </span>
                    <span class="main_menu_con">
                        <span class="main_menu_con_inner">
                            <span class="main_menu_con_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/search.svg" alt="검색"></span>
                            <span class="main_menu_con_name">검색</span>
                        </span>
                    </span>
                    <span class="main_menu_con main_menu_con_center">
                        <span class="main_menu_con_inner">
                            <span class="main_menu_con_icon"><span><img src="${pageContext.request.contextPath}/resources/user/img/icon/navi.svg" alt="약국찾기"></span></span>
                            <span class="main_menu_con_name">약국찾기</span>
                        </span>
                    </span>
                    <span class="main_menu_con">
                        <span class="main_menu_con_inner">
                            <span class="main_menu_con_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/order.svg" alt="주문내역"></span>
                            <span class="main_menu_con_name">주문내역</span>
                        </span>
                    </span>
                    <span class="main_menu_con">
                        <span class="main_menu_con_inner">
                            <span class="main_menu_con_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/mypage.svg" alt="MY"></span>
                            <span class="main_menu_con_name">MY</span>
                        </span>
                    </span>
                </span>
            </span>
        </span>

        <span class="pc_background_wrap">
            <span class="pc_background_video"><video src="${pageContext.request.contextPath}/resources/user/img/video/pc_background.mp4" autoplay muted></video></span>
            <span class="pc_background_cover"></span>
        </span>
        <span class="wrap">
            <span class="inner">
                <span class="container">
                    <span class="pc_container">
                        <span class="pc_wrap">
                            <span class="pc_logo"><img src="${pageContext.request.contextPath}/resources/user/img/logo/main_logo.svg" alt="로고"></span>
                            <span class="pc_title">복용 중인 약과 함께 먹어도
                                괜찮은지 확인하고,
                                근처 약국에서 빠르게 픽업하세요!
                            </span>
                            <span class="pc_box_wrap">
                                <span class="pc_box">
                                    <span class="pc_box_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/pharmacy.png" alt="약국"></span>
                                    <span class="pc_box_info">
                                        <span class="pc_box_title">내 손안의 약국 쇼핑몰</span>
                                        <span class="pc_box_text">원하는 약을 간편하게 검색하고,
                                            믿을 수 있는 약국에서 바로 구매하세요.</span>
                                    </span>
                                </span>
                                <span class="pc_box">
                                    <span class="pc_box_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/drugs.png" alt="약"></span>
                                    <span class="pc_box_info">
                                        <span class="pc_box_title">약, 함께 먹어도 될까?</span>
                                        <span class="pc_box_text">혼합 복용 가능 여부를 즉시 확인!
                                            복용 중인 약과 상호작용 위험을 체크해드립니다.</span>
                                    </span>
                                </span>
                                <span class="pc_box">
                                    <span class="pc_box_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/map.png" alt="지도"></span>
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
                        <span class="mo_top_wrap">
                            <span class="mo_logo"><img src="${pageContext.request.contextPath}/resources/user/img/logo/main_logo.svg" alt="로고"></span>
                            <span class="top_menu_wrap">
                                <button type="button" class="top_menu top_menu_bot"><span class="top_menu_img"><img src="${pageContext.request.contextPath}/resources/user/img/icon/bot_ani.gif" alt="챗봇"></span></button>
                                <button type="button" class="top_menu top_menu_alarm"><span class="top_menu_img"><img src="${pageContext.request.contextPath}/resources/user/img/icon/alarm.svg" alt="알림"></span></button>
                                <button type="button" class="top_menu top_menu_cart"><span class="top_menu_img"><img src="${pageContext.request.contextPath}/resources/user/img/icon/cart.svg" alt="장바구니"></span></button>
                            </span>
                        </span>
                        <span class="mo_banner_wrap">
                            <div class="swiper mo_banner_slide">
                                <div class="swiper-wrapper">
                                    <div class="swiper-slide"><img src="${pageContext.request.contextPath}/resources/user/img/img/banner1.png" alt="배너"></div>
                                    <div class="swiper-slide"><img src="${pageContext.request.contextPath}/resources/user/img/img/banner2.png" alt="배너"></div>
                                    <div class="swiper-slide"><img src="${pageContext.request.contextPath}/resources/user/img/img/banner3.png" alt="배너"></div>
                                    <div class="swiper-slide"><img src="${pageContext.request.contextPath}/resources/user/img/img/banner4.png" alt="배너"></div>
                                    <div class="swiper-slide"><img src="${pageContext.request.contextPath}/resources/user/img/img/banner5.png" alt="배너"></div>
                                </div>
                                <div class="swiper-pagination"></div>
                            </div>
                        </span>
                        <span class="mo_quick_menu_wrap">
                            <span class="mo_quick_menu_left">
                                <a href="" class="mo_quick_menu_big">
                                    <span class="mo_quick_menu_big_name">함께 먹어도 되나요? <span class="mo_quick_menu_btn"><img src="${pageContext.request.contextPath}/resources/user/img/icon/right_arrow.svg" alt="이동하기"></span></span>
                                    <span class="mo_quick_menu_big_sub">복용 중인 약과 함께
                                        먹어도 되는지 확인해보세요!</span>
                                    <span class="mo_quick_menu_big_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/drug_check.png" alt="약"></span>
                                </a>
                            </span>
                            <span class="mo_quick_menu_right">
                                <span class="mo_quick_menu_right_top_wrap">
                                    <a href="" class="mo_quick_menu_right_top">
                                        <span class="mo_quick_menu_right_top_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/drug_box.png" alt="오늘픽업"></span>
                                        <span class="mo_quick_menu_right_top_name">오늘픽업</span>
                                    </a>
                                    <a href="" class="mo_quick_menu_right_top">
                                        <span class="mo_quick_menu_right_top_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/drug_search.png" alt="약 도우미"></span>
                                        <span class="mo_quick_menu_right_top_name">약 도우미</span>
                                    </a>
                                </span>
                                <a href="" class="mo_quick_menu_right_bottom">
                                    <span class="mo_quick_menu_right_bottom_textbox">
                                        <span class="mo_quick_menu_right_bottom_text">
                                            <span class="mo_quick_menu_right_bottom_title">내주변 약국 찾기</span>
                                            <span class="mo_quick_menu_right_bottom_sub">위치기반으로
                                                내주변 약국을 빠르게!</span>
                                        </span>
                                    </span>
                                    <span class="mo_quick_menu_right_bottom_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/drug_map.png" alt="내주변약국찾기"></span>
                                </a>
                            </span>
                        </span>
                        <span class="mo_item_menu_wrap">
                            <span class="mo_item_menu_inner">
                                <span class="mo_item_menu_title">건강기능식품</span>
                                <span class="mo_item_menu_container">
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item.png" alt="ALL"></span>
                                            <span class="mo_item_menu_name">All</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item1.png" alt="면역력 증진"></span>
                                            <span class="mo_item_menu_name">면역력 증진</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item2.png" alt="피로 회복"></span>
                                            <span class="mo_item_menu_name">피로 회복</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item3.png" alt="기억력 개선"></span>
                                            <span class="mo_item_menu_name">기억력 개선</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item4.png" alt="눈 건강"></span>
                                            <span class="mo_item_menu_name">눈 건강</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item5.png" alt="피부 건강"></span>
                                            <span class="mo_item_menu_name">피부 건강</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item6.png" alt="장 건강"></span>
                                            <span class="mo_item_menu_name">장 건강</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item7.png" alt="혈행 개선"></span>
                                            <span class="mo_item_menu_name">혈행 개선</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item8.png" alt="뼈 건강"></span>
                                            <span class="mo_item_menu_name">뼈 건강</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item9.png" alt="여성 건강"></span>
                                            <span class="mo_item_menu_name">여성 건강</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item10.png" alt="남성 건강"></span>
                                            <span class="mo_item_menu_name">남성 건강</span>
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resources/user/item_list.html" class="mo_item_menu_con">
                                        <span class="mo_item_menu_con_inner">
                                            <span class="mo_item_menu_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/item11.png" alt="체지방 감소"></span>
                                            <span class="mo_item_menu_name">체지방 감소</span>
                                        </span>
                                    </a>
                                </span>
                            </span>
                        </span>
                        <span class="mo_qna_wrap">
                            <a href="" class="mo_qna_inner">
                                <span class="mo_qna_textbox">
                                    <span class="mo_qna_name">무엇이 궁금하세요?</span>
                                    <span class="mo_qna_sub">고객센터에서 알려드릴게요.</span>
                                </span>
                                <span class="mo_qna_btn"><img src="${pageContext.request.contextPath}/resources/user/img/icon/right_arrow.svg" alt="고객센터"></span>
                            </a>
                        </span>
                        <span class="mo_drug_wrap">
                            <span class="mo_drug_inner">
                                <span class="mo_drug_title">추천 상품</span>
                                <span class="mo_drug_container">
                                    <span class="mo_drug_con">
                                        <span class="mo_drug_imgbox">
                                            <span class="mo_drug_img"><img src="${pageContext.request.contextPath}/resources/user/img/img/drug_img1.jpg" alt="텐텐맛 멀티비타민 츄정 5개입"></span>
                                            <span class="mo_drug_btn_wrap">
                                                <span class="mo_drug_btn mo_drug_like"><img src="${pageContext.request.contextPath}/resources/user/img/icon/like_off.svg" alt="좋아요"></span>
                                                <span class="mo_drug_btn mo_drug_cart"><img src="${pageContext.request.contextPath}/resources/user/img/icon/cart.svg" alt="장바구니"></span>
                                            </span>
                                        </span>
                                        <a href="${pageContext.request.contextPath}/resources/user/item_detail.html" class="mo_drug_infobox">
                                            <span class="mo_drug_brand">한미사이언스</span>
                                            <span class="mo_drug_name">텐텐맛 멀티비타민 츄정 5개입</span>
                                            <span class="mo_drug_keyword_wrap">
                                                <span class="mo_drug_keyword">#멀티비타민</span>
                                                <span class="mo_drug_keyword">#성장발달</span>
                                            </span>
                                            <span class="mo_drug_price">14,000원</span>
                                            <span class="mo_drug_review_wrap">
                                                <span class="mo_drug_review_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/star5.svg" alt="리뷰"></span>
                                                <span class="mo_drug_review_name">(23)</span>
                                            </span>
                                        </a>
                                    </span>
                                    <span class="mo_drug_con">
                                        <span class="mo_drug_imgbox">
                                            <span class="mo_drug_img"><img src="${pageContext.request.contextPath}/resources/user/img/img/drug_img2.jpg" alt="원스데일리 포 맨 멀티비타민, 80정"></span>
                                            <span class="mo_drug_btn_wrap">
                                                <span class="mo_drug_btn mo_drug_like"><img src="${pageContext.request.contextPath}/resources/user/img/icon/like_off.svg" alt="좋아요"></span>
                                                <span class="mo_drug_btn mo_drug_cart"><img src="${pageContext.request.contextPath}/resources/user/img/icon/cart.svg" alt="장바구니"></span>
                                            </span>
                                        </span>
                                        <a href="${pageContext.request.contextPath}/resources/user/item_detail.html" class="mo_drug_infobox">
                                            <span class="mo_drug_brand">얼라이브</span>
                                            <span class="mo_drug_name">원스데일리 포 맨 멀티비타민, 80정</span>
                                            <span class="mo_drug_keyword_wrap">
                                                <span class="mo_drug_keyword">#멀티비타민</span>
                                                <span class="mo_drug_keyword">#미네랄</span>
                                            </span>
                                            <span class="mo_drug_price">46,600원</span>
                                            <span class="mo_drug_review_wrap">
                                                <span class="mo_drug_review_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/star4.svg" alt="리뷰"></span>
                                                <span class="mo_drug_review_name">(5)</span>
                                            </span>
                                        </a>
                                    </span>
                                    <span class="mo_drug_con">
                                        <span class="mo_drug_imgbox">
                                            <span class="mo_drug_img"><img src="${pageContext.request.contextPath}/resources/user/img/img/drug_img3.jpg" alt="밀크시슬, 60정"></span>
                                            <span class="mo_drug_btn_wrap">
                                                <span class="mo_drug_btn mo_drug_like"><img src="${pageContext.request.contextPath}/resources/user/img/icon/like_off.svg" alt="좋아요"></span>
                                                <span class="mo_drug_btn mo_drug_cart"><img src="${pageContext.request.contextPath}/resources/user/img/icon/cart.svg" alt="장바구니"></span>
                                            </span>
                                        </span>
                                        <a href="${pageContext.request.contextPath}/resources/user/item_detail.html" class="mo_drug_infobox">
                                            <span class="mo_drug_brand">에너씨슬</span>
                                            <span class="mo_drug_name">밀크시슬, 60정</span>
                                            <span class="mo_drug_keyword_wrap">
                                                <span class="mo_drug_keyword">#간건강</span>
                                                <span class="mo_drug_keyword">#에너지</span>
                                            </span>
                                            <span class="mo_drug_price">40,000원</span>
                                            <span class="mo_drug_review_wrap">
                                                <span class="mo_drug_review_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/star4.svg" alt="리뷰"></span>
                                                <span class="mo_drug_review_name">(13)</span>
                                            </span>
                                        </a>
                                    </span>
                                    <span class="mo_drug_con">
                                        <span class="mo_drug_imgbox">
                                            <span class="mo_drug_img"><img src="${pageContext.request.contextPath}/resources/user/img/img/drug_img4.jpg" alt="칼슘 앤 마그네슘 비타민D 아연, 180정"></span>
                                            <span class="mo_drug_btn_wrap">
                                                <span class="mo_drug_btn mo_drug_like"><img src="${pageContext.request.contextPath}/resources/user/img/icon/like_off.svg" alt="좋아요"></span>
                                                <span class="mo_drug_btn mo_drug_cart"><img src="${pageContext.request.contextPath}/resources/user/img/icon/cart.svg" alt="장바구니"></span>
                                            </span>
                                        </span>
                                        <a href="${pageContext.request.contextPath}/resources/user/item_detail.html" class="mo_drug_infobox">
                                            <span class="mo_drug_brand">종근당</span>
                                            <span class="mo_drug_name">칼슘 앤 마그네슘 비타민D 아연, 180정</span>
                                            <span class="mo_drug_keyword_wrap">
                                                <span class="mo_drug_keyword">#비타민D</span>
                                                <span class="mo_drug_keyword">#칼슘</span>
                                                <span class="mo_drug_keyword">#마그네슘</span>
                                            </span>
                                            <span class="mo_drug_price">13,500원</span>
                                            <span class="mo_drug_review_wrap">
                                                <span class="mo_drug_review_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/star4.svg" alt="리뷰"></span>
                                                <span class="mo_drug_review_name">(15)</span>
                                            </span>
                                        </a>
                                    </span>
                                    <span class="mo_drug_con">
                                        <span class="mo_drug_imgbox">
                                            <span class="mo_drug_img"><img src="${pageContext.request.contextPath}/resources/user/img/img/drug_img5.jpg" alt="멀티비타민 데일리, 60정"></span>
                                            <span class="mo_drug_btn_wrap">
                                                <span class="mo_drug_btn mo_drug_like"><img src="${pageContext.request.contextPath}/resources/user/img/icon/like_off.svg" alt="좋아요"></span>
                                                <span class="mo_drug_btn mo_drug_cart"><img src="${pageContext.request.contextPath}/resources/user/img/icon/cart.svg" alt="장바구니"></span>
                                            </span>
                                        </span>
                                        <a href="${pageContext.request.contextPath}/resources/user/item_detail.html" class="mo_drug_infobox">
                                            <span class="mo_drug_brand">아임비타</span>
                                            <span class="mo_drug_name">멀티비타민 데일리, 60정</span>
                                            <span class="mo_drug_keyword_wrap">
                                                <span class="mo_drug_keyword">#멀티비타민</span>
                                                <span class="mo_drug_keyword">#비타민B</span>
                                                <span class="mo_drug_keyword">#활력</span>
                                            </span>
                                            <span class="mo_drug_price">7,600원</span>
                                            <span class="mo_drug_review_wrap">
                                                <span class="mo_drug_review_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/star4.svg" alt="리뷰"></span>
                                                <span class="mo_drug_review_name">(9)</span>
                                            </span>
                                        </a>
                                    </span>
                                    <span class="mo_drug_con">
                                        <span class="mo_drug_imgbox">
                                            <span class="mo_drug_img"><img src="${pageContext.request.contextPath}/resources/user/img/img/drug_img6.jpg" alt="멀레큐럴리 디스틸드 오메가3, 200정"></span>
                                            <span class="mo_drug_btn_wrap">
                                                <span class="mo_drug_btn mo_drug_like"><img src="${pageContext.request.contextPath}/resources/user/img/icon/like_off.svg" alt="좋아요"></span>
                                                <span class="mo_drug_btn mo_drug_cart"><img src="${pageContext.request.contextPath}/resources/user/img/icon/cart.svg" alt="장바구니"></span>
                                            </span>
                                        </span>
                                        <a href="${pageContext.request.contextPath}/resources/user/item_detail.html" class="mo_drug_infobox">
                                            <span class="mo_drug_brand">나우푸드</span>
                                            <span class="mo_drug_name">멀레큐럴리 디스틸드 오메가3, 200정</span>
                                            <span class="mo_drug_keyword_wrap">
                                                <span class="mo_drug_keyword">#EPA함유</span>
                                                <span class="mo_drug_keyword">#DHA함유</span>
                                            </span>
                                            <span class="mo_drug_price">2,2000원</span>
                                            <span class="mo_drug_review_wrap">
                                                <span class="mo_drug_review_icon"><img src="${pageContext.request.contextPath}/resources/user/img/icon/star4.svg" alt="리뷰"></span>
                                                <span class="mo_drug_review_name">(21)</span>
                                            </span>
                                        </a>
                                    </span>
                                </span>
                            </span>
                        </span>

                        <span class="footer_wrap">
                            <span class="footer_menu_wrap">
                                <span class="footer_menu_top">
                                    <a href="" class="footer_menu">고객센터</a>
                                    <a href="" class="footer_menu">이용약관</a>
                                    <a href="" class="footer_menu footer_menu_on">개인정보처리방침</a>
                                </span>
                                <span class="footer_menu_bottom">
                                    <a href="" class="footer_menu">전자상거래 구매안전서비스 안내</a>
                                </span>
                            </span>
                            <span class="footer_info_wrap">
                                <span class="footer_info footer_info_on">(주)Promise</span>
                                <span class="footer_info">대표이사 : 김형응</span>
                                <span class="footer_info">사업자등록번호 : 306-82-05291</span>
                                <span class="footer_info">통신판매업 신고 : 제2020-대전서구-01248호</span>
                                <span class="footer_info">주소 : 대전광역시 중구 계룡로 846, 3-4층</span>
                                <span class="footer_info">대표전화 : 042-222-8202</span>
                                <span class="footer_info">팩스 : 070-8768-2972</span>
                            </span>
                            <span class="footer_copyright">Copyright ©(주)Promise. Co., Ltd. All rights reserved.</span>
                        </span>
                    </span>
                </span>
            </span>
        </span>
    </span>

    <span class="mo_notice_popup_back">
        <span class="mo_notice_popup_wrap">
            <span class="mo_notice_popup_text">장바구니에 상품이 추가되었습니다.</span>
            <span class="mo_notice_popup_btn">확인</span>
        </span>
    </span>
    

</body>

<!-- Swiper JS -->
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>

<!-- Initialize Swiper -->
<script>
var mo_banner_slide = new Swiper(".mo_banner_slide", {
    
    slidesPerView: 1.2,
    centeredSlides: true,
    spaceBetween: 15,
    loop: true,
    autoplay: {
    delay: 3000,
    disableOnInteraction: false,
    },
    pagination: {
    el: ".swiper-pagination",
    type: "fraction",
    },
});

$(document).ready(function () {
    $(".mo_drug_like").on("click", function () {
        const img = $(this).find("img");
        const currentSrc = img.attr("src");

        if (currentSrc.includes("like_off.svg")) {
            img.attr("src", "${pageContext.request.contextPath}/resources/user/img/icon/like_on.svg");
        } else {
            img.attr("src", "${pageContext.request.contextPath}/resources/user/img/icon/like_off.svg");
        }
    });
});

$(".mo_drug_cart").click(function(){
    $(".mo_notice_popup_back").show();
});
$(".mo_notice_popup_btn").click(function(){
    $(".mo_notice_popup_back").hide();
});
</script>
</html>