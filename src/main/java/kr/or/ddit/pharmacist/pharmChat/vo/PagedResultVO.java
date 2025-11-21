package kr.or.ddit.pharmacist.pharmChat.vo;

import java.util.Collections;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class PagedResultVO<T> {
  private List<T> items;
  private int page;
  private int size;
  private long totalCount;
  private int totalPages;

  public static <T> PagedResultVO<T> empty(int page, int size) {
    return new PagedResultVO<>(Collections.emptyList(), page, size, 0L, 0);
  }
}
