package kr.or.ddit.vo;

import java.util.Date;
import java.util.List;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class BcncSetleVO {
	private int bcncSetleNo; /* 결제번호 */
	private int bcncSetleTotamt; /* 결제총액 */
	private Date bcncRegistSetleDt; /* 결제등록일시 */
	private String bcncSetleSttus; /* 결제상태 : 미결제/결제중/결제완료 */
	private int bcncOrderNo; /* 발주번호 */
	private int bcncNo; /* 거래처번호 */
	
	private List<BcncSetleDetailVO> bcncSetleDetailList; /* 거래처 결제 상세 VO 목록 */
}
