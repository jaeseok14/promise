package kr.or.ddit.vo;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class UserIntrcSearchHistVO {
	
	 private int userIntrcSearchHistNo;	// 상호작용 검색이력 번호
	 private int userNo;					// 사용자 번호
	 private String searchHistFirst;		// 검색1번
	 private String searchHistSecond;		// 검색2번
	 private String searchHistDe;			// 검색일자
	 private String prductNm1;				// 해당하는 검색1번 이름
	 private String prductNm2;				// 해당하는 검색2번 이름
}
