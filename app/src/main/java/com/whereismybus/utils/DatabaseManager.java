/*
 * Filename      : DatabaseManager.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-07-27
 * Last Modified : 2025-08-02
 * Description   : Handles database connection and direct queries.
 */

package com.whereismybus.utils;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseManager {
    private static final String RESOURCE_DB_PATH = "database/bus_details.db";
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

            // Load the database file from resources
            InputStream dbStream = getClass().getClassLoader().getResourceAsStream(RESOURCE_DB_PATH);
            if (dbStream == null) {
                throw new IllegalStateException("Database file not found in resources.");
            }

            // Copy to a temp file
            File tempDbFile = File.createTempFile("bus_details", ".db");
            tempDbFile.deleteOnExit(); // Delete when app exits
            Files.copy(dbStream, tempDbFile.toPath(), StandardCopyOption.REPLACE_EXISTING);

            String dbUrl = "jdbc:sqlite:" + tempDbFile.getAbsolutePath();
            Connection conn = DriverManager.getConnection(dbUrl);
            System.out.println("Connected to embedded database.");
            return conn;

        } catch (ClassNotFoundException e) {
            System.out.println("JDBC Driver not found: " + e.getMessage());
        } catch (IOException e) {
            System.out.println("Failed to load embedded DB file: " + e.getMessage());
        } catch (SQLException e) {
            System.out.println("Connection failed: " + e.getMessage());
        }
        return null;
    }
}
