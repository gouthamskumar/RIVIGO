package com.whereismybus;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.PrintStream;

import static org.junit.jupiter.api.Assertions.assertTrue;
import org.junit.jupiter.api.Test;

public class AppTest {

    @Test
    void testMainApp() {
        String simulatedInput = "1\n0\n";
        System.setIn(new ByteArrayInputStream(simulatedInput.getBytes()));

        ByteArrayOutputStream outContent = new ByteArrayOutputStream();
        System.setOut(new PrintStream(outContent));

        App.main(null);

        String output = outContent.toString();
        assertTrue(output.contains("Where Is My Bus"));
        assertTrue(output.contains("Show all buses"));
        assertTrue(output.contains("Exiting"));

        System.setOut(System.out);
        System.out.println("Captured Output:\n" + output);
    }
}
