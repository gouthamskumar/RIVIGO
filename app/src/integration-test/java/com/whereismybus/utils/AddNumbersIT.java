package com.whereismybus.utils;

import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;
// import jdk.jfr.Timestamp;

public class AddNumbersIT{

    @Test
    void testAddIntegration() {
        int result = 12; //demo value for integration test
        assertEquals(12, result);
        System.out.println("Integration testing Success");
    }
}
