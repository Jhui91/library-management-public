package org.study.librarymanagement.admin.controller;


import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.service.AdminNotificationService;

@Slf4j
@Controller
@RequestMapping("/admin/notifications")
public class AdminNotificationController {

    @Autowired
    private AdminNotificationService adminNotificationService;

    @GetMapping
    public String notificationPage(){
        return "admin/notifications";
    }

    @GetMapping("/log")
    public String notificationLog(Model model) {
        model.addAttribute("notificationList", adminNotificationService.getNotificationLog());
        return "admin/notifications-log";
    }

    //연체 알림 일괄 발송
    @PostMapping("/overdue")
    @ResponseBody
    public String sendOverdueNotifications() {
        adminNotificationService.sendOverdueNotifications();
        return "success";
    }

    // 전체/개별 알림 발송
    @PostMapping
    @ResponseBody
    public String sendNotification(@RequestParam(required = false) String userId,
                                   @RequestParam String title,
                                   @RequestParam String message) {
        adminNotificationService.sendSystemNotification(userId, title, message);
        return "success";
    }
}
