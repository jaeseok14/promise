package kr.or.ddit.pharmacist.pharmacistinquiry.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import kr.or.ddit.pharmacist.pharmHome.service.IPharmHomeService;
import kr.or.ddit.pharmacist.pharmacistinquiry.service.IPharmacistinquiryService;
import kr.or.ddit.pharmacist.pharmacistinquiry.vo.PharmacistinquiryVO;
import kr.or.ddit.vo.BcncVO;
import kr.or.ddit.vo.PaginationInfoVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/pharmacist")
public class PharmacistinquiryController {
	
	@Autowired
	private IPharmacistinquiryService service;
	
	@Autowired
	private IPharmHomeService pharmHomeService;
	
    @GetMapping("/inquiry")
    public String inquiryPage(Model model) {
    	BcncVO bcncVO = pharmHomeService.getBcncVO(
    			((kr.or.ddit.security.vo.CustomUser)
    					org.springframework.security.core.context.SecurityContextHolder
    					.getContext().getAuthentication().getPrincipal())
    			.getMember().getUserNo()
    			);
    	
        model.addAttribute("bcncVO", bcncVO);
		return "pharmacist/inquiry/inquiry";
    }

    @ResponseBody
    @GetMapping("/inquiryListData")
    public PaginationInfoVO<PharmacistinquiryVO> inquiryListData(
            @RequestParam(name = "currentPage", defaultValue = "1") int currentPage
    ) {
        PaginationInfoVO<PharmacistinquiryVO> paging = new PaginationInfoVO<>();
        paging.setCurrentPage(currentPage);     // startRow/endRow 계산

        int total = service.selectTotalRecord(paging);
        paging.setTotalRecord(total);           // totalPage 계산

        List<PharmacistinquiryVO> list = service.selectInquiryList(paging);
        paging.setDataList(list);

        return paging;
    }
    
	@GetMapping("/inquiryWrite") 
	public String inquiryWriteForm(Model model){
    	BcncVO bcncVO = pharmHomeService.getBcncVO(
    			((kr.or.ddit.security.vo.CustomUser)
    					org.springframework.security.core.context.SecurityContextHolder
    					.getContext().getAuthentication().getPrincipal())
    			.getMember().getUserNo()
    			);
    	
        model.addAttribute("bcncVO", bcncVO);
		return "pharmacist/inquiry/inquiry_write";
	}
	
	@PostMapping("/inquiryWrite") 
	public String inquiryWrite(PharmacistinquiryVO inquiryVO,RedirectAttributes ra){
		service.insert(inquiryVO);
		ra.addFlashAttribute("msg","등록되었습니다");
	    return "redirect:/pharmacist/inquiry"; 
	}
	
	@GetMapping("/inquiryView") 
	public String inquiryView(Model model,@RequestParam int bbsNo){
    	BcncVO bcncVO = pharmHomeService.getBcncVO(
    			((kr.or.ddit.security.vo.CustomUser)
    					org.springframework.security.core.context.SecurityContextHolder
    					.getContext().getAuthentication().getPrincipal())
    			.getMember().getUserNo()
    			);
    	
        model.addAttribute("bcncVO", bcncVO);
		PharmacistinquiryVO inquiryVO= service.detail(bbsNo);
		model.addAttribute("inquiryVO",inquiryVO);
		return "pharmacist/inquiry/inquiry_view";
	}
}
