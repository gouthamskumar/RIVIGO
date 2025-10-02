
/*
 * Filename      : Ticket.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-03
 * Last Modified : 2025-08-03
 * Description   : Model class representing a bus ticket with booking details
 */

package com.whereismybus.model;

import java.util.Random;
import java.util.UUID;

public class Ticket {

    private final String ticketId;
    private final String seatNumber;
    private final double fare;
    private final String passengerName;
    private final String gender;
    private final int age;


    public static final double RATE_PER_KM = 1.6;


    public Ticket(String ticketId,String seatNumber, String passengerName, String gender, int age, double fare) {
        this.ticketId           = ticketId;
        this.seatNumber         = seatNumber;
        this.fare               = fare;
        this.passengerName      = passengerName;
        this.gender             = gender;
        this.age                = age;
    }

    public String getTicketId() { return ticketId; }
    public String getSeatNumber() { return seatNumber; }
    public double getFare() { return fare; }
    public String getPassengerName() { return passengerName; }
    public String getGender() { return gender; }
    public int getAge() { return age; }

    public static String generateTicketId() {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
        String digits = "0123456789";
        Random random = new Random();
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 3; i++) 
        {
            sb.append(chars.charAt(random.nextInt(chars.length())));
        }
        for (int i = 0; i < 6; i++) 
        {
            sb.append(digits.charAt(random.nextInt(digits.length())));
        }
            return sb.toString();
    }

    public static double calculateFare(int sourceDistance, int destDistance)
    {
        return Math.round((destDistance - sourceDistance) * RATE_PER_KM);
    }

    public static String generateGroupId() 
    {
        return UUID.randomUUID().toString();
    }

}

