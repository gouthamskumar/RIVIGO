/*
 * Filename      : Passenger.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-08
 * Last Modified : 2025-08-03
 * Description   : Model class Storing Passenger Details
 */

package com.whereismybus.model;

public class Passenger {
    private String seatNumber;
    private String passengerName;
    private String gender;
    private int age;

    public Passenger() {}

    public Passenger(String seatNumber, String passengerName, String gender, int age) {
        this.seatNumber = seatNumber;
        this.passengerName = passengerName;
        this.gender = gender;
        this.age = age;
    }

    public String getSeatNumber() {
        return seatNumber;
    }

    public void setSeatNumber(String seatNumber) {
        this.seatNumber = seatNumber;
    }

    public String getPassengerName() {
        return passengerName;
    }

    public void setPassengerName(String passengerName) {
        this.passengerName = passengerName;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }
}

