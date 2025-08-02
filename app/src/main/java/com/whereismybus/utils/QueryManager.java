
/*
 * Filename      : QueryManager.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-02
 * Last Modified : 2025-08-02
 * Description   : Provides query utilities for bus, route, and station data.
 */

package com.whereismybus.utils;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.List;

public class QueryManager {
    private final Connection conn;

    Timewrapper timeObj = new Timewrapper();


    public QueryManager(DatabaseManager dbManager) {
        this.conn = dbManager.getConnection();
        if (this.conn == null) {
            throw new IllegalStateException("Database connection not established. Aborting query manager initialization.");
        }
    }


    public void showAllBuses() {
        String sql = "SELECT * FROM Bus";
        try (Statement stmt = conn.createStatement(); ResultSet rs = stmt.executeQuery(sql)) {
            System.out.println("Available Buses:");
            System.out.println("--------------------------------------------------");
            while (rs.next()) {
                System.out.printf(" %-22s (%s)  \n\n",
                        rs.getString("BUS_NAME"), rs.getString("BUS_ID"));
            }
        } catch (SQLException e) {
            System.out.println("Error retrieving buses: " + e.getMessage());
        }
    }



    public void showRouteByBusNumber(String busId) {
        String busName;

        try (PreparedStatement nameStmt = conn.prepareStatement(
                "SELECT BUS_NAME FROM bus WHERE BUS_ID = ?")) {
            nameStmt.setString(1, busId);
            ResultSet nameRs = nameStmt.executeQuery();

            if (nameRs.next()) {
                busName = nameRs.getString("BUS_NAME");
            } else {
                System.out.println("No bus found with ID: " + busId);
                return;
            }
        } catch (SQLException e) {
            System.out.println("Error retrieving bus name: " + e.getMessage());
            return;
        }

        try (PreparedStatement stmt = conn.prepareStatement(
                "SELECT STATION, ARRIVAL_TIME FROM route WHERE BUS_ID = ? ORDER BY STOP_ORDER")) {
            stmt.setString(1, busId);
            ResultSet rs = stmt.executeQuery();

            List<String[]> stops = new ArrayList<>();

            while (rs.next()) {
                stops.add(new String[] {
                        rs.getString("STATION").trim(),
                        rs.getString("ARRIVAL_TIME")
                });
            }

            if (stops.isEmpty()) {
                System.out.println("No route found for Bus ID " + busId);
                return;
            }

            System.out.println("\n Route for Bus: " + busName + " (" + busId + ")\n");

            for (int i = 0; i < stops.size(); i++) {
                String[] stop = stops.get(i);
                System.out.printf(" %-20s  %s\n", stop[0], stop[1]);
                if (i < stops.size() - 1) {
                    System.out.println("   |");
                }
            }

        } catch (SQLException e) {
            System.out.println("Error retrieving route for Bus ID " + busId + ": " + e.getMessage());
        }
    }



    public void showBusesByStation(String stationName) {
        String sql = """
            SELECT b.BUS_ID, b.BUS_NAME, r.ARRIVAL_TIME
            FROM bus b
            JOIN route r ON b.BUS_ID = r.BUS_ID
            WHERE r.STATION = ? COLLATE NOCASE
            ORDER BY TIME(r.ARRIVAL_TIME)
        """;

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, stationName.trim());
            ResultSet rs = stmt.executeQuery();

            boolean found = false;
            System.out.println("\nArrivals in " + stationName + " station:");
            System.out.println("--------------------------------------------------");
            while (rs.next()) {
                found = true;
                System.out.printf(" %-22s (%s)   %s\n\n",
                        rs.getString("BUS_NAME"), rs.getString("BUS_ID"), rs.getString("ARRIVAL_TIME"));
            }

            if (!found) {
                System.out.println("No buses found for station: " + stationName);
            }
        } catch (SQLException e) {
            System.out.println("Error retrieving buses for station " + stationName + ": " + e.getMessage());
        }
    }


    public void showBusesBetweenStations(String source, String destination) {
        String sql = """
                SELECT r1.BUS_ID, b.BUS_NAME,
                       r1.ARRIVAL_TIME AS DEPARTURE_TIME,
                       r2.ARRIVAL_TIME AS ARRIVAL_TIME
                FROM route r1
                JOIN route r2 ON r1.BUS_ID = r2.BUS_ID
                JOIN bus b ON r1.BUS_ID = b.BUS_ID
                WHERE LOWER(r1.STATION) = LOWER(?) AND LOWER(r2.STATION) = LOWER(?) AND r1.STOP_ORDER < r2.STOP_ORDER
                ORDER BY r1.BUS_ID
            """;

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, source);
            stmt.setString(2, destination);
            ResultSet rs = stmt.executeQuery();

            boolean found = false;
            System.out.println("\n Buses from " + source + " to " + destination + ":\n");

            while (rs.next()) {
                found = true;
                String busId = rs.getString("BUS_ID");
                String busName = rs.getString("BUS_NAME");
                String departure = rs.getString("DEPARTURE_TIME");
                String arrival = rs.getString("ARRIVAL_TIME");

                String durationStr = timeObj.calculateTimeDifference(departure, arrival);
                System.out.printf(" %-22s (%s)   %s --- %s --- %s\n\n",
                        busName, busId, departure, durationStr, arrival);
            }

            if (!found) {
                System.out.println(" No buses found from " + source + " to " + destination + ".");
            }
        } catch (SQLException | DateTimeParseException e) {
            System.out.println("Error retrieving buses: " + e.getMessage());
        }
    }


}
