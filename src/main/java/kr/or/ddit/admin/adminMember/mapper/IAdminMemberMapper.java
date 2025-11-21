package kr.or.ddit.admin.adminMember.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.vo.MemberVO;

@Mapper
public interface IAdminMemberMapper {

  // ===== 공통/목록 =====
  List<MemberVO> selectMemberList(Map<String,Object> params);
  List<MemberVO> selectPharmList(Map<String,Object> params);
  MemberVO selectMemberByNo(@Param("userNo") int userNo);
  List<Map<String,Object>> countByUserTy();

  
  int countMemberList(Map<String,Object> params);   
  int countPharmList(Map<String,Object> params);  
  int countAdminList(Map<String,Object> params);
  // ===== 약사 상세 =====
  MemberVO selectPharmDetailByUserNo(@Param("userNo") int userNo);
  int updateMemberForPharm(MemberVO vo);
  int updateBcncBasic(MemberVO vo);

  List<MemberVO> selectCategoriesForBcnc(@Param("bcncNo") int bcncNo);
  int deleteCtgrySetupByBcncNo(@Param("bcncNo") int bcncNo);
  int insertCtgrySetupBatch(@Param("bcncNo") int bcncNo, @Param("ctgryNos") List<Integer> ctgryNos);

  // ===== 관리자 목록/상세 =====
  List<MemberVO> selectAdminList(Map<String,Object> params);
  MemberVO selectAdminDetailByUserNo(@Param("userNo") int userNo);

  // ===== 관리자 생성/수정 =====
  int insertAdmin(MemberVO vo);

  int upsertEmpInfo(MemberVO vo);

  int updateAdminMember(MemberVO vo);

  int updateEmpInfo(MemberVO vo);

  int retireAdmin(MemberVO vo);

  int upsertAdminAuthorFixed(@Param("userNo") int userNo);

  // ===== 부서 =====
  List<Map<String,Object>> selectDeptAll();

  // ===== 영업시간 =====
  int upsertBsnTime(@Param("bcncNo") int bcncNo, @Param("vo") MemberVO vo);
  int upsertBsnTimeBatch(@Param("bcncNo") int bcncNo, @Param("list") List<MemberVO> list);
  List<MemberVO> selectBsnTimeByBcncNo(@Param("bcncNo") int bcncNo);
  
  
  
  
  	//포인트 꺼내기
	List<MemberVO.PointDtl> selectPointDtls(
	   @Param("bcncNo") int bcncNo,
	   @Param("offset") int offset,
	   @Param("limit")  int limit
	);
	
	int countPointDtls(@Param("bcncNo") int bcncNo);

  
  
}
