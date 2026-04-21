package org.study.librarymanagement.admin.controller;

import jakarta.servlet.http.HttpSession;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.service.AdminReportService;

import java.util.Map;

@Slf4j
@Controller
@RequestMapping("/admin/reports")
public class ReportController {

    @Autowired
    private AdminReportService adminReportService;

    @GetMapping
    public String reportsList(@RequestParam(required = false) String status,
                              Model model) {
        model.addAttribute("reportList", adminReportService.getReportList(status));
        return "admin/reports";
    }

    @PostMapping("/{id}/status")
    @ResponseBody
    public Map<String, String> updateReportStatus(@PathVariable("id") String reportId,
                                                  @RequestParam String status,
                                                  @RequestParam(required = false) String note,
                                                  HttpSession session) {
        org.study.librarymanagement.user.vo.UserVO uvo =
                (org.study.librarymanagement.user.vo.UserVO) session.getAttribute("uvo");
        String adminId = uvo != null ? uvo.getUserId() : "0";

        if ("approved".equals(status)) {
            adminReportService.approveReport(reportId, note, adminId);
        } else if ("rejected".equals(status)) {
            adminReportService.rejectReport(reportId, note, adminId);
        }

        return Map.of("message", "처리되었습니다.");
    }
}
