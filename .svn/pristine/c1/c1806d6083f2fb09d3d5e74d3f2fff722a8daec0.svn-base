package kr.or.ddit.user.userDrugSearch.service;


import java.util.List;

import org.springframework.stereotype.Service;

import kr.or.ddit.vo.PrductVO;

@Service
public interface IUserDrugSearchService {
 List<PrductVO> search(String q, String field, Integer userNo);
 int insertUserSearchHist(int userNo, String prductNo);
 int deleteUserSearchHist(int userNo, String prductNo);

 List<PrductVO> selectUserBookmarks(int userNo);
}


