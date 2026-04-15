package org.study.librarymanagement.mypage.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.loan.service.LoanService;
import org.study.librarymanagement.reservation.service.ReservationService;

import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/mypage/reservations")
public class MyReservationController {

    private final ReservationService reservationService;
    private final LoanService loanService;

    @GetMapping
    public String myReservations(Model model) {
        Long userId = 1L; // 임시
        model.addAttribute("reservationList", reservationService.getMyReservations(userId));
        return "mypage/reservations";
    }

    @PostMapping("/{id}")
    @ResponseBody
    public Map<String, String> cancel(@PathVariable Long id) {
        Long userId = 1L; // 임시
        reservationService.cancelReservation(userId, id);
        return Map.of("message", "예약이 취소되었습니다.");
    }

    @PostMapping("/{id}/borrow")
    @ResponseBody
    public Map<String, String> borrowReady(@PathVariable Long id) {
        Long userId = 1L; // 임시
        loanService.requestBorrowFromReadyReservation(userId, id);
        return Map.of("message", "예약 도서 대출 신청이 완료되었습니다.");
    }
}