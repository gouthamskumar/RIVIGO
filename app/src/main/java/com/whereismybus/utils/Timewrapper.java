
/*
 * Filename      : TimeWrapper.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-02
 * Last Modified : 2025-08-03
 * Description   : Utility for time conversion and duration calculation.
 */

package com.whereismybus.utils;

import org.springframework.stereotype.Component;

@Component
public class TimeWrapper {


    public int convertToMinutes(String timeStr) {
        
        timeStr = timeStr.toUpperCase().trim().replaceAll("\\s+", "");
        int hour = Integer.parseInt(timeStr.substring(0, 2));
        int minute = Integer.parseInt(timeStr.substring(3, 5));
        String ampm = timeStr.substring(5);

        if (ampm.equals("PM") && hour != 12) {
            hour += 12;
        } else if (ampm.equals("AM") && hour == 12) {
            hour = 0;
        }
        return hour * 60 + minute;
    }

    public String calculateTimeDifference(String departure, String arrival) {

        int depMinutes = convertToMinutes(departure);
        int arrMinutes = convertToMinutes(arrival);

        if (arrMinutes < depMinutes) {
            arrMinutes += 24 * 60; // handle overnight trips
        }

        int totalMinutes = arrMinutes - depMinutes;
        int hours = totalMinutes / 60;
        int minutes = totalMinutes % 60;
        return String.format("%02d hr %02d min", hours, minutes);
    }

}
