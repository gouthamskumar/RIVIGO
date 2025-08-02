
/*
 * Filename      : DatabaseManager.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-07-27
 * Last Modified : 2025-08-02
 * Description   : Handles database connection and direct queries.
 */

package com.whereismybus.utils;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseManager {
    private static final String DB_URL = "jdbc:sqlite:../database/generated/bus_details.db";
    private final Connection connection;
    

    public DatabaseManager() {
        this.connection = connect();
    }

    public Connection getConnection() {
        return connection;
    }

    private Connection connect() {
        try {
            Class.forName("org.sqlite.JDBC"); // Load the SQLite driver
            Connection conn = DriverManager.getConnection(DB_URL);
            System.out.println("Connected to database.");
            return conn;
        } catch (ClassNotFoundException e) {
            System.out.println("JDBC Driver not found: " + e.getMessage());
            return null;
        } catch (SQLException e) {
            System.out.println("Connection failed: " + e.getMessage());
            return null;
        }
    }


}
