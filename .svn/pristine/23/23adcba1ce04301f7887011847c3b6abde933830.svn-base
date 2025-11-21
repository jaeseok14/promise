package kr.or.ddit.pharmacist.pharmOrdering.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.exception.InsertFailedException;
import kr.or.ddit.exception.InvalidPaymentException;
import kr.or.ddit.exception.NoDataFoundException;
import kr.or.ddit.pharmacist.pharmOrdering.mapper.IPharmOrderingMapper;
import kr.or.ddit.vo.AtmcOrderVO;
import kr.or.ddit.vo.BcncOrderDetailVO;
import kr.or.ddit.vo.BcncOrderVO;
import kr.or.ddit.vo.BcncPointDtlsVO;
import kr.or.ddit.vo.BcncSetleDetailVO;
import kr.or.ddit.vo.BcncSetleVO;
import kr.or.ddit.vo.BcncVO;
import kr.or.ddit.vo.PrductVO;
import kr.or.ddit.vo.UnclamtHistVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Transactional(propagation = Propagation.REQUIRED)
@Service
public class PharmOrderingServiceImpl implements IPharmOrderingService {

	@Autowired
	private IPharmOrderingMapper iPharmOrderingMapper;

	public List<PrductVO> getPrductList(String prductNm) {
		// 파라미터 조회
		// 로직 처리
		// 결과 반환
		return iPharmOrderingMapper.getPrductList(prductNm);
	}

