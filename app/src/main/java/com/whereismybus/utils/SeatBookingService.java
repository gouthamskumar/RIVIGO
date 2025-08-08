/*
 * Filename      : SeatBookingService.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-03
 * Last Modified : 2025-08-03
 * Description   : Provides seat booking utilities and availability info
 */


package com.whereismybus.utils;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import com.whereismybus.model.SeatBooking;
import com.whereismybus.model.Ticket;

@Service
public class SeatBookingService {

    private final JdbcTemplate jdbcTemplate;

    public SeatBookingService(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public Ticket bookSeat(String busId, String seatNumber, String journeyDate,
                          String userId, String sourceStation, String destinationStation) {

    int newSourceOrder = getStopOrder(busId, sourceStation);
    int newDestOrder = getStopOrder(busId, destinationStation);

    if (newSourceOrder == -1 || newDestOrder == -1 || newSourceOrder >= newDestOrder) {
        return null;  // Invalid stations
    }

    String sql = "SELECT * FROM seat_booking WHERE BUS_ID = ? AND SEAT_NUMBER = ? AND JOURNEY_DATE = ?";
    List<SeatBooking> existingBookings = jdbcTemplate.query(sql, 
        (rs, rowNum) -> new SeatBooking(
            rs.getString("BUS_ID"),
            rs.getString("SEAT_NUMBER"),
            rs.getString("JOURNEY_DATE"),
            rs.getString("USER_ID"),
            rs.getString("SOURCE_STATION"),
            rs.getString("DESTINATION_STATION")
        ), 
        busId, seatNumber, journeyDate
    );

    for (SeatBooking booking : existingBookings) {
        int existingSrc = getStopOrder(busId, booking.getSourceStation());
        int existingDst = getStopOrder(busId, booking.getDestinationStation());

        boolean overlaps = !(newDestOrder <= existingSrc || newSourceOrder >= existingDst);
        if (overlaps) {
            return null;  // Overlap detected
        }
    }

    String bookedTime = java.time.LocalDateTime.now().toString();

    String insertSql = "INSERT INTO seat_booking (BUS_ID, SEAT_NUMBER, JOURNEY_DATE, USER_ID, SOURCE_STATION, DESTINATION_STATION, BOOKED_TIME) " +
                       "VALUES (?, ?, ?, ?, ?, ?, ?)";

    jdbcTemplate.update(insertSql, busId, seatNumber, journeyDate, userId, sourceStation, destinationStation, bookedTime);

    // SQLite does not return auto-generated ID directly using JdbcTemplate, so we'll query it
    String idSql = "SELECT ID FROM seat_booking WHERE BUS_ID = ? AND SEAT_NUMBER = ? AND JOURNEY_DATE = ? AND USER_ID = ? ORDER BY ID DESC LIMIT 1";
    Long ticketId = jdbcTemplate.queryForObject(idSql, Long.class, busId, seatNumber, journeyDate, userId);

    return new Ticket(ticketId, busId, seatNumber, journeyDate, sourceStation, destinationStation, userId, bookedTime);
}



    @SuppressWarnings("UseSpecificCatch")
    private int getStopOrder(String busId, String station) {
        String sql = "SELECT STOP_ORDER FROM route WHERE BUS_ID = ? AND STATION = ?";
        try {
            Integer stopOrder = jdbcTemplate.queryForObject(sql, Integer.class, busId, station);
            return (stopOrder != null) ? stopOrder : -1;
        } catch (Exception e) {
            return -1;
        }
    }

   

public List<Map<String, Object>> getSeatAvailability(String busId, String journeyDate,
                                                     String sourceStation, String destinationStation) {
    List<Map<String, Object>> seatStatusList = new ArrayList<>();

    int userSrcOrder = getStopOrder(busId, sourceStation);
    int userDstOrder = getStopOrder(busId, destinationStation);

    if (userSrcOrder == -1 || userDstOrder == -1 || userSrcOrder >= userDstOrder) {
        Map<String, Object> error = new HashMap<>();
        error.put("error", "Invalid station names or order.");
        seatStatusList.add(error);
        return seatStatusList;
    }

    for (int i = 1; i <= 30; i++) {
        String seatNumber = "S" + i;
        boolean available = true;

        String sql = "SELECT * FROM seat_booking WHERE BUS_ID = ? AND SEAT_NUMBER = ? AND JOURNEY_DATE = ?";
        List<SeatBooking> bookings = jdbcTemplate.query(sql,
            (rs, rowNum) -> new SeatBooking(
                rs.getString("BUS_ID"),
                rs.getString("SEAT_NUMBER"),
                rs.getString("JOURNEY_DATE"),
                rs.getString("USER_ID"),
                rs.getString("SOURCE_STATION"),
                rs.getString("DESTINATION_STATION")
            ),
            busId, seatNumber, journeyDate
        );

        for (SeatBooking b : bookings) {
            int bookedSrcOrder = getStopOrder(busId, b.getSourceStation());
            int bookedDstOrder = getStopOrder(busId, b.getDestinationStation());

            boolean overlaps = !(userDstOrder <= bookedSrcOrder || userSrcOrder >= bookedDstOrder);
            if (overlaps) {
                available = false;
                break;
            }
        }

        Map<String, Object> seatInfo = new HashMap<>();
        seatInfo.put("seatNumber", seatNumber);
        seatInfo.put("available", available);
        seatStatusList.add(seatInfo);
    }

    return seatStatusList;
}

}
