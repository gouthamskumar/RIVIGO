
/*
 * Filename      : App.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-07-27
 * Last Modified : 2025-08-02
 * Description   : Main entry point for the Where Is My Bus application.
 */

package com.whereismybus;

import java.util.Scanner;

import com.whereismybus.utils.DatabaseManager;
import com.whereismybus.utils.QueryManager;

public class App {
    public static void main(String[] args) {
        int choice;
        DatabaseManager dbManager = new DatabaseManager();
        QueryManager queryManager = new QueryManager(dbManager);
        try (Scanner sc = new Scanner(System.in)) {
            do {
                System.out.println("\nWhere Is My Bus");
                System.out.println("1. Show all buses");
                System.out.println("2. Show route by bus number");
                System.out.println("3. Show buses by station name");
                System.out.println("4. Show buses between two stations");
                System.out.println("0. Exit");
                System.out.print("Enter choice: ");
                choice = sc.nextInt();
                sc.nextLine();

                switch (choice) {
                    case 1 -> queryManager.showAllBuses();
                    case 2 -> {
                        System.out.print("Enter bus number: ");
                        String busNo = sc.nextLine();
                        queryManager.showRouteByBusNumber(busNo);
                    }
                    case 3 -> {
                        System.out.print("Enter station name: ");
                        String station = sc.nextLine();
                        queryManager.showBusesByStation(station);
                    }
                    case 4 -> {
                        System.out.print("Enter starting station: ");
                        String stationA = sc.nextLine();
                        System.out.print("Enter destination station: ");
                        String stationB = sc.nextLine();
                        queryManager.showBusesBetweenStations(stationA, stationB);
                    }
                    case 0 -> System.out.println("Exiting...");
                    default -> System.out.println("Invalid choice.");
                }
            } while (choice != 0);
        }
    }
}
