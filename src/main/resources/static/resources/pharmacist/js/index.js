$(()=>{
	// 햄버거 버튼 클릭 시
	$(".hamb_btn").click(function(e){
	  e.stopPropagation();
	  $(this).toggleClass("is-open");
	  var opened = $(this).hasClass("is-open");
	  $(this).attr("aria-expanded", opened ? "true" : "false");

	  if(opened){
	    $(".mo_menu_wrap").fadeIn(150, function(){
	      $(this).addClass("open");
	    });
	  } else {
	    $(".mo_menu_wrap").removeClass("open");
	    setTimeout(function(){
	      $(".mo_menu_wrap").fadeOut(150);
	    }, 300); // 슬라이드 빠져나가는 시간 고려
	  }
	});

	// 바깥 영역 클릭 시 닫기
	$(document).on("click", function(e){
	  if($(e.target).closest(".mo_menu_inner, .hamb_btn").length === 0){
	    $(".hamb_btn").removeClass("is-open").attr("aria-expanded","false");
	    $(".mo_menu_wrap").removeClass("open");
	    setTimeout(function(){
	      $(".mo_menu_wrap").fadeOut(150);
	    }, 300);
	  }
	});


	        $(".alarm").click(function(){
	        $(".alarm_popup").slideToggle();
	    });

	  // 개별 삭제
	  $(document).on("click", ".alarm_popup_btn", function (e) {
	    e.stopPropagation();
	    var $popup = $(this).closest(".alarm_popup");
	    $(this).closest(".alarm_popup_con").slideUp(150, function () {
	      $(this).remove();
	      // 남은 알림이 없으면 팝업 닫기
	      if ($popup.find(".alarm_popup_contaienr .alarm_popup_con").length === 0) {
	        $popup.fadeOut(150, function(){ $(this).remove(); });
	      }
	    });
	  });

	  // 모두 삭제
	  $(document).on("click", ".alarm_popup_delete", function (e) {
	    e.stopPropagation();
	    var $popup = $(this).closest(".alarm_popup");
	    var $items = $popup.find(".alarm_popup_contaienr .alarm_popup_con");
	    if ($items.length === 0) {
	      $popup.fadeOut(150, function(){ $(this).remove(); });
	      return;
	    }
	    $items.slideUp(150, function () {
	      $(this).remove();
	      // 전부 제거 후 팝업 닫기
	      if ($popup.find(".alarm_popup_contaienr .alarm_popup_con").length === 0) {
	        $popup.fadeOut(150, function(){ $(this).remove(); });
	      }
	    });
	  });
})

