/*
 * Filename      : BookingSummary.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-08
 * Last Modified : 2025-08-08
 * Description   : Model class for BookingSummary Response
 */

package com.whereismybus.model;

import java.util.List;

public class BookingSummary {
    private String groupId;
    private String busId;
    private String journeyDate;
    private String sourceStation;
    private String destinationStation;
    private String userId;
    private int totalSeats;
    private double totalFare;
    private String bookedTime;
    private List<Ticket> tickets;

    public BookingSummary(String groupId, String busId, String journeyDate,
                          String sourceStation, String destinationStation, String userId,
                          int totalSeats, double totalFare, String bookedTime,
                          List<Ticket> tickets) {
        this.groupId = groupId;
        this.busId = busId;
        this.journeyDate = journeyDate;
        this.sourceStation = sourceStation;
        this.destinationStation = destinationStation;
        this.userId = userId;
        this.totalSeats = totalSeats;
        this.totalFare = totalFare;
        this.bookedTime = bookedTime;
        this.tickets = tickets;
    }

    public String getGroupId() {
        return groupId;
    }

    public String getBusId() {
        return busId;
    }

    public String getJourneyDate() {
        return journeyDate;
    }

    public String getSourceStation() {
        return sourceStation;
    }

    public String getDestinationStation() {
        return destinationStation;
    }

    public String getUserId() {
        return userId;
    }

    public int getTotalSeats() {
        return totalSeats;
    }

    public double getTotalFare() {
        return totalFare;
    }

    public String getBookedTime() {
        return bookedTime;
    }

    public List<Ticket> getTickets() {
        return tickets;
    }

    public void setGroupId(String groupId) {
        this.groupId = groupId;
    }

    public void setBusId(String busId) {
        this.busId = busId;
    }

    public void setJourneyDate(String journeyDate) {
        this.journeyDate = journeyDate;
    }

    public void setSourceStation(String sourceStation) {
        this.sourceStation = sourceStation;
    }

    public void setDestinationStation(String destinationStation) {
        this.destinationStation = destinationStation;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public void setTotalSeats(int totalSeats) {
        this.totalSeats = totalSeats;
    }

    public void setTotalFare(double totalFare) {
        this.totalFare = totalFare;
    }

    public void setBookedTime(String bookedTime) {
        this.bookedTime = bookedTime;
    }

    public void setTickets(List<Ticket> tickets) {
        this.tickets = tickets;
    }
}
