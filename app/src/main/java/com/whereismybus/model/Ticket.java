
/*
 * Filename      : Ticket.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-03
 * Last Modified : 2025-08-03
 * Description   : Model class representing a bus ticket with booking details
 */

package com.whereismybus.model;

public class Ticket {

    private final Long ticketId;
    private final String busId;
    private final String seatNumber;
    private final String journeyDate;
    private final String sourceStation;
    private final String destinationStation;
    private final String userId;
    private final String bookedTime;

    public Ticket(Long ticketId, String busId, String seatNumber, String journeyDate,
                     String sourceStation, String destinationStation, String userId, String bookedTime) {
        this.ticketId = ticketId;
        this.busId = busId;
        this.seatNumber = seatNumber;
        this.journeyDate = journeyDate;
        this.sourceStation = sourceStation;
        this.destinationStation = destinationStation;
        this.userId = userId;
        this.bookedTime = bookedTime;
    }

    public Long getTicketId() { return ticketId; }
    public String getBusId() { return busId; }
    public String getSeatNumber() { return seatNumber; }
    public String getJourneyDate() { return journeyDate; }
    public String getSourceStation() { return sourceStation; }
    public String getDestinationStation() { return destinationStation; }
    public String getUserId() { return userId; }
    public String getBookedTime() { return bookedTime; }
}

