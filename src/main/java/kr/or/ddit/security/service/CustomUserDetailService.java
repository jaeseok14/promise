package kr.or.ddit.security.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import kr.or.ddit.security.mapper.SessionMemberMapper;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.security.vo.CustomUser;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class CustomUserDetailService implements UserDetailsService{

	@Autowired
	private SessionMemberMapper memberMapper;
	
	@Override
	public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
		log.info("# CustomUserDetailService.loadUserByUsername() 실행...!");
		log.info("# username : "+username);
		Member member=memberMapper.readByUserInfo(username);
		
		if(member==null) {
			log.info("NOT USER: "+username);
			throw new UsernameNotFoundException(username);
		}
		
		return new CustomUser(member);
	}
}
