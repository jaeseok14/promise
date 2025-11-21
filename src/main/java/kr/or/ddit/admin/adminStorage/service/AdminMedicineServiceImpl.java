package kr.or.ddit.admin.adminStorage.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminStorage.mapper.IAdminMedicineMapper;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.InvntryVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.StorageMdcinVO;
import kr.or.ddit.vo.WrhousngVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class AdminMedicineServiceImpl implements IAdminMedicineService{
	
	@Autowired
	private IAdminMedicineMapper medicineMapper;
	
	@Override
	public PaginationInfoVO<StorageMdcinVO> getMedicinePagingVO(ParamMap paramMap) {
		log.info("getMedicinePagingVO()실행!");
		String searchType = paramMap.getString("stype");
		String searchWord = paramMap.getString("sword");
		int page = paramMap.getInteger("page");
		
		int sectorSn = paramMap.getInteger("sectorSn");
		PaginationInfoVO<StorageMdcinVO> pagingVO = new PaginationInfoVO<>();

		if(!searchWord.isBlank()) {
			pagingVO.setSearchType(searchType);
			pagingVO.setSearchWord(searchWord);
		}
		pagingVO.setCurrentPage(page);
		paramMap.put("pagination", pagingVO);
		int totalRecord = medicineMapper.getMedicineCount(paramMap);
		pagingVO.setTotalRecord(totalRecord);
		
		List<StorageMdcinVO> dataList = medicineMapper.getMedicineList(paramMap);
		pagingVO.setDataList(dataList);
		
		return pagingVO;
	}

	@Override
	public List<WrhousngVO> getWrhousngMdcinList(String prductNm) {
		return medicineMapper.getWrhousngMdcinList(prductNm);
	}

	@Override
	public ServiceResult addInvntry(InvntryVO invntryVO) {
		ServiceResult result = ServiceResult.FAILED;
		
		int status = medicineMapper.addInvntry(invntryVO);
		
		if(status>0) {
			result = ServiceResult.OK;
		}
		
		return result;
	}

	@Override
	public List<WrhousngVO> getWrhousngVOList(ParamMap paramMap) {
		return medicineMapper.getWrhousngVOList(paramMap);
	}

	@Override
	public List<InvntryVO> getInvntryList(ParamMap paramMap) {
		return medicineMapper.getInvntryList(paramMap);
	}

	@Override
	public ServiceResult delInvntry(InvntryVO invntryVO) {
		ServiceResult result = ServiceResult.FAILED;
		
		int status = medicineMapper.delInvntry(invntryVO);
		
		if(status>0) {
			result = ServiceResult.OK;
		}
		return result;
	}

	@Override
	public ServiceResult updInvntry(InvntryVO invntryVO) {
		ServiceResult result = ServiceResult.FAILED;
		
		int status = medicineMapper.updInvntry(invntryVO);
		
		if(status>0) {
			result = ServiceResult.OK;
		}
		return result;
	}

}
