/*
 * Filename      : CustomUserDetailsService.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-02
 * Last Modified : 2025-08-03
 * Description   : Inject the UserDetails to the framework.
 */

package com.whereismybus.auth;

import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.whereismybus.utils.UserManager;

@Service
public class CustomUserDetailsService implements UserDetailsService {

    private final UserManager userManager;

    public CustomUserDetailsService(UserManager userManager) {
        this.userManager = userManager;
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        String passwordHash = userManager.getPasswordHash(username);

        if (passwordHash == null) {
            throw new UsernameNotFoundException("User not found: " + username);
        }

        return User.withUsername(username)
                .password(passwordHash) 
                .roles("USER")
                .build();
    }
}
