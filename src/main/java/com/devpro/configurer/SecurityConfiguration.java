package com.devpro.configurer;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.session.security.web.authentication.SpringSessionRememberMeServices;
import com.devpro.service.CustomerUserDetailsService;
import com.devpro.service.UserService;
import jakarta.servlet.DispatcherType;

@Configuration
@EnableWebSecurity
public class SecurityConfiguration {

	private final CustomAccessDeniedHandler customAccessDeniedHandler;

	SecurityConfiguration(CustomAccessDeniedHandler customAccessDeniedHandler) {
		this.customAccessDeniedHandler = customAccessDeniedHandler;
	}

	@Bean
	public PasswordEncoder passwordEncoder() {
		return new BCryptPasswordEncoder();
	}

	@Bean
	public UserDetailsService userDetailsService(UserService userService) {
		return new CustomerUserDetailsService(userService);
	}

	@Bean
	public DaoAuthenticationProvider authProvider(PasswordEncoder passwordEncoder,
			UserDetailsService userDetailsService) {
		DaoAuthenticationProvider authProvider = new DaoAuthenticationProvider();
		authProvider.setUserDetailsService(userDetailsService);
		authProvider.setPasswordEncoder(passwordEncoder);
		authProvider.setHideUserNotFoundExceptions(false);
		return authProvider;
	}

	@Bean
	public SpringSessionRememberMeServices rememberMeServices() {
		SpringSessionRememberMeServices rememberMeServices = new SpringSessionRememberMeServices();
		rememberMeServices.setAlwaysRemember(false);
		rememberMeServices.setValiditySeconds(30 * 24 * 60 * 60);
		return rememberMeServices;
	}

	@Bean
	SecurityFilterChain filterChain(HttpSecurity http, DaoAuthenticationProvider authProvider,
			CustomAuthenticationSuccessHandler successHandler,
			CustomAuthenticationFailureHandler failureHandler) throws Exception {

		http.authenticationProvider(authProvider)
				.authorizeHttpRequests(authorize -> authorize
						.dispatcherTypeMatchers(DispatcherType.FORWARD, DispatcherType.INCLUDE).permitAll()
						.requestMatchers("/", "/home", "/home/**", "/products", "/products/detail/**", "/products/search-suggestions",
								"/news", "/news/**", "/auth/**",
								"/resources/**", "/customer/bootstrap/**",
								"/customer/js/**", "/customer/css/**",
								"/customer/img/**", "/customer/images/**",
								"/administrator/**",
								"/css/**", "/js/**", "/images/**")
						.permitAll()
						.requestMatchers("/admin/**").hasRole("ADMIN")
						.requestMatchers("/user/**").hasAnyRole("USER", "ADMIN")
						.anyRequest().authenticated())
				.formLogin(formLogin -> formLogin
						.loginPage("/auth/login")
						.loginProcessingUrl("/auth/login")
						.successHandler(successHandler)
						.failureHandler(failureHandler)
						.permitAll())
				.exceptionHandling(exception -> exception
						.accessDeniedHandler(customAccessDeniedHandler) // thêm vào đây
				)
				.rememberMe(r -> r
						.rememberMeParameter("remember")
						.rememberMeServices(rememberMeServices()))
				.sessionManagement(sessionManagement -> sessionManagement
						.sessionCreationPolicy(SessionCreationPolicy.IF_REQUIRED)
						.invalidSessionUrl("/logout?expired")
						.maximumSessions(1)
						.maxSessionsPreventsLogin(false))
				.logout(logout -> logout
						.logoutUrl("/auth/logout")
						.logoutSuccessUrl("/auth/logout-success")
						.deleteCookies("JSESSIONID")
						.invalidateHttpSession(true)
						.permitAll());

		return http.build();
	}

}
