// UserDrugSearchServiceImpl.java
package kr.or.ddit.user.userDrugSearch.service;

import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.user.userDrugSearch.mapper.IUserDrugSearchMapper;
import kr.or.ddit.vo.PrductVO;
import lombok.extern.slf4j.Slf4j;
//UserDrugSearchServiceImpl.java
@Service
@Slf4j
public class UserDrugSearchServiceImpl implements IUserDrugSearchService {

 @Autowired
 private IUserDrugSearchMapper mapper;

 @Override
 public List<PrductVO> search(String q, String field, Integer userNo) {
     List<String> terms = (q == null || q.isBlank())
             ? Collections.emptyList()
             : Arrays.stream(q.split("[,\\s]+"))
                     .map(String::trim)
                     .filter(s -> !s.isEmpty())
                     .toList();

     String mode = (field == null) ? "all" : field.toLowerCase();
     if (!List.of("all","name","efcy","kwrd").contains(mode)) mode = "all";

     Map<String,Object> param = new HashMap<>();
     param.put("terms", terms);
     param.put("mode",  mode);
     param.put("userNo", userNo); // null 허용(비로그인)
     return mapper.searchMdcinProducts(param);
 }

 @Override
 public int insertUserSearchHist(int userNo, String prductNo) {
     Map<String,Object> p = Map.of("userNo", userNo, "prductNo", prductNo);
     return mapper.insertUserSearchHist(p);
 }

 @Override
 public int deleteUserSearchHist(int userNo, String prductNo) {
     Map<String,Object> p = Map.of("userNo", userNo, "prductNo", prductNo);
     return mapper.deleteUserSearchHist(p);
 }

 // ✅ [신규]
 @Override
 public List<PrductVO> selectUserBookmarks(int userNo) {
     return mapper.selectUserBookmarks(userNo);
 }
}
