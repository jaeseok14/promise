package kr.or.ddit.security.service;

import java.security.SecureRandom;
import java.time.Duration;
import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import jakarta.annotation.PostConstruct;
import kr.or.ddit.ServiceResult;
import kr.or.ddit.security.mapper.JWTMemberMapper;
import kr.or.ddit.security.util.TokenProvider;
import kr.or.ddit.security.vo.Member;
import kr.or.ddit.user.coolSms.service.CoolSmsService;
import kr.or.ddit.util.ParamMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
@Transactional(rollbackFor = Exception.class)
public class JWTMemberService{
	@Autowired
	private CoolSmsService coolSmsService;
	
	@Autowired
	private JWTMemberMapper mapper;
	
	@Autowired
	private TokenProvider tokenProvider;

	@Autowired
	private PasswordEncoder pe;

	@PostConstruct
	public void init() {
	    log.info("####### : " + pe.encode("1234"));
	    log.info("####### : " + pe.encode("1234"));
	    log.info("####### : " + pe.encode("1234"));
	    log.info("####### : " + pe.encode("1234"));
	    log.info("####### : " + pe.encode("1234"));
	}
	
	public ServiceResult checkId(String memId) {
		ServiceResult result=null;
		
		int check=mapper.checkId(memId);
		
		if(check==0) {
			result = ServiceResult.OK;
		}else {
			result=ServiceResult.FAILED;
		}
		
		return result;
	}
		
	// 일반 사용자
	@Transactional
	public ServiceResult signupUser(Member memberVO) {
		ServiceResult result=null;
		
		String encodePw=pe.encode(memberVO.getUserPassword());
		memberVO.setUserPassword(encodePw);
		
		int status = mapper.signupUser(memberVO);
		status=mapper.addAuthUser(memberVO.getUserNo());
		
		if(status > 0) {
			
			result = ServiceResult.OK;
		}else {
			result=ServiceResult.FAILED;
		}
		
		return result;
		
	}
	
	// 약사 
	@Transactional
	public ServiceResult signupPharm(Member memberVO) {
	    ServiceResult result;

		String encodePw=pe.encode(memberVO.getUserPassword());
		memberVO.setUserPassword(encodePw);
		
	    // 1) 사용자 생성 (+ 시퀀스: userNo 세팅)
	    mapper.signupUser(memberVO);
	    mapper.addAuthPharm(memberVO.getUserNo());

	    // 2) 약국 생성 (+ 시퀀스: bcncNo 세팅)
	    mapper.signupPharm(memberVO); 

	    // 3) 카테고리 매핑(bcncNo, ctgryNo 둘 다 사용)
	    for (String nm : memberVO.getCategories()) {
	        int ctgryNo = mapper.selectCategory(nm);
	        mapper.insertCategorySetup(memberVO.getBcncNo(), ctgryNo);
	    }
	    result = ServiceResult.OK;
	    return result;
	}


	
	public String signin(Member memberVO) {
		String token=null;
		
		Member member= mapper.signin(memberVO);
		if(member!=null) {
			String userSttus = member.getUserSttus();
			if("사용".equals(userSttus) && pe.matches(memberVO.getUserPassword(), member.getUserPassword())) {
				token = tokenProvider.generateToken(member, Duration.ofMinutes(300));
			} 
		}
		
		return token;
	}

	public List<String> findid(Member m) {
		List<String> id= mapper.findid(m);
		return id;
	}

	@Transactional
	public String findPassword(Member m) {
	    // 휴대폰 비교 형식 맞추기(숫자만 저장했다면 유지)
	    if (m.getUserMbtlnum() != null) {
	        m.setUserMbtlnum(m.getUserMbtlnum());
	    }

	    String exists = mapper.findPassword(m); // 있으면 기존 해시, 없으면 null
	    if (exists == null) {
	        return "NO_MATCH";
	    }

	    // 임시 비밀번호 생성
	    final String POOL = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
	    SecureRandom rnd = new SecureRandom();
	    StringBuilder sb = new StringBuilder(8);
	    for (int i = 0; i < 8; i++) sb.append(POOL.charAt(rnd.nextInt(POOL.length())));
	    String rawTempPw = sb.toString();

	    // 해시 저장 (인터페이스 시그니처 유지: updatePassword(userLoginId, encoded))
	    String encoded = pe.encode(rawTempPw);
	    m.setUserPassword(encoded);
	    
	    int updated = mapper.updatePassword(m);
	    if (updated == 0) {
	        return "NO_MATCH";
	    }

	    //  문자 발송
	    try {
	        coolSmsService.sendTemporaryPassword(m.getUserMbtlnum(), rawTempPw);
	    } catch (Exception e) {
	        log.warn("Failed to send temp password SMS: {}", e.toString());
	    }

	    return "OK";
	}

	public Member getUserInfo(int userNo) {
		return mapper.getUserInfo(userNo);
	}

	public int updateUserInfo(ParamMap param) {
		String userPassword = param.getString("userPassword");
		if(!StringUtils.isBlank(userPassword)) { // 변경하는 비밀번호가 존재하면
			String userLoginId = param.getString("userLoginId");
			String encodePw=pe.encode(userPassword);

			Member member = new Member();
			member.setUserLoginId(userLoginId);
			member.setUserPassword(encodePw);
			mapper.updatePassword(member);
		}
		return mapper.updateUserInfo(param);
	}

	public int deactiveAccount(ParamMap paramMap) {
		return mapper.deactiveAccount(paramMap);
	}

	public int checkPassword(ParamMap paramMap) {
		String userPassword = paramMap.getString("userPassword");
		if(StringUtils.isBlank(userPassword)) { // 입력한 비밀번호가 존재하지 않으면
			paramMap.put("status", "failed");
			return 0;
		} else {
			String encodePw = mapper.getUserPassword(paramMap);
			if(pe.matches(userPassword, encodePw)) { // 입력한 비밀번호가 맞으면
				paramMap.put("status", "success");
				return 1;
			} else {
				paramMap.put("status", "failed");
				return 0;
			}
		}
	}



}
