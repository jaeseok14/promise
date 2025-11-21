package kr.or.ddit.pharmacist.pharmacistNotice.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import kr.or.ddit.vo.BoardVO;
import kr.or.ddit.vo.PaginationInfoVO;

@Mapper
public interface IPharmacistNoticeMapper {

	public List<BoardVO> selectNoticeData(PaginationInfoVO<BoardVO> paInfoVO);

	public BoardVO selectNoticeDetailData(int bbsNo);

	public int selectNoticeTotalRecord();

}
