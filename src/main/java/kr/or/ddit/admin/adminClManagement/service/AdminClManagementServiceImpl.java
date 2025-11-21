package kr.or.ddit.admin.adminClManagement.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminClManagement.mapper.IAdminClManagementMapper;
import kr.or.ddit.vo.ClManagementVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class AdminClManagementServiceImpl implements IAdminClManagementService {

	@Autowired
	private IAdminClManagementMapper mapper;
	
	// 건강기능식품 
	@Override
	public ClManagementVO selectPrductSList(ClManagementVO clManagementVO) {
		
		List<String>sclasNm = mapper.selectHtfsSList(clManagementVO);
		List<String>mlsfcNm = mapper.selectHtfsMList(clManagementVO);
		List<String>sclasNo = mapper.selectSclasNoList(clManagementVO);
		
		clManagementVO.setSclasNm(sclasNm);
		clManagementVO.setMlsfcNm(mlsfcNm);
		clManagementVO.setSclasNo(sclasNo);
		
		
		log.info("clManagementVO : " + clManagementVO);
		
		return clManagementVO;
	}

	// 분류관리에서 소분류 번호로 소분류 삭제하기
	@Override
	@Transactional
	public ServiceResult deleteSclasDel(String[] sclasDelList) {
		ServiceResult result = null;
		
		int cnt = 0;
		int resultCnt = 0;
		for(String sclasNo : sclasDelList) {
			cnt = mapper.deleteSclasDel(sclasNo);
			resultCnt++;
		}
		
		if(resultCnt >= cnt) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}
	
	// 분류관리에서 소분류 이름으로 소분류 추가하기
	@Override
	@Transactional
	public ServiceResult insertSclasAdd(ClManagementVO clManagementVO) {
		ServiceResult result = null;
				
		int cnt = mapper.insertSclasAdd(clManagementVO);
		
		if(cnt > 0) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	@Override
	@Transactional
	public ServiceResult insertMlsfcAdd(ClManagementVO clManagementVO) {
		ServiceResult result = null;
		
		clManagementVO.setSclasAddNm("기본");
		
		int cnt = mapper.insertMlsfcAdd(clManagementVO);
		int cnt2 = mapper.insertSclasAdd(clManagementVO);
		int resultCnt = cnt + cnt2;
		
		if(resultCnt > 1) {
			result = ServiceResult.OK;
		}
		
		return result;
	}

}
