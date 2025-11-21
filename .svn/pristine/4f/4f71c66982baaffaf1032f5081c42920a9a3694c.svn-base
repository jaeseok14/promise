package kr.or.ddit.pharmacist.pharmChat.vo;

import java.util.List;
import lombok.Data;

@Data
public class MessagePageVO {
  private long total;
  private int page;
  private int size;
  private List<MessageListItemVO> items;

  public MessagePageVO(long total, int page, int size, List<MessageListItemVO> items) {
    this.total = total;
    this.page = page;
    this.size = size;
    this.items = items;
  }
}
