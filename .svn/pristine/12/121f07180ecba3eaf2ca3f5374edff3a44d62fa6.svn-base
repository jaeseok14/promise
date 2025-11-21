package kr.or.ddit.user.mypage.service;

import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.user.mypage.mapper.IUserMyPageMapper;

@Service
public class MyUserPageServiceImpl implements IUserMyPageService{

	@Autowired
	private IUserMyPageMapper mapper;
	
	@Override
	public Map<String, Object> getNameNumber(int userNo) {
		return mapper.getNameNumber(userNo);
	}
}
