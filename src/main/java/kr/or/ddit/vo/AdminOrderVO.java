package kr.or.ddit.vo;

import java.util.List;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class AdminOrderVO {
	
	private int userOrderNo;							// 주문번호
	private int userNo;									// 주문자 번호
	private String userNm;								// 주문자이름
	private String userMbtlnum;							// 주문자 휴대번호
	private String userEmail;							// 주문자 이메일
	private String userAdres;						// 주문자 주소
	private String prductNm;							// 제품이름
	private int userOrderQy;							// 주문 총 수량
	private String userSetleMthd;						// 결제방식
	private int orderAmount;							// 총 판매금액
	private int profit;									// 영업 이익
	private String userOrderDt;							// 주문일시
	private String dlvyRequstMatter;					// 배송요청사항
	private String userDlvyInvcNo;						// 배송송장번호
	private String userOrderSttus;						// 주문상태
	private String rtngudSttus;							// 반품상태
	private RtngudVO rtngudVO;							// 반품정보 VO
	private UserOrderCanclDtlsVO userOrderCanclDtlsVO;  // 주문취소 정보 VO
	private List<OrderDataVO> orderDataVOList;			// 제품 주문 내용 리스트
	
}
