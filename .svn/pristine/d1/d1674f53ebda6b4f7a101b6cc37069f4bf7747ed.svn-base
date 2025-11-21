package kr.or.ddit.pharmacist.pharmOrderingManager.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import jakarta.servlet.http.HttpServletRequest;
import kr.or.ddit.ServiceResult;
import kr.or.ddit.pharmacist.pharmOrderingManager.mapper.IPharmOrderingManagerMapper;
import kr.or.ddit.pharmacist.pharmOrderingManager.vo.PharmOrderingCancleVO;
import kr.or.ddit.pharmacist.pharmOrderingManager.vo.PharmOrderingDetailVO;
import kr.or.ddit.pharmacist.pharmOrderingManager.vo.PharmOrderingManagerVO;
import kr.or.ddit.vo.BcncSetleDetailVO;
import kr.or.ddit.vo.PaginationInfoVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
@Transactional
public class PharmOrderingManagerServiceImpl implements IPharmOrderingManagerService {

	@Autowired
	private IPharmOrderingManagerMapper iPharmOrderingManagerMapper;

	/**
	 * 사용자 번호를 이용하여 해당하는 발주에 대한 리스트 가져오기
	 */
	@Override
	public Map<String, Object> selectOrderingList(Map<String, Object> param, HttpServletRequest request) {
		
		// 페이징 최대 번호를 구하기 위한 총 갯수 구하기
		int totalRecord = iPharmOrderingManagerMapper.selectOrderingListTotalCount(param);
		PaginationInfoVO<PharmOrderingManagerVO> infoVO = (PaginationInfoVO<PharmOrderingManagerVO>) param.get("paInfoVO");
		log.debug("selectOrderingList => infoVO : {}", infoVO);
		infoVO.setTotalRecord(totalRecord);
		infoVO.setContextPath(request.getContextPath());	// 이미지를 보여주기 위해서 이미지 path경로 
		param.put("paInfoVO", infoVO);
		
		// 화면에 보여줄 목록 리스트 데이터
		List<PharmOrderingManagerVO> list  = iPharmOrderingManagerMapper.selectOrderingList(param);
		param.put("list", list);
		
		// 화면에 조건마다의 갯수를 보여주기 위한 데이터
		int total = iPharmOrderingManagerMapper.selectTotal(param);
		int order = iPharmOrderingManagerMapper.selectOrder(param);
		int check = iPharmOrderingManagerMapper.selectCheck(param);
		int back = iPharmOrderingManagerMapper.selectBack(param);
		int cancle = iPharmOrderingManagerMapper.selectCancle(param);
		param.put("total", total);
		param.put("order", order);
		param.put("check", check);
		param.put("back", back);
		param.put("cancle", cancle);
		
		return param;
	}

	/**
	 * 발주번호를 사용하여 발주 상세 정보 가져오기
	 */
	@Override
	public PharmOrderingManagerVO selectPharmOrderingDetailData(int bcncOrderNo) {
		
		PharmOrderingManagerVO pharmOrderingManagerVO = new PharmOrderingManagerVO();
		pharmOrderingManagerVO.setBcncOrderNo(bcncOrderNo);
		
		// 발주 상세 정보 가져오기
		List<PharmOrderingDetailVO> detailList = iPharmOrderingManagerMapper.selectPharmOrderingDetailVO(bcncOrderNo);
		pharmOrderingManagerVO.setDetailList(detailList);
		
		if("취소".equals(detailList.get(0).getBcncOrderSttus())) {
			// 발주 취소 정보 가져오기
			Map<String, String> cancleData = iPharmOrderingManagerMapper.selectCancleData(bcncOrderNo);
			log.debug("cancleData : " + cancleData);
			pharmOrderingManagerVO.setBcncCanclResnSj(cancleData.get("BCNCCANCLRESNSJ"));
			pharmOrderingManagerVO.setBcncCanclResn(cancleData.get("BCNCCANCLRESN"));
		}
		
		// 결제 정보 가져오기
		List<BcncSetleDetailVO> bcncSetleDetailList = iPharmOrderingManagerMapper.selectBcncSetleDetailVO(bcncOrderNo);
		
		// 자동발주 정보 가져오기
		if(detailList.get(0).getAtmcOrderNo() > 0) {
			String atmcOrderBeginDe = iPharmOrderingManagerMapper.selectAtmcOrderBeginDe(detailList.get(0).getAtmcOrderNo());
			pharmOrderingManagerVO.setAtmcOrderBeginDe(atmcOrderBeginDe);
		}
		
		pharmOrderingManagerVO.setBcncSetleDetailList(bcncSetleDetailList);
		
		return pharmOrderingManagerVO;
	}

	/**
	 * 발주번호를 사용하여 발주 취소하기
	 */
	@Override
	public ServiceResult updateOrderCancle(Map<String, Object> param) {
		ServiceResult result = null;
		
		int cnt1 = iPharmOrderingManagerMapper.updateOrderCancle(param);
		int cnt2 = iPharmOrderingManagerMapper.insertOrderCancle(param);
		
		// 발주를 취소한 상황에서 포인트 결제를 한 상태면 포인트 변동처리
		List<PharmOrderingCancleVO> pharmOrderingCancleList = iPharmOrderingManagerMapper.selectPharmOrderingCancleList(param);
		for(PharmOrderingCancleVO vo : pharmOrderingCancleList) {
			if ("포인트결제".equals(vo.getBcncSetleMthd())) {
				param.put("point", vo.getSetlePc());
				int check1 = iPharmOrderingManagerMapper.updateBcncPoint(param);
				int check2 = iPharmOrderingManagerMapper.insertPointHist(param);
				if((check1 + check2) > 1) {
					result = ServiceResult.OK;
				}else {
					result = ServiceResult.FAILED;
					return result;
				}
			}else if ("후불결제".equals(vo.getBcncSetleMthd())) {
					param.put("point", vo.getSetlePc());
					int check1 = iPharmOrderingManagerMapper.updateBcncUnclamt(param);
					int check2 = iPharmOrderingManagerMapper.insertUnclamtHist(param);
					if((check1 + check2) > 1) {
						result = ServiceResult.OK;
					}else {
						result = ServiceResult.FAILED;
						return result;
					}
			}
		}
		
		if((cnt1 + cnt2) > 1) {
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
	
		return result;
	}

	/**
	 * 사용자 번호로 발주관리 페이지 상단 정보 가져오기
	 */
	@Override
	public Map<String, Object> selectOrderTotal(int userNo) {
		
		Map<String, Object> result = new HashMap<>();
		
		int totalOrder = iPharmOrderingManagerMapper.selectTotalOrder(userNo);
		
		int totalNlving = iPharmOrderingManagerMapper.selectTotalNlving(userNo);
		
		int missPrice = iPharmOrderingManagerMapper.selectMissPrice(userNo);
		
		int totalPrice = iPharmOrderingManagerMapper.selectTotalPrice(userNo);
		
		result.put("totalOrder", totalOrder);
		result.put("totalNlving", totalNlving);
		result.put("missPrice", missPrice);
		result.put("totalPrice", totalPrice);
		
		return result;
	}
}
