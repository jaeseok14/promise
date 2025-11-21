package kr.or.ddit.admin.adminFoodList.controller;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Collectors;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminFoodList.service.FoodService;
import kr.or.ddit.vo.AttachfileVO;
import kr.or.ddit.vo.FoodDetailVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PrdlstKwrdVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.SclasVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/admin")
public class FoodListController {

    @Autowired
    private FoodService foodService;
    
    // 건강기능식품 목록 페이지 조회
    @GetMapping("/foodList")
	public String noticeList(
		@RequestParam(name = "page", required = false, defaultValue = "1")int currentPage,
		@RequestParam(required =  false, defaultValue = "all")String searchType,
		@RequestParam(required = false)String searchWord,
	    @RequestParam(name = "sclasNo", required = false, defaultValue = "0") String sclasNo,
		Model model
			) {

    	
    	// 건강기능식품 목록 가져오기
		PaginationInfoVO<FoodDetailVO> paginationInfoVO = new PaginationInfoVO<>();
		
		// 검색 및 분류 선택 시, 단 전체를 선택하지 않고 다른 분류를 선택했을 때 해당
		if(sclasNo != null && Integer.parseInt(sclasNo) > 0) {
			paginationInfoVO.setSclasNo(sclasNo);
		}
		// 검색을 했을 때, 검색은 키워드를 입력했을 때
		if(StringUtils.isNotBlank(searchWord)) {
			paginationInfoVO.setSearchWord(searchWord);
			paginationInfoVO.setSearchType(searchType);
		
		model.addAttribute("searchWord", searchWord);
		model.addAttribute("searchType", searchType);
		}
		//현재 페이지 세팅
	  	paginationInfoVO.setCurrentPage(currentPage);
		
		//총 게시글 수 수 가져오기
	    int totalRecord = foodService.selectHtfsCount(paginationInfoVO);
	    paginationInfoVO.setTotalRecord(totalRecord);
	    
	    //데이터들을 dataList에 한 곳에 모아두고
	    List<FoodDetailVO> dataList = foodService.selectHtfsList(paginationInfoVO);
	    // 데이터들을 꺼내기
	    paginationInfoVO.setDataList(dataList);
	    model.addAttribute("paginationInfoVO", paginationInfoVO);
		
	    // ---------------------------------------------------------------------------------
		// 건강기능식품 목록은 해당 분류 카테고리 목록이 필요합니다.
		// 건강기능식품 분류 테이블(sclas)에서 분류 코드가 3인 목록을 가져온다.
		List<SclasVO> sclasList = foodService.selectSclasByThree();
		model.addAttribute("sclasList", sclasList);
		model.addAttribute("selectedSclasNo", sclasNo);
		
		model.addAttribute("activeMenu","food");
		return "admin/food/food_list";
	}
    
    
     //등록폼
    @GetMapping("/foodForm")
    public String prductForm(Model model) {
    	List<SclasVO> sclasList = foodService.selectSclasByThree();
		model.addAttribute("sclasList", sclasList);
		
		
		
		

    	return "admin/food/food_form";
    }
    
    //등록 폼
    @PostMapping("/foodList.do")
    public String insertPrduct(PrductVO prductVO, RedirectAttributes ra,
    							Model model) {
    	
    	
    	
    	String goPage = "";
    	// 건강기능식품 목록은 해당 분류 카테고리 목록이 필요합니다.
		// 건강기능식품 분류 테이블(sclas)에서 분류 코드가 3인 목록을 가져온다.
    	List<SclasVO> sclasList = foodService.selectSclasByThree();
		model.addAttribute("sclasList", sclasList);

		
		
    	ServiceResult result = foodService.insertNotice(prductVO);
    	

        if (result != null && result.equals(ServiceResult.OK)) {
            ra.addFlashAttribute("message", "등록 완료!");
            goPage =  "redirect:/admin/foodList";
        } else {
            ra.addFlashAttribute("message", "등록 실패, 다시 시도해주세요.");
            goPage = "redirect:/admin/food/detail/" + prductVO.getPrductNo();  // prductVO 문자열 X
        }
        
   

        return goPage;
    }
    


 
    
