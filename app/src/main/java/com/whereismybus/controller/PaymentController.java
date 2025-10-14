package com.whereismybus.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.Map;

@RestController
@RequestMapping("/api/payment")
public class PaymentController {
    @PostMapping
    public ResponseEntity<?> processPayment(@RequestBody Map<String, Object> paymentData) {
        // Mock payment processing logic
        // In a real app, integrate with a payment gateway here
        boolean success = true;
        return ResponseEntity.ok(Map.of("success", success));
    }
}
