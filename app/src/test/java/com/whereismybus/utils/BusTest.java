package com.whereismybus.utils;

import java.io.ByteArrayOutputStream;
import java.io.PrintStream;

import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.Test;

public class BusTest {

    @Test
    void testPrintDetails() {
        Bus bus = new Bus(101, "City Express");
        ByteArrayOutputStream outContent = new ByteArrayOutputStream();
        System.setOut(new PrintStream(outContent));
        bus.printDetails();

        String output = outContent.toString().trim();
        assertTrue(output.contains("Bus ID: 101") && output.contains("Name: City Express"));

        System.setOut(System.out);
    }
}
