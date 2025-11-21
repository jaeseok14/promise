package kr.or.ddit.vo;

import java.util.List;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class DrugCheckVO {
	
	private UsjntTabooVO usjntTabooVO;		// 병용금기 VO
	private List<AtpnVO> atpnVOList;		// 주의사항 VO
}
