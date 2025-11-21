package kr.or.ddit.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class AtpnVO {

	private String prductNm;		// 의약품 이름
	private String trgetPrdlstSn;   // 대상 의약품 일련번호
	private String atpnTyNm;		// 금기 타입 이름
}
