package org.study.librarymanagement.events.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class EventsController {
    @GetMapping("/events-list")
    public String eventList() {
        return "event/list";
    }

    @GetMapping("/events")
    public String eventCalendar() {
        return "event/calendar";
    }

    @GetMapping("/events/{id}")
    public String eventDetail(@PathVariable String id) {
        return "event/detail";
    }

    @GetMapping("/admin/events")
    public String adminEvents() {
        return "admin/events";
    }
}
