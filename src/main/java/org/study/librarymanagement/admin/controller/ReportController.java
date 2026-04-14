package org.study.librarymanagement.admin.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.service.AdminReportService;

@Slf4j
@Controller
@RequestMapping("/admin/reports")
@RequiredArgsConstructor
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
    public String updateReportStatus(@PathVariable("id") String reportId,
                                     @RequestParam String status,
                                     @RequestParam(required = false) String note,
                                     HttpSession session) {
         String adminUserId = "77";

        if ("approved".equals(status)) {
            adminReportService.approveReport(reportId, note, adminUserId);
        } else if ("rejected".equals(status)) {
            adminReportService.rejectReport(reportId, note, adminUserId);
        }

        return "ok";

    }
}
