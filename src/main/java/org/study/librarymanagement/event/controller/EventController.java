package org.study.librarymanagement.event.controller;

import jakarta.servlet.http.HttpSession;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.event.service.EventService;
import org.study.librarymanagement.event.vo.EventVO;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Controller
public class EventController {

    @Autowired
    private EventService eventService;

    @Value("${file.upload.path}")
    private String uploadPath;

    private String getUploadPath() {
        return System.getProperty("user.dir").replace("\\", "/") + "/" + uploadPath;
    }

    // 사용자 — 행사 목록
    @GetMapping("/events-list")
    public String eventList(@RequestParam(required = false) String status,
                            @RequestParam(required = false) String q,
                            @RequestParam(defaultValue = "1") int page,
                            @RequestParam(defaultValue = "9") int size,
                            Model model
    ) {
        Map<String, Object> params = new HashMap<>();
        params.put("status", status);
        params.put("q", q);
        params.put("limit", size);
        params.put("offset", (page - 1) * size);

        List<EventVO> eventList  = eventService.selectEventList(params);
        int totalCount = eventService.selectEventCount(params);
        int totalPages = (int) Math.ceil((double) totalCount / size);

        int pageBlock = 5;
        int startPage = ((page - 1) / pageBlock) * pageBlock + 1;
        int endPage = Math.min(startPage + pageBlock - 1, totalPages);

        model.addAttribute("eventList", eventList);
        model.addAttribute("totalCount", totalCount);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("currentPage", page);
        model.addAttribute("startPage", startPage);
        model.addAttribute("endPage", endPage);
        model.addAttribute("status", status);
        model.addAttribute("q", q);
        model.addAttribute("size", size);
        return "event/list";
    }

    // 사용자 — 행사 상세
    @GetMapping("/events/{eventId}")
    public String eventDetail(@PathVariable Long eventId, Model model) {
        EventVO event = eventService.selectEventDetail(eventId);
        if (event == null) {
            return "redirect:/events-list";
        }
        model.addAttribute("event", event);
        return "event/detail";
    }

    // 관리자 — 행사 목록
    @GetMapping("/admin/events")
    public String adminEventList(@RequestParam(required = false) String q,
                                 @RequestParam(required = false) String isActive,
                                 @RequestParam(defaultValue = "1") int page,
                                 @RequestParam(defaultValue = "10") int size,
                                 Model model
    ) {
        Map<String, Object> params = new HashMap<>();
        params.put("q", q);
        params.put("isActive", isActive);
        params.put("limit", size);
        params.put("offset", (page - 1) * size);

        List<EventVO> eventList = eventService.selectAdminEventList(params);
        int totalCount = eventService.selectAdminEventCount(params);
        int totalPages = (int) Math.ceil((double) totalCount / size);

        model.addAttribute("eventList", eventList);
        model.addAttribute("totalCount", totalCount);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("currentPage", page);
        model.addAttribute("q", q);
        model.addAttribute("isActive", isActive);
        return "admin/events";
    }

    // 관리자 — 행사 등록 처리
    @PostMapping("/admin/events/insert")
    @ResponseBody
    public Map<String, Object> adminInsert(EventVO eventVO, HttpSession session) {
        Map<String, Object> result = new HashMap<>();
        try {
            // 등록자 세팅
            Object loginUser = session.getAttribute("loginUser");
            if (loginUser != null) {
                try {
                    Long userId = (Long) loginUser.getClass()
                            .getMethod("getUserId").invoke(loginUser);
                    eventVO.setCreatedBy(userId);
                } catch (Exception ignored) {}
            }

            int cnt = eventService.insertEvent(eventVO, uploadPath);
            if (cnt > 0) {
                result.put("result", "success");
                result.put("message", "등록되었습니다.");
            } else {
                result.put("result", "fail");
                result.put("message", "등록에 실패했습니다.");
            }
        } catch (Exception e) {
            log.error("행사 등록 오류: {}", e.getMessage());
            result.put("result", "fail");
            result.put("message", "오류: " + e.getMessage());
        }
        return result;
    }

    // 관리자 — 수정 폼 데이터 로드
    @PostMapping("/admin/events/editForm")
    @ResponseBody
    public Map<String, Object> adminEditForm(@RequestParam Long eventId) {
        Map<String, Object> result = new HashMap<>();
        EventVO event = eventService.selectEventForEdit(eventId);
        if (event != null) {
            result.put("result", "success");
            result.put("event", event);
        } else {
            result.put("result", "fail");
            result.put("message", "행사 정보를 찾을 수 없습니다.");
        }
        return result;
    }

    // 관리자 — 행사 수정 처리
    @PostMapping("/admin/events/update")
    @ResponseBody
    public Map<String, Object> adminUpdate(EventVO eventVO) {
        Map<String, Object> result = new HashMap<>();
        try {
            int cnt = eventService.updateEvent(eventVO, uploadPath);
            if (cnt > 0) {
                result.put("result", "success");
                result.put("message", "수정되었습니다.");
            } else {
                result.put("result", "fail");
                result.put("message", "수정에 실패했습니다.");
            }
        } catch (Exception e) {
            log.error("행사 수정 오류: {}", e.getMessage());
            result.put("result", "fail");
            result.put("message", "오류: " + e.getMessage());
        }
        return result;
    }

    // 관리자 — 행사 삭제 처리
    @PostMapping("/admin/events/delete")
    @ResponseBody
    public Map<String, Object> adminDelete(@RequestParam Long eventId) {
        Map<String, Object> result = new HashMap<>();
        try {
            int cnt = eventService.deleteEvent(eventId);
            if (cnt > 0) {
                result.put("result", "success");
                result.put("message", "삭제되었습니다.");
            } else {
                result.put("result", "fail");
                result.put("message", "삭제에 실패했습니다.");
            }
        } catch (Exception e) {
            log.error("행사 삭제 오류: {}", e.getMessage());
            result.put("result", "fail");
            result.put("message", "오류: " + e.getMessage());
        }
        return result;
    }
}
