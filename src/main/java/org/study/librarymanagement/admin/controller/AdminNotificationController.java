package org.study.librarymanagement.admin.controller;


import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.service.AdminNotificationService;

import java.util.List;
import java.util.Map;

@Slf4j
@Controller
@RequestMapping("/admin/notifications")
public class AdminNotificationController {

    @Autowired
    private AdminNotificationService adminNotificationService;

    @GetMapping
    public String notificationPage(Model model){
        model.addAttribute("overdueUsers", adminNotificationService.getOverdueUserDetails());
        return "admin/notifications";
    }

    @GetMapping("/log")
    public String notificationLog(Model model) {
        model.addAttribute("notificationList", adminNotificationService.getNotificationLog());
        return "admin/notifications-log";
    }

    // 연체 알림 발송 — 전체 또는 선택한 userId 목록
    @PostMapping("/overdue")
    @ResponseBody
    public ResponseEntity<?> sendOverdueNotifications(
            @RequestBody(required = false) Map<String, Object> body) {
        if (body != null && body.containsKey("userIds")) {
            @SuppressWarnings("unchecked")
            List<String> userIds = (List<String>) body.get("userIds");
            for (String uid : userIds) {
                adminNotificationService.sendEventNotification(
                        uid, "loan_overdue", "도서 연체 알림",
                        "현재 대출 중인 도서가 연체되었습니다. 빠른 반납 부탁드립니다.",
                        null, "loan");
            }
        } else {
            adminNotificationService.sendOverdueNotifications();
        }
        return ResponseEntity.ok(Map.of("message", "발송 완료"));
    }

    // 전체/개별 시스템 알림 발송
    @PostMapping
    @ResponseBody
    public ResponseEntity<?> sendNotification(@RequestParam(required = false) String userId,
                                              @RequestParam String title,
                                              @RequestParam String message) {
        adminNotificationService.sendSystemNotification(userId, title, message);
        return ResponseEntity.ok(Map.of("message", "발송 완료"));
    }
}
