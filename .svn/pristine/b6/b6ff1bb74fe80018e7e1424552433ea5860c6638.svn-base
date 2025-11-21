package kr.or.ddit.security.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.security.vo.Member;
import kr.or.ddit.util.ParamMap;

@Mapper
public interface JWTMemberMapper {
	public Member readByUserInfo(String username);

	public int checkId(String memId);

	public int signupUser(Member memberVO);
	
	public int signupPharm(Member memberVO);

	public Member signin(Member memberVO);

	public int selectCategory(String category);

	int insertCategorySetup(int bcncNo,int ctgryNo);
	
	public int addAuthUser(int userNo);
	public int addAuthPharm(int userNo);

	public List<String> findid(Member m);

	public String findPassword(Member m);

	public int updatePassword(Member m);

	public Member getUserInfo(int userNo);

	public int updateUserInfo(Map<String, Object> param);

	public int deactiveAccount(ParamMap paramMap);

	public String getUserPassword(ParamMap paramMap);
}
