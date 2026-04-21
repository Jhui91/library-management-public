package org.study.librarymanagement.mypage.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.study.librarymanagement.report.service.AbsenceReportService;
import org.study.librarymanagement.user.vo.UserVO;

@Controller
@RequiredArgsConstructor
@RequestMapping("/mypage/reports")
public class MyReportController {
    private final AbsenceReportService absenceReportService;

    @GetMapping
    public String myReports(HttpSession session, Model model) {
        UserVO uvo = (UserVO) session.getAttribute("uvo");
        if (uvo == null) {
            return "redirect:/login";
        }
        Long userId = Long.parseLong(uvo.getUserId());
        model.addAttribute("reportList", absenceReportService.getMyReports(userId));
        return "mypage/reports";
    }
}
