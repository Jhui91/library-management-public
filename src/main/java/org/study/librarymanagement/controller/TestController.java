package org.study.librarymanagement.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

/**
 * TestController — 모든 JSP 페이지 이동 확인용 (뷰 반환만)
 *
 * URL 목록
 * ──────────────────────────────────────────────
 * [홈·검색]
 *   GET  /                          → book/home
 *   GET  /search                    → book/search
 *   GET  /search-results            → book/searchResults
 *   GET  /book/{id}                 → book/detail
 *
 * [인증]
 *   GET  /login                     → user/login
 *   GET  /join                      → user/join
 *
 * [마이페이지]
 *   GET  /mypage                    → mypage/index
 *   GET  /mypage/loans              → mypage/loans
 *   GET  /mypage/reservations       → mypage/reservations
 *   GET  /mypage/wishlist           → mypage/wishlist
 *   GET  /mypage/requests           → mypage/requests
 *   GET  /mypage/profile            → mypage/profile
 *
 * [공지·행사]
 *   GET  /notices                   → notice/list
 *   GET  /notice/{id}               → notice/detail
 *   GET  /events-list               → event/list
 *   GET  /events                    → event/calendar
 *   GET  /events/{id}               → event/detail
 *
 * [도서관 안내]
 *   GET  /about/greeting            → about/greeting
 *   GET  /about/history             → about/history
 *   GET  /about/hours               → about/hours
 *   GET  /about/directions          → about/directions
 *
 * [관리자]
 *   GET  /admin                     → admin/dashboard
 *   GET  /admin/books               → admin/books
 *   GET  /admin/users               → admin/users
 *   GET  /admin/loans               → admin/loans
 *   GET  /admin/events              → admin/events
 *   GET  /admin/reports             → admin/reports
 *   GET  /admin/requests            → admin/requests
 *
 * [에러]
 *   GET  /error/404                 → error/404
 *   GET  /error/500                 → error/500
 * ──────────────────────────────────────────────
 */
@Controller
public class TestController {

    /* ═══════════════════════════════════════
       홈 · 자료검색
       ═══════════════════════════════════════ */

    @GetMapping("/")
    public String home() {
        return "book/home";
    }

    @GetMapping("/search")
    public String search() {
        return "book/search";
    }

    @GetMapping("/search-results")
    public String searchResults() {
        return "book/searchResults";
    }

    @GetMapping("/book/{id}")
    public String bookDetail(@PathVariable String id) {
        return "book/detail";
    }

    /* ═══════════════════════════════════════
       인증
       ═══════════════════════════════════════ */

    @GetMapping("/login")
    public String login() {
        return "user/login";
    }

    @GetMapping("/join")
    public String join() {
        return "user/join";
    }

    /* ═══════════════════════════════════════
       마이페이지
       ═══════════════════════════════════════ */

    @GetMapping("/mypage")
    public String mypage() {
        return "mypage/index";
    }

    @GetMapping("/mypage/loans")
    public String mypageLoans() {
        return "mypage/loans";
    }

    @GetMapping("/mypage/reservations")
    public String mypageReservations() {
        return "mypage/reservations";
    }

    @GetMapping("/mypage/wishlist")
    public String mypageWishlist() {
        return "mypage/wishlist";
    }

    @GetMapping("/mypage/requests")
    public String mypageRequests() {
        return "mypage/requests";
    }

    @GetMapping("/mypage/profile")
    public String mypageProfile() {
        return "mypage/profile";
    }

    /* ═══════════════════════════════════════
       공지사항 · 행사
       ═══════════════════════════════════════ */

    @GetMapping("/notices")
    public String noticeList() {
        return "notice/list";
    }

    @GetMapping("/notice/{id}")
    public String noticeDetail(@PathVariable String id) {
        return "notice/detail";
    }

    @GetMapping("/events-list")
    public String eventList() {
        return "event/list";
    }

    @GetMapping("/events")
    public String eventCalendar() {
        return "event/calendar";
    }

    @GetMapping("/events/{id}")
    public String eventDetail(@PathVariable String id) {
        return "event/detail";
    }

    /* ═══════════════════════════════════════
       도서관 안내
       ═══════════════════════════════════════ */

    @GetMapping("/about/greeting")
    public String aboutGreeting() {
        return "about/greeting";
    }

    @GetMapping("/about/history")
    public String aboutHistory() {
        return "about/history";
    }

    @GetMapping("/about/hours")
    public String aboutHours() {
        return "about/hours";
    }

    @GetMapping("/about/directions")
    public String aboutDirections() {
        return "about/directions";
    }

    /* ═══════════════════════════════════════
       관리자
       ═══════════════════════════════════════ */

    @GetMapping("/admin")
    public String adminDashboard() {
        return "admin/dashboard";
    }

    @GetMapping("/admin/books")
    public String adminBooks() {
        return "admin/books";
    }

    @GetMapping("/admin/users")
    public String adminUsers() {
        return "admin/users";
    }

    @GetMapping("/admin/loans")
    public String adminLoans() {
        return "admin/loans";
    }

    @GetMapping("/admin/events")
    public String adminEvents() {
        return "admin/events";
    }

    @GetMapping("/admin/reports")
    public String adminReports() {
        return "admin/reports";
    }

    @GetMapping("/admin/requests")
    public String adminRequests() {
        return "admin/requests";
    }

    /* ═══════════════════════════════════════
       에러 페이지 (직접 확인용)
       ═══════════════════════════════════════ */

    @GetMapping("/error/404")
    public String error404() {
        return "error/404";
    }

    @GetMapping("/error/500")
    public String error500() {
        return "error/500";
    }
}