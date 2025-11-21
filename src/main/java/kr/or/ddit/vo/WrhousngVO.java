package kr.or.ddit.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class WrhousngVO {
	private int wrhousngNo; /* 입고ID */
	private String wrhousngDt; /* 입고 일시 */
	private String wrhousngSttus; /* 입고상태 대기/확정 등 */
	private int userNo; /* 어떤 직원이 창고에 입고를 했는지 */
	private String prductNo; /* 제품 번호 */
	
	private String prductNm; /* 제품명 */
}
