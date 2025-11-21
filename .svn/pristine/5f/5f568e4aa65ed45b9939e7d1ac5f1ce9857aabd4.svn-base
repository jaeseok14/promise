package kr.or.ddit.config;

import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.autoconfigure.security.servlet.PathRequest;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.annotation.Order;
import org.springframework.jdbc.BadSqlGrammarException;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.ProviderManager;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityCustomizer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.security.web.authentication.rememberme.JdbcTokenRepositoryImpl;
import org.springframework.security.web.authentication.rememberme.PersistentTokenRepository;
import org.springframework.security.web.util.matcher.AndRequestMatcher;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;
import org.springframework.security.web.util.matcher.RequestMatcher;
import org.springframework.web.cors.CorsConfiguration;

import jakarta.servlet.DispatcherType;
import kr.or.ddit.security.filter.TokenAuthenticationFilter;
import kr.or.ddit.security.handler.CustomAccessDeniedHandler;
import kr.or.ddit.security.handler.CustomLoginFailHandler;
import kr.or.ddit.security.handler.CustomLoginSuccessHandler;
import kr.or.ddit.security.service.CustomUserDetailService;
import kr.or.ddit.security.util.TokenProvider;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Configuration
@EnableWebSecurity
@EnableMethodSecurity
public class SecurityConfig {

    private static final String[] ADMIN_SESSION_PASS_URL = {
        "/admin/login", "/admin/logout",
        "/imageUpload.do", "/ws/**", "/sub/**"
    };

    private static final String[] PHARM_SESSION_PASS_URL = {
        "/pharmacist/login", "/pharmacist/logout",
        "/imageUpload.do", "/ws/**", "/sub/**"
    };

    private static final String[] JWT_PASS_URL = {
        // JWT 공개 엔드포인트
        "/api/react/map/**", "/api/react/cart/**", "/api/react/payment/**",
        "/api/react/signin", "/api/react/signup", "/api/react/checkId",
        "/api/react/sms/**", "/api/react/AmILogin", "/api/react/findId",
        "/api/react/findPassword", "/api/react/updateUserInfo",
        "/.well-known/**",
        "/api/react/drugs/search", "/api/react/drugs/upload",
        "/api/react/translate", "/api/react/tts/speak",
        "/api/react/**",
        "/api/react/drugCheckList", "/api/react/drugCheckCompare",
        "/api/react/drugCheckHist",
        "/api/react/displayFile"
    };

    @Autowired private TokenProvider tokenProvider;
    @Autowired private CustomUserDetailService customUserDetailService;
    @Autowired private DataSource dataSource;

    // 정적 리소스 완전 제외
    @Bean
    public WebSecurityCustomizer webSecurityCustomizer() {
        return web -> web.ignoring().requestMatchers("/resources/**", "/upload/**");
    }

