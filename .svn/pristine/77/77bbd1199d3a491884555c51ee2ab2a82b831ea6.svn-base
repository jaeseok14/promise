package kr.or.ddit.pharmacist.pharmacistinquiry.service;

import java.util.List;

import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.pharmacist.pharmacistinquiry.vo.PharmacistinquiryVO;
import kr.or.ddit.vo.PaginationInfoVO;

public interface IPharmacistinquiryService {

	public void insert(PharmacistinquiryVO inquiryVO);
	
	public int selectTotalRecord(PaginationInfoVO<PharmacistinquiryVO> paging);

	public List<PharmacistinquiryVO> selectInquiryList(PaginationInfoVO<PharmacistinquiryVO> paging);

	public PharmacistinquiryVO detail(int bbsNo);
}
