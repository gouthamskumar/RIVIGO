/*
 * Filename      : BusController.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-02
 * Last Modified : 2025-08-03
 * Description   : Exposes REST APIs to retrieve bus details, routes, and station-wise arrivals 
 */

package com.whereismybus.controller;

import java.util.List;
import java.util.Map;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.whereismybus.utils.QueryManager;

@RestController
@RequestMapping("/api/bus")
public class BusController {

    private final QueryManager queryManager;

    public BusController(QueryManager queryManager) {
        this.queryManager = queryManager;
    }

    @GetMapping("/all")
    public List<Map<String, Object>> getAllBuses() {
        return queryManager.getAllBuses();
    }


    @GetMapping("/route/{busId}")
    public Map<String, Object> getRouteByBusId(@PathVariable String busId) {
        return queryManager.getRouteByBusNumber(busId);
    }


    @GetMapping("/station/{station}")
    public Map<String, Object> getBusesByStation(@PathVariable String station) {
        return queryManager.getBusesByStation(station);
    }

    @GetMapping("/between")
    public Map<String, Object> getBusesBetweenStations(
            @RequestParam String source,
            @RequestParam String destination) {
        return queryManager.getBusesBetweenStations(source, destination);
}

}
