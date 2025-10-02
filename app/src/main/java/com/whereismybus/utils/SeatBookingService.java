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

import com.whereismybus.model.BookingSummary;
import com.whereismybus.model.Passenger;
import com.whereismybus.model.SeatBooking;
import com.whereismybus.model.Ticket;

@Service
public class SeatBookingService {

    private final JdbcTemplate jdbcTemplate;
    private final String checkBookingSql;
    private final String getDistanceSql;
    private final String insertBookingSql;
    private final String getStopOrderSql;

    public SeatBookingService(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate      = jdbcTemplate;
        this.checkBookingSql   = "SELECT * FROM seat_booking WHERE BUS_ID = ? AND SEAT_NUMBER = ? AND JOURNEY_DATE = ?";
        this.getDistanceSql    = "SELECT DISTANCE FROM route WHERE BUS_ID = ? AND STATION = ?";
        this.insertBookingSql  = "INSERT INTO seat_booking (TICKET_ID, GROUP_ID, BUS_ID, SEAT_NUMBER, JOURNEY_DATE, USER_ID, SOURCE_STATION, DESTINATION_STATION, BOOKED_TIME, FARE, PASSENGER_NAME, GENDER, AGE) " +"VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        this.getStopOrderSql   = "SELECT STOP_ORDER FROM route WHERE BUS_ID = ? AND LOWER(STATION) = LOWER(?)";
    }

    @SuppressWarnings("null")
    public BookingSummary bookSeats(String busId, List<Passenger> passengers, String journeyDate,
                              String userId, String sourceStation, String destinationStation) {

    int newSourceOrder = getStopOrder(busId, sourceStation);
    int newDestOrder = getStopOrder(busId, destinationStation);

    if (newSourceOrder == -1 || newDestOrder == -1 || newSourceOrder >= newDestOrder) {
        return null;  // Invalid stations
    }

    // Check availability for all seats
    for (Passenger passenger : passengers) {
        String seatNumber = passenger.getSeatNumber();
        if (isSeatBooked(busId, seatNumber, journeyDate, newSourceOrder, newDestOrder)) {
            return null;  // Seat already booked
        }
    }

    // Prepare booking details
    String bookedTime = java.time.LocalDateTime.now().toString();
    Integer sourceDistance = jdbcTemplate.queryForObject(this.getDistanceSql, Integer.class, busId, sourceStation);
    Integer destDistance = jdbcTemplate.queryForObject(this.getDistanceSql, Integer.class, busId, destinationStation);
    double fare = Ticket.calculateFare(sourceDistance, destDistance);

    List<Ticket> tickets = new ArrayList<>();
    String groupId = Ticket.generateGroupId();

    for (Passenger passenger : passengers) {
        String seatNumber = passenger.getSeatNumber();
        String ticketId = Ticket.generateTicketId();

        jdbcTemplate.update(this.insertBookingSql, ticketId, groupId, busId, seatNumber, journeyDate, userId,
                            sourceStation, destinationStation, bookedTime, fare,
                            passenger.getPassengerName(), passenger.getGender(), passenger.getAge());

        tickets.add(new Ticket(ticketId, seatNumber,passenger.getPassengerName(), passenger.getGender(), passenger.getAge(), fare));
    }

    return new BookingSummary(
        groupId,
        busId,
        journeyDate,
        sourceStation,
        destinationStation,
        userId,
        passengers.size(),
        fare * passengers.size(),
        bookedTime,
        tickets
    );
}


    @SuppressWarnings("UseSpecificCatch")
    private int getStopOrder(String busId, String station) {
        try {
            Integer stopOrder = jdbcTemplate.queryForObject(this.getStopOrderSql, Integer.class, busId, station);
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

        List<SeatBooking> bookings = jdbcTemplate.query(this.checkBookingSql,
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

private boolean isSeatBooked(String busId, String seatNumber, String journeyDate, 
                             int newSourceOrder, int newDestOrder) {
    List<SeatBooking> existingBookings = jdbcTemplate.query(this.checkBookingSql,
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
            return true;
        }
    }
    return false;
}


}
