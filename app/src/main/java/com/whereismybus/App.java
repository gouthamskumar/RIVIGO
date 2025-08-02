package com.whereismybus;
import java.util.Scanner;

import com.whereismybus.utils.DatabaseManager;
public class App{
    public static void main(String[] args) {
        int choice;

        try (Scanner sc = new Scanner(System.in)) {
            do {
                System.out.println("\nWhere Is My Bus");
                System.out.println("1. Show all buses");
                System.out.println("0. Exit");
                System.out.print("Enter choice: ");
                choice = sc.nextInt();

                switch (choice) {
                    case 1 -> DatabaseManager.showAllBuses();
                    case 0 -> System.out.println("Exiting...");
                    default -> System.out.println("Invalid choice.");
                }
            } while (choice != 0);
        }
    }
}
