
/*
 * Filename      : Bus.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-02
 * Last Modified : 2025-08-02
 * Description   : Model class representing a bus entity.
 */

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
