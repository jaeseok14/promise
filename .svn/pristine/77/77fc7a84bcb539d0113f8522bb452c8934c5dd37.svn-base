package kr.or.ddit.pharmacist.pharmacistNotice.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.pharmacist.pharmacistNotice.mapper.IPharmacistNoticeMapper;
import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PaginationInfoVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class PharmacistNoticeServiceImpl implements IPharmacistNoticeService {
	
	@Autowired
	private IPharmacistNoticeMapper iPharmacistNoticeMapper;

	@Override
	public PaginationInfoVO<BoardVO> selectNoticeData(int currentPage) {
		
		PaginationInfoVO<BoardVO> paInfoVO = new PaginationInfoVO<>();
		paInfoVO.setCurrentPage(currentPage);
		
		int totalRecord = iPharmacistNoticeMapper.selectNoticeTotalRecord();
		paInfoVO.setTotalRecord(totalRecord);
		
		List<BoardVO> boardVOList = iPharmacistNoticeMapper.selectNoticeData(paInfoVO);
		paInfoVO.setDataList(boardVOList);
	
		return paInfoVO;
	}

	@Override
	public BoardVO selectNoticeDetailData(int bbsNo) {
		
		return iPharmacistNoticeMapper.selectNoticeDetailData(bbsNo);
	}
}
