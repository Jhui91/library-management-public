package org.study.librarymanagement.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.study.librarymanagement.service.*;

@Slf4j
@Controller
@RequestMapping("/admin/dashboard")
public class DashboardController {
    @Autowired
    private BookService bookService;
    @Autowired
    private LoanService loanService;
    @Autowired
    private UserService userService;
    @Autowired
    private RequestService requestService;
    @Autowired
    private EventService eventService;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        if (session.getAttribute("loginUser") == null) {
            return "redirect:/admin/login";
        }
        model.addAttribute("totalBooks",bookService.getTotalBookCount());
        model.addAttribute("newBooksThisMonth",bookService.getNewBookCountThisMonth());
        model.addAttribute("currentLoans",loanService.getCurrentLoanCount());
        model.addAttribute("overdueCount",loanService.getOverdueCount());
        model.addAttribute("totalUsers",userService.getTotalUserCount());
        model.addAttribute("newUsersThisMonth",userService.getNewUserCountThisMonth());
        model.addAttribute("pendingCount",requestService.getPendingTotalCount());


        //카테고리별 대출 차트
        model.addAttribute("loansByCategory", loanService.getLoanCountByCategory());

        //요일별 이용자 수 차트
        model.addAttribute("usersByDayOfWeek",  userService.getUserCountByDayOfWeek());

        //최근 신규 도서목록
        model.addAttribute("recentBooks",   bookService.getRecentBooks(4));

        //최근 공지사항 목록
        model.addAttribute("recentNotices", eventService.getRecentNotices(4));

        return "admin/dashboard";
    }
}