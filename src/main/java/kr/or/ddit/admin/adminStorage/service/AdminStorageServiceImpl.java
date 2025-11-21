package kr.or.ddit.admin.adminStorage.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminStorage.mapper.IAdminStorageMapper;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.util.ParamMap;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.SectorTyVO;
import kr.or.ddit.vo.SectorVO;
import kr.or.ddit.vo.WrhousVO;
import lombok.extern.slf4j.Slf4j;
@Slf4j
@Service
public class AdminStorageServiceImpl implements IAdminStorageService {

	@Autowired
	private IAdminStorageMapper storageMapper;

	@Override
	public PaginationInfoVO<WrhousVO> getStoragePagingVO(ParamMap paramMap) {
		log.info("getStoragePagingVO()실행!");
		// 클라이언트로부터 전달받은 정보 꺼내기
		String tabName = paramMap.getString("tabName");
		log.info("page에 저장된 것 : "+paramMap.get("page").toString());
		int page = paramMap.getInteger("page");
		String stype = paramMap.getString("stype");
		String sword = paramMap.getString("sword");
		if(sword.isBlank()) {
			log.info("현재 탭 : {}, 페이지 번호 : {}",tabName,page);
		} else {
			log.info("현재 탭 : {}, 페이지 번호 : {}, 검색 타입 : {}, 검색어 : {}",tabName,page,stype,sword);
		}
		
		// 검색 조건에 맞는 dataList 조회하여 pagingVO에 세팅 
		PaginationInfoVO<WrhousVO> pagingVO = new PaginationInfoVO<>(/*페이지 당 게시글 수, 페이지 블록 수*/);
		// 검색 조건 설정
		pagingVO.setTabName(tabName);	// 탭 이름
		pagingVO.setCurrentPage(page);	// 페이지 번호
		pagingVO.setSearchType(stype);	// 검색 타입
		pagingVO.setSearchWord(sword);	// 검색어
		// 검색 조건에 해당하는 dataList 조회
		int totalRecord = storageMapper.getStorageCount(pagingVO);
		pagingVO.setTotalRecord(totalRecord);
		log.info(pagingVO.toString());
		List<WrhousVO> dataList = storageMapper.getStorageList(pagingVO);
		pagingVO.setDataList(dataList);
		
		return pagingVO;
	}
	
	@Override
	public ServiceResult addStorage(WrhousVO storage) {
		log.info("addStorage()실행!");
		ServiceResult result = ServiceResult.FAILED;
		
//		log.info("storage : "+storage.toString());
		int status = storageMapper.addStorage(storage);
		
		if(status>0) {
			result = ServiceResult.OK;
		}
		return result;
	}

	@Override
	public WrhousVO getStorage(int wrhousNo) {
		log.info("getStorage()실행!");
		WrhousVO storage = storageMapper.getStorage(wrhousNo);
		return storage;
	}

	@Override
	public ServiceResult updStorage(WrhousVO storage) {
		log.info("updStorage()실행!");
		ServiceResult result = ServiceResult.FAILED;
		
		int status = storageMapper.updStorage(storage);
		
		if(status>0) {
			result = ServiceResult.OK;
		}
		return result;
	}

	@Override
	public ServiceResult delStorage(int wrhousNo) {
		log.info("delStorage()실행!");
		ServiceResult result = ServiceResult.FAILED;
		
		int status = storageMapper.delStorage(wrhousNo);
		
		if(status>0) {
			result = ServiceResult.OK;
		}
		return result;
	}

	@Override
	public List<SectorVO> getSectorList(int wrhousNo) {
		log.info("getSectorList()실행!");
		List<SectorVO> dataList = storageMapper.getSectorList(wrhousNo);
		return dataList;
	}

	@Override
	public List<SectorTyVO> getSectorTyList() {
		log.info("getSectorTyList()실행!");
		return storageMapper.getSectorTyList();
	}

	@Override
	public ServiceResult updSector(SectorVO sectorVO) {
		log.info("updSector()실행!");
		ServiceResult result = null;
		int status = 0;
		String sectorTyNo = sectorVO.getSectorTyNo();
		if(sectorTyNo != null && !sectorTyNo.isBlank()) {
			status = storageMapper.updSectorWithSectorTyNo(sectorVO);
		} else {
			status = storageMapper.updSectorWithoutSectorTyNo(sectorVO);
		}
		if(status > 0) {
			result = ServiceResult.OK;
		} else {
			result = ServiceResult.FAILED;
		}
		return result;
	}

	@Override
	public int addSector(SectorVO sectorVO) {
		log.info("addSector()실행!");
		int status = storageMapper.addSector(sectorVO);
		if( status > 0) {
			return sectorVO.getSectorSn();
		} else {
			return 0;
		}
	}

	@Override
	public ServiceResult adminDelSector(ParamMap paramMap) {
		log.info("adminDelSector()실행!");
		ServiceResult result = null;
		int sectorSn = paramMap.getInteger("sectorSn");
		int status = storageMapper.delSector(sectorSn);
		if(status > 0) {
			result = ServiceResult.OK;
		} else {
			result = ServiceResult.FAILED;
		}
		return result;
	}

	@Override
	public List<Member> getAdminList() {
		return storageMapper.getAdminList();
	}
}
