package kr.or.ddit.security.handler;

import java.io.IOException;

import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.authentication.AuthenticationFailureHandler;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;

@Slf4j
public class CustomLoginFailHandler implements AuthenticationFailureHandler{
	
	
		@Override
		public void onAuthenticationFailure(HttpServletRequest request, HttpServletResponse response,
				AuthenticationException exception) throws IOException, ServletException {
			log.info("# CustomLoginFailHandler.onAuthenticationFailure() 실행...!");
			
	        // 분기 처리
	        String contextPath = request.getContextPath();
	        String uri = request.getRequestURI();
	        
	       
	        boolean isMem = uri.startsWith(contextPath + "/admin/");
	        String loginPage = isMem ? (contextPath + "/admin/login?status=error") : (contextPath + "/pharmacist/login?status=error");
			
	        
			response.sendRedirect(loginPage);
		}
}