    @GetMapping("food/detail/{prductNo}")
    public String detail(@PathVariable("prductNo") String prductNo, RedirectAttributes ra, Model model) {


    	FoodDetailVO detailVO = foodService.getPrductByNo(prductNo);
    	      
        if (detailVO.getFileGroupNo() != null) {
            List<AttachfileVO> attachFiles = foodService.getAttachFilesByGroupNo(detailVO.getFileGroupNo());
            detailVO.setAttachFiles(attachFiles);
            
            
            // 첫 번째 이미지 경로를 fileSavePath에 세팅
            if (!attachFiles.isEmpty()) {
                detailVO.setFileSavePath(attachFiles.get(0).getFileSavePath());  // 필드명 확인 필요
            }
           
        } else {
            detailVO.setAttachFiles(Collections.emptyList());
            detailVO.setFileSavePath(null);
        }
        
        
        // 키워드 재생산
        String wd = "";
        List<PrdlstKwrdVO> kwrdList = detailVO.getPrdlstKwrdList();
        if(kwrdList != null && kwrdList.size() > 0) {
        	for(int i = 0; i < kwrdList.size(); i++) {
        		PrdlstKwrdVO kwrdVO = kwrdList.get(i);
        		String keyword = kwrdVO.getKwrdCn();
        		wd += keyword;
        		if(i < kwrdList.size()-1) {	// 0 1 2 < 3
        			wd += ",";
        		}
        	}
        	detailVO.setKwrdCn(wd);
        }
        	 
        // 선택된 타입 매핑 처리
        Set<String> selectedSclasCodes = Optional.ofNullable(detailVO.getSclasCodesSet())
                .orElse(Collections.emptySet());

        Map<String, String> sclasToTypeMap = Map.ofEntries(
            Map.entry("41", "면역력 증진"),
            Map.entry("42", "피로 회복"),
            Map.entry("43", "기억력 개선"),
            Map.entry("44", "눈 건강"),
            Map.entry("45", "피부 건강"),
            Map.entry("46", "장 건강"),
            Map.entry("47", "혈행 건강"),
            Map.entry("48", "뼈·관절 건강"),
            Map.entry("49", "여성 건강"),
            Map.entry("50", "남성 건강"),
            Map.entry("51", "체지방 감소")
        );

        Set<String> selectedTypes = selectedSclasCodes.stream()
            .filter(Objects::nonNull)
            .map(code -> sclasToTypeMap.getOrDefault(code, ""))
            .filter(type -> !type.isEmpty())
            .collect(Collectors.toSet());

        model.addAttribute("prduct", detailVO);
        model.addAttribute("selectedTypes", selectedTypes);
        
        

        return "admin/food/food_detail";
    }

    //수정
    @PostMapping("/food/update.do")
    public String updateProduct(FoodDetailVO foodDetailVO,
    		@RequestParam("selectedTypes")String selectedTypes,
    		 @RequestParam(value = "prductImages", required = false) MultipartFile[] prductImages,
                                Model model, 
                                RedirectAttributes ra) {
        String goPage = "";
        ServiceResult result = foodService.updatePrduct(foodDetailVO);
        


        if(result.equals(ServiceResult.OK)) {
            // 수정 성공 → 목록으로 이동
            ra.addFlashAttribute("message", "수정 완료!");
            goPage =  "redirect:/admin/foodList";
        } else {
            // 수정 실패 → 다시 상세 페이지로
            model.addAttribute("prduct", foodDetailVO);
            model.addAttribute("message", "수정 실패!");
            goPage = "admin/food/food_"
            		+ "detail";
        }
        


        return goPage;
    }

    // 삭제
    @PostMapping("/food/delete/{prductNo}")
    public String deleteProduct(@PathVariable("prductNo") String prductNo, 
                                RedirectAttributes ra) {
        String goPage = "";
        ServiceResult result = foodService.deleteProduct(prductNo);

        if(result.equals(ServiceResult.OK)) {
            // 삭제 성공 → 목록으로 이동
            ra.addFlashAttribute("message", "삭제 완료!");
            goPage = "redirect:/admin/foodList";
        } else {
            // 삭제 실패 → 다시 상세 페이지로
            ra.addFlashAttribute("message", "삭제 실패, 다시 시도해주세요.");
            goPage = "redirect:/admin/food/detail/" + prductNo;
        }

        return goPage;
    }
   
}

	
