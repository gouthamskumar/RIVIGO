package com.whereismybus.utils;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class UserManager{

    private final JdbcTemplate jdbcTemplate;

    @SuppressWarnings("OverridableMethodCallInConstructor")
    public UserManager(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        createUserTableIfNotExists();
    }

    public void createUserTableIfNotExists() {
        String sql = """
                CREATE TABLE IF NOT EXISTS users (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    username TEXT UNIQUE NOT NULL,
                    password TEXT NOT NULL
                );
                """;
        jdbcTemplate.execute(sql);
    }

    public boolean userExists(String username) {
        String sql = "SELECT COUNT(*) FROM users WHERE username = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, username);
        return count != null && count > 0;
    }

    @SuppressWarnings("UseSpecificCatch")
    public boolean registerUser(String username, String passwordHash) {
        try {
            String sql = "INSERT INTO users (username, password) VALUES (?, ?)";
            jdbcTemplate.update(sql, username, passwordHash);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    @SuppressWarnings("UseSpecificCatch")
    public String getPasswordHash(String username) {
    try {
        String sql = "SELECT password FROM users WHERE username = ?";
        return jdbcTemplate.queryForObject(sql, String.class, username);
    } catch (Exception e) {
        return null;
    }
}

}

