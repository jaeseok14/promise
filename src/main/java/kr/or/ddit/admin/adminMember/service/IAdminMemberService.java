package kr.or.ddit.admin.adminMember.service;

import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;

import kr.or.ddit.vo.MemberVO;
import kr.or.ddit.vo.MemberVO.PointDtl;
@Service
public interface IAdminMemberService {
	 List<MemberVO> selectMemberList(Map<String,Object> params);
	 int countMemberList(Map<String,Object> params);
	 MemberVO selectMemberByNo(int userNo);
	 Map<String,Integer> countByUserTy();
	 MemberVO getPharmDetailByUserNo(int userNo);
	 List<MemberVO> getCategoriesForBcnc(int bcncNo);
	 void saveBcncCategories(int bcncNo, List<Integer> ctgryNos);
	 void savePharm(MemberVO vo);
	 void saveUser(MemberVO vo);
	 MemberVO getAdminDetailByUserNo(int userNo);            
	 List<Map<String, Object>> selectDeptAll();     
	 void updateAdmin(MemberVO vo);
	 void upsertBsnTimeBatch(int bcncNo, List<MemberVO> times);
	 List<MemberVO> getBsnTimes(int bcncNo);
	 void retireAdmin(int userNo, String retireDe);
	 void createAdmin(MemberVO vo);
	List<PointDtl> getPointDtls(int bcncNo, int page, int size);
	int countPointDtls(int bcncNo);
}

