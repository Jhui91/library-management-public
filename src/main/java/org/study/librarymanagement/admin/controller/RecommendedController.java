package org.study.librarymanagement.admin.controller;

import jakarta.servlet.http.HttpSession;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.dto.RecommendedDto;
import org.study.librarymanagement.admin.dto.saveRecommendedDto;
import org.study.librarymanagement.admin.service.AdminRecommendedService;

import java.util.List;

@Slf4j
@Controller
@RequestMapping("/admin/recommended")
public class RecommendedController {

    @Autowired
    private AdminRecommendedService adminRecommendedService;

    // 목록 조회
    @GetMapping
    public String recommendedList(Model model) {
        List<RecommendedDto> recommendedList = adminRecommendedService.getRecommendedList();
        model.addAttribute("recommendedList", recommendedList);
        return "admin/recommended";
    }

    // 등록
    @PostMapping
    public String createRecommended(@RequestParam Long bookId,
                                    @RequestParam String recType,
                                    @RequestParam Integer displayOrder,
                                    HttpSession session) {
        Long adminId = 89L;
        adminRecommendedService.createRecommended(bookId, recType, displayOrder, adminId);
        return "redirect:/admin/recommended";
    }
    // 노출 순서
    @PostMapping("/{recId}")
    public String updateRecommended(@PathVariable Long recId,
                                    @RequestParam Integer displayOrder,
                                    @RequestParam Integer isActive) {

        adminRecommendedService.updateRecommended(recId, displayOrder, isActive);
        return "redirect:/admin/recommended";
    }

    @PostMapping("/refresh-new")
    public String refreshNew() {
        Long adminId = 89L;
        adminRecommendedService.refreshNewRecommended(adminId);
        return "redirect:/admin/recommended";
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
    public String saveRecommended(@RequestBody saveRecommendedDto req) {
        Long adminId = 89L;
        adminRecommendedService.saveRecommended(req.getRecType(), req.getBookId(), adminId);
        return "ok";
    }
}
