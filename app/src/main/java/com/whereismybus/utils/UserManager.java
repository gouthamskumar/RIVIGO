/*
 * Filename      : UserManager.java
 * Author        : Vivek Sunil
 * Created By    : 2025-08-08
 * Last Modified : 2025-08-09
 * Description   : Utility for updating the .db file with the registered users
 */

package com.whereismybus.utils;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class UserManager {

    private final JdbcTemplate jdbcTemplate;

    private final String checkUserExistsSql;
    private final String checkEmailExistsSql;
    private final String checkPhoneExistsSql;
    private final String insertUserSql;
    private final String getPasswordSql;

    public UserManager(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;

        this.checkUserExistsSql = "SELECT COUNT(*) FROM users WHERE username = ?";
        this.checkEmailExistsSql = "SELECT COUNT(*) FROM users WHERE email = ?";
        this.checkPhoneExistsSql = "SELECT COUNT(*) FROM users WHERE phoneNumber = ?";
        this.insertUserSql = "INSERT INTO users (username, password, email, phoneNumber) VALUES (?, ?, ?, ?)";
        this.getPasswordSql = "SELECT password FROM users WHERE username = ?";

    }

    public boolean userExists(String username) {
        Integer count = jdbcTemplate.queryForObject(checkUserExistsSql, Integer.class, username);
        return count != null && count > 0;
    }

    public boolean emailExists(String email) {
        Integer count = jdbcTemplate.queryForObject(checkEmailExistsSql, Integer.class, email);
        return count != null && count > 0;
    }

    public boolean phoneNumberExists(String phoneNumber) {
        Integer count = jdbcTemplate.queryForObject(checkPhoneExistsSql, Integer.class, phoneNumber);
        return count != null && count > 0;
    }

    @SuppressWarnings("UseSpecificCatch")
    public boolean registerUser(String username, String passwordHash, String email, String phoneNumber) {
        try {
            jdbcTemplate.update(insertUserSql, username, passwordHash, email, phoneNumber);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    @SuppressWarnings("UseSpecificCatch")
    public String getPasswordHash(String username) {
        try {
            return jdbcTemplate.queryForObject(getPasswordSql, String.class, username);
        } catch (Exception e) {
            return null;
        }
    }

    // Get password hash by email
    @SuppressWarnings("UseSpecificCatch")
    public String getPasswordHashByEmail(String email) {
        try {
            String sql = "SELECT password FROM users WHERE email = ?";
            return jdbcTemplate.queryForObject(sql, String.class, email);
        } catch (Exception e) {
            return null;
        }
    }

    // Get username by email
    @SuppressWarnings("UseSpecificCatch")
    public String getUsernameByEmail(String email) {
        try {
            String sql = "SELECT username FROM users WHERE email = ?";
            return jdbcTemplate.queryForObject(sql, String.class, email);
        } catch (Exception e) {
            return null;
        }
    }
}
