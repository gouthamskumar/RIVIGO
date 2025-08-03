
/*
 * Filename      : QueryManager.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-02
 * Last Modified : 2025-08-03
 * Description   : Provides query utilities for bus, route and station data
 */

package com.whereismybus.utils;
import java.util.List;
import java.util.Map;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

@Component
public class QueryManager {
    
    private final JdbcTemplate jdbcTemplate;
    private final TimeWrapper timeObj;

    public QueryManager(JdbcTemplate jdbcTemplate, TimeWrapper timeObj) {
        this.jdbcTemplate = jdbcTemplate;
        this.timeObj = timeObj;
    }

    public List<Map<String, Object>> getAllBuses() {
    String sql = "SELECT * FROM Bus";
    return jdbcTemplate.queryForList(sql);
     }


    @SuppressWarnings("UseSpecificCatch")
    public Map<String, Object> getRouteByBusNumber(String busId) {
        String busName;
        try {
            busName = jdbcTemplate.queryForObject(
                    "SELECT BUS_NAME FROM bus WHERE BUS_ID = ?",
                    String.class, busId);
        } catch (Exception e) {
            return Map.of("error", "No bus found with ID: " + busId);
        }

        String sql = "SELECT STATION, ARRIVAL_TIME FROM route WHERE BUS_ID = ? ORDER BY STOP_ORDER";
        List<Map<String, Object>> stops = jdbcTemplate.queryForList(sql, busId);

        if (stops.isEmpty()) {
            return Map.of("error", "No route found for Bus ID: " + busId);
        }

        List<Map<String, Object>> route = stops.stream()
            .map(row -> {
                Map<String, Object> stop = new java.util.LinkedHashMap<>();
                stop.put("station", row.get("STATION").toString().trim());
                stop.put("arrival_time", row.get("ARRIVAL_TIME").toString());
                return stop;
            })
            .toList();

        Map<String, Object> response = new java.util.LinkedHashMap<>();
        response.put("bus_name", busName);
        response.put("bus_id", busId);
        response.put("route", route);

        return response;
    }

public Map<String, Object> getBusesByStation(String stationName) {
    String sql = """
        SELECT b.BUS_ID, b.BUS_NAME, r.ARRIVAL_TIME
        FROM bus b
        JOIN route r ON b.BUS_ID = r.BUS_ID
        WHERE r.STATION = ? COLLATE NOCASE
        ORDER BY TIME(r.ARRIVAL_TIME)
    """;

    List<Map<String, Object>> results = jdbcTemplate.queryForList(sql, stationName.trim());

    if (results.isEmpty()) {
        return Map.of("error", "No buses found for station: " + stationName);
    }

    List<Map<String, Object>> arrivals = results.stream()
        .map(row -> {
            Map<String, Object> arrival = new java.util.LinkedHashMap<>();
            arrival.put("bus_name", row.get("BUS_NAME"));
            arrival.put("bus_id", row.get("BUS_ID"));
            arrival.put("arrival_time", row.get("ARRIVAL_TIME"));
            return arrival;
        })
        .toList();

    Map<String, Object> response = new java.util.LinkedHashMap<>();
    response.put("station_name", stationName.trim());
    response.put("arrivals", arrivals);

    return response;
}

    @SuppressWarnings("UseSpecificCatch")
    public Map<String, Object> getBusesBetweenStations(String source, String destination) {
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

        try {
            List<Map<String, Object>> results = jdbcTemplate.queryForList(sql, source, destination);

            if (results.isEmpty()) {
                return Map.of("error", "No buses found from " + source + " to " + destination);
            }

            List<Map<String, Object>> buses = results.stream().map(row -> {
                String departure = row.get("DEPARTURE_TIME").toString();
                String arrival = row.get("ARRIVAL_TIME").toString();

                Map<String, Object> bus = new java.util.LinkedHashMap<>();
                bus.put("bus_name", row.get("BUS_NAME"));
                bus.put("bus_id", row.get("BUS_ID"));
                bus.put("departure_time", departure);
                bus.put("arrival_time", arrival);
                bus.put("duration", timeObj.calculateTimeDifference(departure, arrival));
                return bus;
            }).toList();

            Map<String, Object> response = new java.util.LinkedHashMap<>();
            response.put("source", source);
            response.put("destination", destination);
            response.put("buses", buses);

            return response;

        } catch (Exception e) {
            return Map.of("error", "Error retrieving buses: " + e.getMessage());
        }
    }




}
