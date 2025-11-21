package kr.or.ddit.user.mypage.mapper;

import java.util.Map;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface IUserMyPageMapper {
	Map<String, Object> getNameNumber(int userNo);
}
