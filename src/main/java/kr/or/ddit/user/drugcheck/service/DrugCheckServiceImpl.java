package kr.or.ddit.user.drugcheck.service;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.user.drugcheck.mapper.IDrugCheckMapper;
import kr.or.ddit.vo.AtpnVO;
import kr.or.ddit.vo.DrugCheckVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.UserIntrcSearchHistVO;
import kr.or.ddit.vo.UsjntTabooVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
@Transactional
public class DrugCheckServiceImpl implements IDrugCheckService {
	
	@Autowired
	private IDrugCheckMapper iDrugCheckMapper;

	// 약품 상호작용 의약품 검색 리스트 가져오기
	@Override
	public List<PrductVO> selectDrugList(String searchWord) {
		
		return iDrugCheckMapper.selectDrugList(searchWord);
	}

	// 의약품 상호작용 검사
	@Override
	public DrugCheckVO drugCheckCompare(Map<String, String> drugCheck) {
		
		DrugCheckVO drugCheckVO = new DrugCheckVO();
		UsjntTabooVO usjntTabooVO = iDrugCheckMapper.selectUsjntTaboo(drugCheck);
		List<AtpnVO> atpnVOList = iDrugCheckMapper.selectAtpn(drugCheck);
		
		drugCheckVO.setUsjntTabooVO(usjntTabooVO);
		drugCheckVO.setAtpnVOList(atpnVOList);
		
		return drugCheckVO;
	}

	// 회원일 경우에 상호작용 검색 이력 저장
	@Override
	public ServiceResult insertDrugCheckHist(Map<String, Object> drugCheckHistVO) {
		ServiceResult result = null;
		
		LocalDate now = LocalDate.now();
		String nowDate = (now.format(DateTimeFormatter.ofPattern("YYYYMMdd"))).toString();
		
		drugCheckHistVO.put("nowDate", nowDate);
		
		int cnt = iDrugCheckMapper.insertDrugCheckHist(drugCheckHistVO);
		
		if(cnt > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	// 사용자의 상호작용 검색 이력 가져오기
	@Override
	public List<UserIntrcSearchHistVO> selectDrugCheckHistList(int userNo) {
		
		List<UserIntrcSearchHistVO> userIntrcSearchHistVOList = iDrugCheckMapper.selectDrugCheckHistList(userNo);
		Map<String, String> data = new HashMap<>();
		for(int i=0; i<userIntrcSearchHistVOList.size(); i++) {
			String prductNo1 = userIntrcSearchHistVOList.get(i).getSearchHistFirst();
			String prductNo2 = userIntrcSearchHistVOList.get(i).getSearchHistSecond();
			data.put("prductNo1", prductNo1);
			data.put("prductNo2", prductNo2);
			
			data = iDrugCheckMapper.selectDrugName(data);
			
			log.info("data : " + data);
			log.info("data1 : " + data.get("PRDUCTNM1"));
			log.info("data2 : " + data.get("PRDUCTNM2"));
			userIntrcSearchHistVOList.get(i).setPrductNm1(data.get("PRDUCTNM1"));
			userIntrcSearchHistVOList.get(i).setPrductNm2(data.get("PRDUCTNM2"));
		}
		
		return userIntrcSearchHistVOList;
	}

	// 상호작용 검사 이력 번호를 기반으로 이력에 대한 데이터 가져오기
	@Override
	public UserIntrcSearchHistVO selectDrugCheckData(int userIntrcSearchHistNo) {
		
		UserIntrcSearchHistVO userIntrcSearchHistVO = iDrugCheckMapper.selectDrugCheckData(userIntrcSearchHistNo);
		
		Map<String, String> data = new HashMap<>();
		data.put("prductNo1", userIntrcSearchHistVO.getSearchHistFirst());
		data.put("prductNo2", userIntrcSearchHistVO.getSearchHistSecond());
		
		data = iDrugCheckMapper.selectDrugName(data);
		
		userIntrcSearchHistVO.setPrductNm1(data.get("PRDUCTNM1"));
		userIntrcSearchHistVO.setPrductNm2(data.get("PRDUCTNM2"));
		
		log.info("userIntrcSearchHistVO : " + userIntrcSearchHistVO);
		return userIntrcSearchHistVO;
	}


}
