package kr.or.ddit.pharmacist.pharmOrderingManager.vo;

import java.util.List;

import kr.or.ddit.vo.BcncSetleDetailVO;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class PharmOrderingManagerVO {
	
	
	/**
	 * 발주번호
	 */
	private int bcncOrderNo;
	/**
	 * 제품이름
	 */
	private String prductNm;
	/**
	 * 총 발주 수량
	 */
	private int totalQty;
	/**
	 * 첫번째 결제 방식
	 */
	private String bcncSetleMthdFirst;
	/**
	 * 두번째 결제 방식
	 */
	private String bcncSetleMthdSecond;
	/**
	 * 첫번째 결제 방식 금액
	 */
	private int setlePcFirst;
	/**
	 * 두번째 결제 방식 금액
	 */
	private int setlePcSecond;
	/**
	 * 발주 신청 일자
	 */
	private String bcncOrderDt;
	/**
	 * 발주 상태
	 */
	private String bcncOrderSttus;
	/**
	 * 배송상태
	 */
	private String dlvySttus;
	
	/**
	 * 발주상세 리스트
	 */
	private List<PharmOrderingDetailVO> detailList;
	
	/**
	 * 발주 취소 제목
	 */
	private String bcncCanclResnSj;
	
	/**
	 * 발주 취소 내용
	 */
	private String bcncCanclResn;
	
	/**
	 * 결제 내용
	 */
	private List<BcncSetleDetailVO> bcncSetleDetailList;
	
	/**
	 * 자동발주 시작일
	 */
	private String atmcOrderBeginDe;
}
