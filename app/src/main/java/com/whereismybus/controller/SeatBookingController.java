/*
 * Filename      : SeatBookingController.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-03
 * Last Modified : 2025-08-03
 * Description   : Exposes REST APIs to retrieve Seat Availability and Execute Seat Booking
 */

package com.whereismybus.controller;

import java.util.List;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.whereismybus.model.BookingSummary;
import com.whereismybus.model.Passenger;
import com.whereismybus.utils.SeatBookingService;

@RestController
@RequestMapping("/api/seat")
public class SeatBookingController {

    private final SeatBookingService seatBookingService;

    public SeatBookingController(SeatBookingService seatBookingService) {
        this.seatBookingService = seatBookingService;
    }

    // -------------------------
    // 1. Get Seat Availability
    // -------------------------
    @GetMapping("/availability")
    public List<Map<String, Object>> getSeatAvailability(
        @RequestParam String busId,
        @RequestParam String journeyDate,
        @RequestParam String sourceStation,
        @RequestParam String destinationStation) {
    
    return seatBookingService.getSeatAvailability(busId, journeyDate, sourceStation, destinationStation);
}

    // -------------------------
    // 2. Book a Seat
    // -------------------------
    @PostMapping("/book")
    public ResponseEntity<?> bookSeats(
        @RequestParam String busId,
        @RequestParam String journeyDate,
        @RequestParam String userId,
        @RequestParam String sourceStation,
        @RequestParam String destinationStation,
        @RequestBody List<Passenger> passengers) {

        BookingSummary summary = seatBookingService.bookSeats(
            busId, passengers, journeyDate, userId, sourceStation, destinationStation
        );

        if (summary == null || summary.getTickets() == null || summary.getTickets().isEmpty()) {
            return ResponseEntity.status(HttpStatus.CONFLICT)
                    .body("One or more seats are already booked or stations are invalid.");
        }

        return ResponseEntity.ok(summary);
    }


}