    @Bean
    protected PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    // =========================
    // Order(1): JWT 체인 (Bearer + /api/** 만 잡음)
    // =========================
    @Bean
    @Order(1)
    protected SecurityFilterChain jwtChain(HttpSecurity http) throws Exception {
        // Bearer 헤더 존재 여부로 분기하는 매처
        RequestMatcher bearerHeader = request -> {
            String h = request.getHeader("Authorization");
            return h != null && h.startsWith("Bearer ");
        };

        http
          .csrf(csrf -> csrf.disable())
          .cors(Customizer.withDefaults())
          .formLogin(login -> login.disable())
          .httpBasic(basic -> basic.disable())
          .sessionManagement(m -> m.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
          .addFilterBefore(new TokenAuthenticationFilter(tokenProvider), UsernamePasswordAuthenticationFilter.class)

          //  React에서 Authorization: Bearer ... 로 호출하는 /api/** 만 처리
          .securityMatcher(new AndRequestMatcher(
              new AntPathRequestMatcher("/api/**"),
              bearerHeader
          ))
          .authorizeHttpRequests(auth -> auth
              .requestMatchers(JWT_PASS_URL).permitAll()
              .anyRequest().authenticated()
          );

        return http.build();
    }

    // =========================
    // Order(2): ADMIN 세션 체인
    // =========================
    @Bean
    @Order(2)
    protected SecurityFilterChain adminSessionChain(HttpSecurity http) throws Exception {
        http
          .cors(cors -> cors.configurationSource(req -> {
              CorsConfiguration c = new CorsConfiguration();
              c.addAllowedOriginPattern("*");
              c.addAllowedHeader("*");
              c.addAllowedMethod("*");
              c.setAllowCredentials(true);
              return c;
          }))
          .csrf(csrf -> csrf.ignoringRequestMatchers("/ws/**"))

          .securityMatcher("/admin/**")

          .authorizeHttpRequests(auth -> auth
              .dispatcherTypeMatchers(DispatcherType.FORWARD, DispatcherType.ASYNC).permitAll()
              .requestMatchers(PathRequest.toStaticResources().atCommonLocations()).permitAll()
              .requestMatchers("/upload/**").permitAll()
              .requestMatchers(ADMIN_SESSION_PASS_URL).permitAll()
              .requestMatchers("/admin/**").hasRole("ADMIN")
              .anyRequest().authenticated()
          )
          .exceptionHandling(ex -> ex.accessDeniedHandler(new CustomAccessDeniedHandler()))
          .httpBasic(basic -> basic.disable())
          .formLogin(login -> login
              .loginPage("/admin/login").permitAll()
              .successHandler(new CustomLoginSuccessHandler())
              .failureHandler(new CustomLoginFailHandler())
          )
          .logout(logout -> logout
              .logoutRequestMatcher(new AntPathRequestMatcher("/admin/logout","GET"))
              .logoutSuccessUrl("/admin/logoutForm")
              .invalidateHttpSession(true)
              .deleteCookies("JSESSIONID","remember-me")
          )
          .rememberMe(cfg -> cfg
              .tokenRepository(persistentTokenRepository())
              .key("kr.or.ddit")
              .tokenValiditySeconds(60*60*24*30)
              .authenticationSuccessHandler(new CustomLoginSuccessHandler())
          );

        return http.build();
    }

    // =========================
    // Order(3): PHARM 세션 체인 (+ JSP용 알림 API)
    // =========================
    @Bean
    @Order(3)
    protected SecurityFilterChain pharmSessionChain(HttpSecurity http) throws Exception {
        http
          .cors(cors -> cors.configurationSource(req -> {
              CorsConfiguration c = new CorsConfiguration();
              c.addAllowedOriginPattern("*");
              c.addAllowedHeader("*");
              c.addAllowedMethod("*");
              c.setAllowCredentials(true);
              return c;
          }))
          .csrf(csrf -> csrf.ignoringRequestMatchers("/ws/**","/api/ntcn/**"))

          .securityMatcher("/pharmacist/**", "/api/ntcn/**", "/ws/**")

          .authorizeHttpRequests(auth -> auth
              .dispatcherTypeMatchers(DispatcherType.FORWARD, DispatcherType.ASYNC).permitAll()
              .requestMatchers(PathRequest.toStaticResources().atCommonLocations()).permitAll()
              .requestMatchers("/upload/**").permitAll()
              .requestMatchers(PHARM_SESSION_PASS_URL).permitAll()

              //  알림 API는 세션 로그인한 약사/관리자 허용
              .requestMatchers("/api/ntcn/**").hasAnyRole("PHARM","ADMIN")

              .requestMatchers("/pharmacist/**").hasAnyRole("PHARM")
              .anyRequest().authenticated()
          )
          .exceptionHandling(ex -> ex.accessDeniedHandler(new CustomAccessDeniedHandler()))
          .httpBasic(basic -> basic.disable())
          .formLogin(login -> login
              .loginPage("/pharmacist/login").permitAll()
              .successHandler(new CustomLoginSuccessHandler())
              .failureHandler(new CustomLoginFailHandler())
          )
          .logout(logout -> logout
              .logoutRequestMatcher(new AntPathRequestMatcher("/pharmacist/logout","GET"))
              .logoutSuccessUrl("/pharmacist/logoutForm")
              .invalidateHttpSession(true)
              .deleteCookies("JSESSIONID","remember-me")
          )
          .rememberMe(cfg -> cfg
              .tokenRepository(persistentTokenRepository())
              .key("kr.or.ddit")
              .tokenValiditySeconds(60*60*24*30)
              .authenticationSuccessHandler(new CustomLoginSuccessHandler())
          );

        return http.build();
    }

    // =========================
    // 인증/토큰/remember-me 공통 Bean
    // =========================
    @Bean
    protected AuthenticationManager authenticationManager(
        HttpSecurity http, PasswordEncoder passwordEncoder, UserDetailsService detailsService) {

        DaoAuthenticationProvider authProvider = new DaoAuthenticationProvider();
        authProvider.setUserDetailsService(customUserDetailService);
        authProvider.setPasswordEncoder(passwordEncoder);
        return new ProviderManager(authProvider);
    }

    @Bean
    protected PersistentTokenRepository persistentTokenRepository() {
        JdbcTokenRepositoryImpl repo = new JdbcTokenRepositoryImpl();
        repo.setDataSource(dataSource);
        try {
            repo.getJdbcTemplate().execute(JdbcTokenRepositoryImpl.CREATE_TABLE_SQL);
        } catch (BadSqlGrammarException e) {
            log.error("persistent_logins 테이블이 이미 존재합니다.");
        } catch (Exception e) {
            log.error("자동 로그인 테이블 생성 중 에러", e);
        }
        return repo;
    }
}
