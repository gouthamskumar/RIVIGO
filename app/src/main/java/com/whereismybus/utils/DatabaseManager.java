package com.whereismybus.utils;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DatabaseManager {
    private static final String DB_URL = "jdbc:sqlite:../database/generated/bus_details.db";
    public static Connection connect() {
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
    public static void showAllBuses() {
        String sql = "SELECT * FROM Bus";

        try (Connection conn = connect()) {
            if (conn == null) {
                System.out.println("Database connection not established. Aborting query.");
                return;
            }

            try (Statement stmt = conn.createStatement(); ResultSet rs = stmt.executeQuery(sql)) {
                while (rs.next()) {
                    System.out.println("Bus ID: " + rs.getString("BUS_ID") + ", Name: " + rs.getString("BUS_NAME"));
                }
            }
        } catch (SQLException e) {
            System.out.println("Error retrieving buses: " + e.getMessage());
        }
    }
}
