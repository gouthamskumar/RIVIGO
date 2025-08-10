/*
 * Filename      : Login.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-08
 * Last Modified : 2025-08-03
 * Description   : Model class representing request and response
 */

package com.whereismybus.model;

public class Login {

    public static class Request {
        private String username;
        private String password;

        public Request() {}

        public String getUsername() {
            return username;
        }

        public void setUsername(String username) {
            this.username = username;
        }

        public String getPassword() {
            return password;
        }

        public void setPassword(String password) {
            this.password = password;
        }
    }

    public static class Response {
        private String token;

        public Response() {}

        public String getToken() {
            return token;
        }

        public void setToken(String token) {
            this.token = token;
        }
    }
}
