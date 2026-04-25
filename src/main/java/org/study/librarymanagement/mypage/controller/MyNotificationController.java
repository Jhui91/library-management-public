package org.study.librarymanagement.mypage.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.service.AdminNotificationService;
import org.study.librarymanagement.admin.vo.notificationsVO;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.List;
import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/mypage/notifications")
public class MyNotificationController {

    private final AdminNotificationService adminNotificationService;

    /* 알림 목록 페이지 */
    @GetMapping
    public String notificationList(HttpSession session, Model model) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) return "redirect:/user/login";
        String userId = user.getUserId();
        List<notificationsVO> list = adminNotificationService.getUserNotifications(userId);
        model.addAttribute("notifications", list);
        return "mypage/notifications";
    }

    /* 헤더 배지용 JSON (읽지 않은 수 + 최근 목록) */
    @GetMapping("/api")
    @ResponseBody
    public ResponseEntity<?> getNotificationsJson(HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) return ResponseEntity.status(401).body("login required");
        String userId = user.getUserId();
        List<notificationsVO> list = adminNotificationService.getUserNotifications(userId);
        int unreadCount = adminNotificationService.getUnreadNotificationCount(userId);
        return ResponseEntity.ok(Map.of("notifications", list, "unreadCount", unreadCount));
    }

    /* 알림 읽음 처리 */
    @PostMapping("/{notiId}/read")
    @ResponseBody
    public ResponseEntity<?> markAsRead(@PathVariable Long notiId, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) return ResponseEntity.status(401).body("login required");
        adminNotificationService.markNotificationAsRead(notiId, Long.parseLong(user.getUserId()));
        return ResponseEntity.ok(Map.of("message", "읽음 처리되었습니다."));
    }

    /* 전체 읽음 처리 */
    @PostMapping("/read-all")
    @ResponseBody
    public ResponseEntity<?> markAllAsRead(HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) return ResponseEntity.status(401).body("login required");
        List<notificationsVO> list = adminNotificationService.getUserNotifications(user.getUserId());
        Long userId = Long.parseLong(user.getUserId());
        list.stream()
                .filter(n -> "0".equals(n.getIsRead()))
                .forEach(n -> adminNotificationService.markNotificationAsRead(
                        Long.parseLong(n.getNotiId()), userId));
        return ResponseEntity.ok(Map.of("message", "전체 읽음 처리되었습니다."));
    }
}
