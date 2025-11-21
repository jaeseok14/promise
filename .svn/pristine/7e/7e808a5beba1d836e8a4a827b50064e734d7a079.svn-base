package kr.or.ddit.admin.adminSingo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.admin.adminSingo.mapper.AdminSingoMapper;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.SingoVO;

@Service
public class SingoServiceImpl implements ISingoService{

	@Autowired
	private AdminSingoMapper adminSingoMapper;

	@Override
	public int selectSttmentCount(PaginationInfoVO<SingoVO> paginationInfoVO) {
		
		return adminSingoMapper.selectSttmentCount(paginationInfoVO);
	}

	@Override
	public List<SingoVO> selectSttmentList(PaginationInfoVO<SingoVO> paginationInfoVO) {
		
		return adminSingoMapper.selectSttmentList(paginationInfoVO);
	}

	@Override
	public List<SingoVO> selecteSingo() {
		
		return adminSingoMapper.selecteSingo();
	}

	@Override
	public List<String> selectPharmacyReasons() {
		
		return adminSingoMapper.selectPharmacyReasons();
	}

	@Override
	public List<String> selectReviewReasons() {

		return adminSingoMapper.selectReviewReasons();
	}
	
}
