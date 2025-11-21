package kr.or.ddit.pharmacist.pharmChat.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data @NoArgsConstructor @AllArgsConstructor
public class ExistsLinkVO {
  private Long userNo;
  private Long roomNo;
}
