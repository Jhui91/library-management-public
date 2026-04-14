package org.study.librarymanagement.event.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.study.librarymanagement.event.service.AdminEventService;
import org.study.librarymanagement.event.vo.AdminEventVO;


import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;
import java.util.List;

@Slf4j
@Controller
@RequestMapping("/admin/events")
public class AdminEventController {

    @Autowired
    private AdminEventService eventService;
    @PostMapping
    public String createEvent(
            @RequestParam(value = "imageFile", required = false) MultipartFile file
    ) {
        if (file != null && !file.isEmpty()) {
            // 파일이 있을 때만 처리
        }
        return "redirect:/admin/events";
    }


    @GetMapping
    public String listEvents(@RequestParam(value = "q", defaultValue = "") String keyword,
                             Model model) {
        List<AdminEventVO> eventList = eventService.getEventList(keyword);
        model.addAttribute("eventList", eventList);
        model.addAttribute("keyword", keyword);
        return "admin/events";
    }
    // 수정 버튼 클릭 시: 수정 폼으로 이동
    @GetMapping("/{eventId}/edit")
    public String editForm(@PathVariable("eventId") Long eventId, Model model) {
        // 1. 기존 데이터 조회
        AdminEventVO event = eventService.getEventById(eventId);

        // 2. 모델에 데이터 담기
        model.addAttribute("event", event);
        model.addAttribute("isEdit", true); // 수정 모드임을 표시

        // 3. events.jsp를 재활용하거나 별도의 form.jsp로 보냄
        return "admin/eventsForm";
    }

    // 수정 완료 버튼 클릭 시: DB 업데이트 처리
    @PostMapping("/event/update")
    public String update(@ModelAttribute AdminEventVO eventVO) {
        eventService.updateEvent(eventVO);
        return "redirect:/admin/events";
    }

    @DeleteMapping("/{eventId}")
    @ResponseBody
    public ResponseEntity<String> deleteEvent(@PathVariable Long eventId) {
        try {
            eventService.deleteEvent(eventId);
            return ResponseEntity.ok("success");
        } catch (Exception e) {
            return ResponseEntity.status(500).body("fail");
        }
    }
    // 행사 목록
    @GetMapping("/events-list")
    public String eventList(Model model) {
        List<AdminEventVO> eventList = eventService.getEventList(null);
        eventList.forEach(ev -> ev.setDday(calcDday(ev.getEndAt())));
        model.addAttribute("eventList", eventList);
        return "event/list";
    }

    // 행사 상세 ← 핵심
    @GetMapping("/{eventId}")
    public String eventDetail(@PathVariable Long eventId, Model model) {
        AdminEventVO event = eventService.getEventById(eventId);

        if (event != null) {
            event.setDday(calcDday(event.getEndAt()));
        }
        log.info("event: {}", event);
        model.addAttribute("event", event); // JSP의 ${event.xxx} 와 일치
        return "event/detail";
    }

    private long calcDday(String dateStr) {
        if (dateStr == null || dateStr.length() < 10) return -1;
        try {
            LocalDate endDate = LocalDate.parse(
                    dateStr.substring(0, 10),
                    DateTimeFormatter.ofPattern("yyyy-MM-dd")
            );
            return ChronoUnit.DAYS.between(LocalDate.now(), endDate);
        } catch (Exception e) {
            return -1;
        }
    }



}