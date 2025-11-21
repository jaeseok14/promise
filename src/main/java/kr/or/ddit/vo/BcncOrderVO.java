package kr.or.ddit.vo;

import java.util.Date;
import java.util.List;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class BcncOrderVO {
	private int bcncOrderNo; /* 발주번호 */
	private Date bcncOrderDt; /* 발주일시 */
	private String bcncOrderDtStr;
	private String bcncOrderSttus; /* 발주상태 : 입력/승인/ 반려/출하/마감 등 */
	private String bcncOrderRequstCn; /* 요청내용 */
	private int setleTotamt; /* 결제총액 */
	private String setleSttus; /* 미결제/결제완료 */
	private int bcncNo; /* 거래처번호 */
	private int atmcOrderNo; /* 자동발주번호 */
	private String bcncOrderRm; /* 비고 : 반려 사유 */
	
	private String atmcOrderBeginDe; /* 자동 발주 시작일 */
	private int unclamtChangeAmount; /* 미수금 변동액 : 발주별 미수금 금액*/
	private BcncVO bcncVO; /* 거래처 VO */
	
	private BcncSetleVO bcncSetleVO; /* 거래처 결제관리 VO */
	
	private BcncOrderCanclDtlsVO bcncOrderCanclDtlsVO; /* 발주취소내역 VO */
	
	private List<BcncOrderDetailVO> bcncOrderDetailList; /* 발주 상세 VO 목록 */
	
	
	private String bcncParmacstNm;
	private String bcncNm;
}
/*
bcncOrderVO = {
    bcncOrderNo: bcncOrderNo, // (int)발주번호
    bcncOrderDt: bcncOrderDt, // (Date)발주일시
    bcncOrderSttus: bcncOrderSttus, // (String)발주상태 : 입력/승인/ 반려/출하/마감 등
    bcncOrderRequstCn: bcncOrderRequstCn, // (String)요청내용
    setleTotamt: setleTotamt, // (int)결제총액
    setleSttus: setleSttus, // (String)미결제/결제완료
    bcncNo: bcncNo, // (int)거래처번호
    atmcOrderNo: atmcOrderNo, // (int)자동발주번호
    bcncOrderRm: bcncOrderRm, // (String)비고 : 반려 사유
    atmcOrderBeginDe: atmcOrderBeginDe, // (String)자동 발주 시작일
    
    bcncVO: {
	    bcncNm: bcncNm, // (String)거래처명
	    bcncParmacstNm: bcncParmacstNm, // (String)약사명
	    bcncTelno: bcncTelno, // (String)거래처 전화번호
	    bcncAdres: bcncAdres, // (String)주소
	    bcncDetailAdres: bcncDetailAdres, // (String)상세주소
	    bcncZipNo: bcncZipNo, // (String)우편번호
	    bcncSttus: bcncSttus, // (String)사용/중지 or 영업/폐업
	    bcncPoint: bcncPoint, // (int)포인트잔액 또는 잔고
	    bcncUnclamt: bcncUnclamt, // (int)미수금
	    userNo: userNo, // (int)사용자번호
	    bcncGradNo: bcncGradNo, // (int)등급번호

		member: {
		    userNm: userNm, // (String)
		    userMbtlnum: userMbtlnum, // (String)
		    userEmail: userEmail, // (String)
		},
    }, // (BcncVO)거래처 VO
    
    bcncSetleVO: {
	    bcncSetleNo: bcncSetleNo, // (int)결제번호
	    bcncSetleTotamt: bcncSetleTotamt, // (int)결제총액
	    bcncRegistSetleDt: bcncRegistSetleDt, // (Date)결제등록일시
	    bcncSetleSttus: bcncSetleSttus, // (String)결제상태 : 미결제/결제중/결제완료
	    bcncOrderNo: bcncOrderNo, // (int)발주번호
	    bcncNo: bcncNo, // (int)거래처번호
	    
	    bcncSetleDetailList: [
	    	{
			    bcncSetleDetailNo: bcncSetleDetailNo, // (int)상세번호
			    bcncSetleNo: bcncSetleNo, // (int)결제번호
			    bcncSetleMthd: bcncSetleMthd, // (String)결제방식 : 포인트결제/카드결제/간편결제
			    setlePc: setlePc, // (int)결제금액
			    bcncSetleDt: bcncSetleDt, // (Date)결제일시
	    	},
	    ], // (List<BcncSetleDetailVO>)거래처 결제 상세 VO 목록
	    
    }, // (BcncSetleVO)거래처 결제관리 VO
    
    bcncOrderCanclDtlsVO: {
	    bcncNo: bcncNo, // (int)거래처번호
	    bcncOrderNo: bcncOrderNo, // (int)발주번호
	    bcncCanclResnSj: bcncCanclResnSj, // (String)사유제목
	    bcncCanclResn: bcncCanclResn, // (String)사유
	    canclDt: canclDt, // (Date)취소일시
    }, // (BcncOrderCanclDtlsVO)발주취소내역 VO
    
    bcncOrderDetailList: [
    	{
		    bcncOrderQy: bcncOrderQy, // (int)발주수량
		    prdlstUntpc: prdlstUntpc, // (int)주문상품단가
		    prdlstSlePc: prdlstSlePc, // (int)판매가
		    prductNo: prductNo, // (String)제품번호
		    prductNm: prductNm, // (String)제품명
		    
		    prductVO: {
			    mdcinSn: mdcinSn, // (String)
		    }, // (PrductVO)제품 VO
    	},
    ], // (List<BcncOrderDetailVO>)발주 상세 VO 목록
}; 
 
*/