	@Transactional(rollbackFor = Exception.class)
	@Override
	public Map<String, Object> insertOrdering(BcncOrderVO bcncOrderVO) {
		Map<String, Object> result = new HashMap<>();
		try {
			// 파라미터 조회
			String atmcOrderBeginDe = bcncOrderVO.getAtmcOrderBeginDe();
			List<BcncOrderDetailVO> bcncOrderDetailList = bcncOrderVO.getBcncOrderDetailList();
			BcncSetleVO bcncSetleVO = bcncOrderVO.getBcncSetleVO();
			List<BcncSetleDetailVO> bcncSetleDetailList = bcncSetleVO.getBcncSetleDetailList();
			int bcncNo = bcncOrderVO.getBcncNo();
			int setleTotamt = bcncOrderVO.getSetleTotamt();

			// 로직 처리
			// 자동발주 insert
			if (!StringUtils.isBlank(atmcOrderBeginDe)) {	// atmcOrderBeginDe 값을 가지면
				// 파라미터 조회
				AtmcOrderVO atmcOrderVO = new AtmcOrderVO();
				atmcOrderVO.setAtmcOrderBeginDe(atmcOrderBeginDe);
				atmcOrderVO.setBcncNo(bcncNo);
				// 로직 처리
				int atmcOrderStatus = iPharmOrderingMapper.insertAtmcOrder(atmcOrderVO);
				// 예외 처리
				if (atmcOrderStatus == 0) {
					throw new InsertFailedException("자동발주 insert 실패: 영향받은 행 0");
				}
				// 결과 반환
				// 자동발주 insert 결과로 자동발주번호 받아와 발주 insert에 사용
				int atmcOrderNo = atmcOrderVO.getAtmcOrderNo();
				bcncOrderVO.setAtmcOrderNo(atmcOrderNo);
			}
			// 발주 insert
			// 파라미터 조회
			// 로직 처리
			// 예외 처리
			if(StringUtils.isBlank(atmcOrderBeginDe)) {		// atmcOrderBeginDe 값을 갖지 않으면
				int orderStatus = iPharmOrderingMapper.insertSingleBcncOrder(bcncOrderVO);
				if (orderStatus == 0) {
					throw new InsertFailedException("단건발주관리 insert 실패: 영향받은 행 0");
				}
			} else {										// atmcOrderBeginDe 값을 가지면
				int orderStatus = iPharmOrderingMapper.insertScheduledBcncOrder(bcncOrderVO);
				if (orderStatus == 0) {
					throw new InsertFailedException("자동발주관리 insert 실패: 영향받은 행 0");
				}
			}
			// 결과 반환
			// 발주 insert selectKey로 발주번호 받아와 다음 insert들에 사용
			int bcncOrderNo = bcncOrderVO.getBcncOrderNo();

			// 발주상세 insert
			for (BcncOrderDetailVO bcncOrderDetailVO : bcncOrderDetailList) {
				// 파라미터 조회
				bcncOrderDetailVO.setBcncOrderNo(bcncOrderNo);
				// 로직 처리
				int orderDetailStatus = iPharmOrderingMapper.insertBcncOrderDetail(bcncOrderDetailVO);
				// 예외 처리
				if (orderDetailStatus == 0) {
					throw new InsertFailedException("발주상세관리 insert 실패: 영향받은 행 0");
				}
				// 결과 반환
			}

			// 거래처 결제관리 insert
			// 파라미터 조회
			bcncSetleVO.setBcncOrderNo(bcncOrderNo);
			// 로직 처리
			int setleStatus = iPharmOrderingMapper.insertBcncSetle(bcncSetleVO);
			// 예외 처리
			if (setleStatus == 0) {
				throw new InsertFailedException("거래처 결제관리 insert 실패: 영향받은 행 0");
			}
			// 결과 반환
			// 결제번호 받아와 결제 상세 insert에 사용
			int bcncSetleNo = bcncSetleVO.getBcncSetleNo();

			int unclamtChangeAmount = 0; // 미수금 이력 insert에 사용
			// 거래처 결제 상세 insert
			for (BcncSetleDetailVO bcncSetleDetailVO : bcncSetleDetailList) {
				// 파라미터 조회
				bcncSetleDetailVO.setBcncSetleNo(bcncSetleNo);
				// 로직 처리
				// 예외 처리
				int setleDetailStatus = iPharmOrderingMapper.insertBcncSetleDetail(bcncSetleDetailVO);
				if (setleDetailStatus == 0) {
					throw new InsertFailedException("거래처 결제 상세 insert 실패: 영향받은 행 0");
				}
				// 결과 반환
				String bcncSetleMthd = bcncSetleDetailVO.getBcncSetleMthd();
				int setlePc = bcncSetleDetailVO.getSetlePc();
				if (bcncSetleMthd.equals("후불결제")) {
					unclamtChangeAmount = setlePc;
				}
//				if (unclamtChangeAmount < 0) {
//					throw new InvalidPaymentException("결제금액의 합계가 결제 총액보다 많을 수 없습니다.");
//				}
				// 포인트 사용내역이 존재하면
				if (bcncSetleMthd.equals("포인트결제")) {
					// 거래처 포인트 내역 insert
					// 파라미터 조회
					BcncPointDtlsVO bcncPointDtlsVO = new BcncPointDtlsVO();
					bcncPointDtlsVO.setBcncChangePoint(setlePc);
					bcncPointDtlsVO.setBcncNo(bcncNo);
					bcncPointDtlsVO.setBcncOrderNo(bcncOrderNo);
					// 로직 처리(포인트 이력 기록)
					// 예외 처리
					int pointStatus = iPharmOrderingMapper.insertBcncPointDtls(bcncPointDtlsVO);
					if (pointStatus == 0) {
						throw new InsertFailedException("거래처 포인트 내역 insert 실패: 영향받은 행 0");
					}
					// 거래처 보유 포인트 조회
					Integer integerBcncPoint = iPharmOrderingMapper.selectBcncPoint(bcncNo);
					int bcncPoint = integerBcncPoint != null ? integerBcncPoint.intValue() : 0;
					// 포인트 수정 후 거래처 업데이트
					int updatedPoint = bcncPoint - setlePc;
					if(updatedPoint < 0) {
						throw new InvalidPaymentException("포인트 보유량보다 많은 포인트를 사용할 수 없습니다.");
					}
					BcncVO bcncVO = new BcncVO();
					bcncVO.setBcncNo(bcncNo);
					bcncVO.setBcncPoint(updatedPoint);
					
					int updateStatus = iPharmOrderingMapper.updateBcncPoint(bcncVO);
					if (updateStatus == 0) {
						throw new NoDataFoundException("거래처 포인트 update 실패: 영향받은 행 0");
					}
					// 결과 반환
				}

			}
			// 미결제 금액이 존재하면
			if (bcncOrderVO.getSetleSttus().equals("미결제")) {
				// 미수금 이력 insert
				// 파라미터 조회
				UnclamtHistVO unclamtHistVO = new UnclamtHistVO();
				unclamtHistVO.setUnclamtChangeAmount(unclamtChangeAmount);
				unclamtHistVO.setBcncNo(bcncNo);
				unclamtHistVO.setBcncOrderNo(bcncOrderNo);
				// 로직 처리
				int unclamtHistStatus = iPharmOrderingMapper.insertUnclamtHist(unclamtHistVO);
				// 예외 처리
				if (unclamtHistStatus == 0) {
					throw new InsertFailedException("미수금 이력 insert 실패: 영향받은 행 0");
				}
				// 로직 처리
				Integer integerBcncUnclamt = iPharmOrderingMapper.getBcncUnclamt(bcncNo);
				int bcncUnclamt = integerBcncUnclamt != null ? integerBcncUnclamt.intValue() : 0;
				// 포인트 수정 후 거래처 업데이트
				int updatedBcncUnclamt = bcncUnclamt + unclamtChangeAmount;
				int bcncUnclamtStatus = iPharmOrderingMapper.updateBcncUnclamt(Map.of("bcncNo",bcncNo,"updatedBcncUnclamt",updatedBcncUnclamt));
				// 예외 처리
				if (bcncUnclamtStatus == 0) {
					throw new InsertFailedException("미수금 이력 insert 실패: 영향받은 행 0");
				}
				// 결과 반환
			}
			// 결과 반환
			result.put("status", "success");
			result.put("bcncOrderNo",bcncOrderNo);
			result.put("message", "발주 신청이 완료되었습니다!");
		} catch (RuntimeException e) {
			log.error(e.getMessage(), e);
			throw e;
		}
		return result;
	}

}
