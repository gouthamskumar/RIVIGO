
/*
 * Filename      : SeatBooking.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-03
 * Last Modified : 2025-08-03
 * Description   : Model class representing seat booking information
 */

package com.whereismybus.model;

public class SeatBooking {

    private Long id;
    private String busId;
    private String seatNumber;
    private String journeyDate;
    private boolean isOccupied = true;
    private String userId;
    private String bookedTime;
    private String sourceStation;
    private String destinationStation;

    public SeatBooking() {
    }

    public SeatBooking(String busId, String seatNumber, String journeyDate, String userId,
                       String sourceStation, String destinationStation) {
        this.busId = busId;
        this.seatNumber = seatNumber;
        this.journeyDate = journeyDate;
        this.userId = userId;
        this.sourceStation = sourceStation;
        this.destinationStation = destinationStation;
        this.isOccupied = true;
    }

    public SeatBooking(Long id, String busId, String seatNumber, String journeyDate, boolean isOccupied,
                       String userId, String bookedTime, String sourceStation, String destinationStation) {
        this.id = id;
        this.busId = busId;
        this.seatNumber = seatNumber;
        this.journeyDate = journeyDate;
        this.isOccupied = isOccupied;
        this.userId = userId;
        this.bookedTime = bookedTime;
        this.sourceStation = sourceStation;
        this.destinationStation = destinationStation;
    }


    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getBusId() {
        return busId;
    }

    public void setBusId(String busId) {
        this.busId = busId;
    }

    public String getSeatNumber() {
        return seatNumber;
    }

    public void setSeatNumber(String seatNumber) {
        this.seatNumber = seatNumber;
    }

    public String getJourneyDate() {
        return journeyDate;
    }

    public void setJourneyDate(String journeyDate) {
        this.journeyDate = journeyDate;
    }

    public boolean isOccupied() {
        return isOccupied;
    }

    public void setOccupied(boolean isOccupied) {
        this.isOccupied = isOccupied;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getBookedTime() {
        return bookedTime;
    }

    public void setBookedTime(String bookedTime) {
        this.bookedTime = bookedTime;
    }

    public String getSourceStation() {
        return sourceStation;
    }

    public void setSourceStation(String sourceStation) {
        this.sourceStation = sourceStation;
    }

    public String getDestinationStation() {
        return destinationStation;
    }

    public void setDestinationStation(String destinationStation) {
        this.destinationStation = destinationStation;
    }
}
