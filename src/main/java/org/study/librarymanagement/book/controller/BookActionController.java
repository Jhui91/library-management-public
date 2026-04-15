package org.study.librarymanagement.book.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.loan.service.LoanService;
import org.study.librarymanagement.reservation.service.ReservationService;

import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/book")
public class BookActionController {

    private final LoanService loanService;
    private final ReservationService reservationService;

    @PostMapping("/{id}/borrow")
    public Map<String, String> borrow(@PathVariable Long id) {
        Long userId = 1L; // 임시. 나중에 로그인 사용자로 교체
        loanService.requestBorrow(userId, id);
        return Map.of("message", "대출 신청이 완료되었습니다.");
    }

    @PostMapping("/{id}/reserve")
    public Map<String, String> reserve(@PathVariable Long id) {
        Long userId = 1L; // 임시
        reservationService.requestReservation(userId, id);
        return Map.of("message", "예약 신청이 완료되었습니다.");
    }
}