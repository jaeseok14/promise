package kr.or.ddit.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class InvntryVO {
	private int lotNo; /* 로트 번호  */
	private int wrhousngNo; /* 입고 ID */
	private int cstdyMth; /* 1,2,3 */
	private String invntryUseTmlmtDe; /* 유통기한 일시 */
	private int invntryQy; /* 재고 수량 */
	private String prductNo; /* 제품 번호 */
	private int sectorSn; /* 섹터 순번 */
	
	private String wrhousngDt; /* 입고 일시 */
	private int wrhousNo; /* 창고번호 */
	private String wrhousNm; /* 창고명 */
	private int allocQy; /* 출고 자동 배정 수량 */
}
