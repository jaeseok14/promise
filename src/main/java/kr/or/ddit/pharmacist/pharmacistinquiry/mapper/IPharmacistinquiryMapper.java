package kr.or.ddit.pharmacist.pharmacistinquiry.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.pharmacist.pharmacistinquiry.vo.PharmacistinquiryVO;
import kr.or.ddit.vo.PaginationInfoVO;

@Mapper
public interface IPharmacistinquiryMapper {
    int selectTotalRecord(PaginationInfoVO<PharmacistinquiryVO> paging);

    List<PharmacistinquiryVO> selectInquiryList(PaginationInfoVO<PharmacistinquiryVO> paging);

	public void insertBoard(PharmacistinquiryVO inquiryVO);

	public void insertFileBoard(PharmacistinquiryVO inquiryVO);

	public PharmacistinquiryVO detail(int bbsNo);

}
