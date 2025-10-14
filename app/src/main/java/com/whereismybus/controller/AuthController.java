
/*
 * Filename      : AuthController.java
 * Author        : Vivek Sunil
 * Created By    : 2025-08-08
 * Last Modified : 2025-08-08
 * Description   : Exposes REST APIs for user authentication including login and registration
 */

package com.whereismybus.controller;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.whereismybus.auth.JwtUtils;
import com.whereismybus.model.Login.Request;
import com.whereismybus.model.Login.Response;
import com.whereismybus.model.User;
import com.whereismybus.utils.UserManager;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final UserManager userObj;
    private final JwtUtils jwtUtils;
    private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

    public AuthController(UserManager userObj, JwtUtils jwtUtils) {
        this.userObj  = userObj;
        this.jwtUtils = jwtUtils;
    }

    // -------- REGISTER USER --------
    @PostMapping("/register")
    public ResponseEntity<String> register(@RequestBody User request) {
        if (userObj.userExists(request.getUsername())) {
            return ResponseEntity.badRequest().body("Username already exists.");
        }

        if (userObj.emailExists(request.getEmail())) {
            return ResponseEntity.badRequest().body("Email is already registered");
        }

        if (userObj.phoneNumberExists(request.getPhoneNumber())) {
            return ResponseEntity.badRequest().body("Phonenumber is already registered");
        }

        String hashedPassword = encoder.encode(request.getPassword());
        boolean success = userObj.registerUser(request.getUsername(), hashedPassword, request.getEmail(),request.getPhoneNumber());

        if (success) {
            return ResponseEntity.ok("User registered successfully.");
        } else {
            return ResponseEntity.internalServerError().body("Registration failed.");
        }
    }

    // -------- LOGIN USER --------
    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Request request) {
        String identifier = request.getUsername(); // Can be username or email
        String storedHash = null;
        String actualUsername = identifier;

        // First try to get password by username
        storedHash = userObj.getPasswordHash(identifier);

        // If not found, check if it's an email
        if (storedHash == null && identifier.contains("@")) {
            storedHash = userObj.getPasswordHashByEmail(identifier);
            // Get the actual username for token generation
            if (storedHash != null) {
                actualUsername = userObj.getUsernameByEmail(identifier);
            }
        }

        if (storedHash != null && encoder.matches(request.getPassword(), storedHash)) {
            String token = jwtUtils.generateToken(actualUsername);

            Response loginResponse = new Response();
            loginResponse.setToken(token);

            return ResponseEntity.ok(loginResponse);
        } else {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body("Invalid username or password");
        }
    }
}
