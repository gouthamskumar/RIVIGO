package com.whereismybus.utils;
public class Bus {
    int id;
    String name;

    public Bus(int id, String name) {
        this.id = id;
        this.name = name;
    }

    public void printDetails() {
        System.out.println("Bus ID: " + id + ", Name: " + name);
    }
}
