package org.study.librarymanagement.admin.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.dto.RecommendedDto;
import org.study.librarymanagement.admin.dto.saveRecommendedDto;
import org.study.librarymanagement.admin.service.AdminRecommendedService;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.List;
import java.util.Map;

@Slf4j
@Controller
@RequiredArgsConstructor
@RequestMapping("/admin/recommended")
public class RecommendedController {

    private final AdminRecommendedService adminRecommendedService;

    private Long adminId(HttpSession session) {
        UserVO uvo = (UserVO) session.getAttribute("uvo");
        if (uvo == null) return 0L;
        try { return Long.parseLong(uvo.getUserId()); } catch (NumberFormatException e) { return 0L; }
    }

    // 관리 페이지
    @GetMapping
    public String recommendedPage(Model model) {
        return "admin/recommended";
    }

    // 타입별 현재 목록 (AJAX)
    @GetMapping("/list")
    @ResponseBody
    public List<RecommendedDto> listByType(@RequestParam String type) {
        return adminRecommendedService.getByType(type);
    }

    // 검색
    @GetMapping("/search")
    @ResponseBody
    public List<RecommendedDto> searchBooks(@RequestParam("q") String keyword) {
        return adminRecommendedService.searchBooks(keyword);
    }

    //저장
    @PostMapping("/save")
    @ResponseBody
    public Map<String, String> saveRecommended(@RequestBody saveRecommendedDto req,
                                               HttpSession session) {
        adminRecommendedService.saveRecommended(req.getRecType(), req.getBookIds(), adminId(session));
        return Map.of("message", "저장되었습니다.");
    }

    // 신작 자동 갱신
    @PostMapping("/refresh-new")
    @ResponseBody
    public Map<String, String> refreshNew(HttpSession session) {
        adminRecommendedService.refreshNewRecommended(adminId(session));
        return Map.of("message", "신작 도서가 갱신되었습니다.");
    }
}
