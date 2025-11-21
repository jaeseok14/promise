package kr.or.ddit.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class AtmcOrderVO {
	private int atmcOrderNo; /* 자동발주번호 */
	private String atmcOrderYn; /* 자동발주 사용 여부 */
	private int bcncNo; /* 거래처번호 */
	private int atmcOrderQy; /* 수량 */
	private String atmcOrderDt; /* 자동발주 신청일 */
	private String atmcOrderBeginDe; /* 자동발주 시작일 */
}
