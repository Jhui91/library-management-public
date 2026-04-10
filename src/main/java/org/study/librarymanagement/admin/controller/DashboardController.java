package org.study.librarymanagement.admin.controller;

import jakarta.servlet.http.HttpSession;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.study.librarymanagement.admin.service.*;

@Slf4j
@Controller
@RequestMapping("/admin")
public class DashboardController {
    @Autowired
    private AdminBookService adminBookService;
    @Autowired
    private AdminLoanService adminLoanService;
    @Autowired
    private AdminUserService adminUserService;
    @Autowired
    private AdminRequestService adminRequestService;
    @Autowired
    private AdminEventService adminEventService;

    @GetMapping
    public String adminHome() {
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
//        if (session.getAttribute("loginUser") == null) {
//            return "redirect:/admin/login";
//        }
        model.addAttribute("totalBooks",adminBookService.getTotalBookCount());
        model.addAttribute("newBooksThisMonth",adminBookService.getNewBookCountThisMonth());
        model.addAttribute("currentLoans",adminLoanService.getCurrentLoanCount());
        model.addAttribute("overdueCount",adminLoanService.getOverdueCount());
        model.addAttribute("totalUsers",adminUserService.getTotalUserCount());
        model.addAttribute("newUsersThisMonth",adminUserService.getNewUserCountThisMonth());
        model.addAttribute("pendingCount",adminRequestService.getPendingTotalCount());


        //카테고리별 대출 차트
        model.addAttribute("loansByCategory", adminLoanService.getLoanCountByCategory());

        //요일별 이용자 수 차트
        model.addAttribute("usersByDayOfWeek",  adminUserService.getUserCountByDayOfWeek());

        //최근 신규 도서목록
        model.addAttribute("recentBooks",   adminBookService.getRecentBooks(4));

        //최근 공지사항 목록
        model.addAttribute("recentNotices", adminEventService.getRecentNotices(4));

        return "admin/dashboard";
    }
}