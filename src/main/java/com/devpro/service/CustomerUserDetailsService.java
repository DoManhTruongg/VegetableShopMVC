package com.devpro.service;

import java.util.Collections;

import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;


@Service
public class CustomerUserDetailsService implements UserDetailsService{

	private final UserService userService;
	  public CustomerUserDetailsService(UserService userService) {
		  this.userService = userService;
	  }
	  
	
	  @Override
	  public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
	      

	      com.devpro.model.User user = this.userService.getUserByEmail(username);
	      if (user == null) {
	          
	          throw new UsernameNotFoundException("user not found");
	      }

	      boolean enabled = !Boolean.FALSE.equals(user.getStatus());

	      return new User(
	          user.getEmail(),
	          user.getPassword(),
	          enabled,
	          true,
	          true,
	          true,
	          Collections.singletonList(new SimpleGrantedAuthority("ROLE_" + user.getRole().getName().name()))
	      );
	  }

}
