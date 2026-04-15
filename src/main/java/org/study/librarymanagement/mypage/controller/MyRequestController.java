package org.study.librarymanagement.mypage.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.request.entity.BookRequest;
import org.study.librarymanagement.request.service.BookRequestService;

import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/mypage/requests")
public class MyRequestController {

    private final BookRequestService bookRequestService;

    @GetMapping
    public String requests(Model model) {
        Long userId = 1L; // 임시
        model.addAttribute("requestList", bookRequestService.getMyRequests(userId));
        return "mypage/requests";
    }

    @PostMapping
    @ResponseBody
    public Map<String, String> submit(@ModelAttribute BookRequest request) {
        Long userId = 1L; // 임시
        bookRequestService.submitRequest(request, userId);
        return Map.of("message", "희망도서 신청이 완료되었습니다.");
    }
}