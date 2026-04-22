package org.study.librarymanagement.book.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.loan.service.LoanService;
import org.study.librarymanagement.reservation.service.ReservationService;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/book")
public class BookActionController {

    private final LoanService loanService;
    private final ReservationService reservationService;

    @PostMapping("/{id}/borrow")
    public ResponseEntity<Map<String, String>> borrow(@PathVariable Long id, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) {
            return ResponseEntity.status(401).body(Map.of("message", "로그인이 필요합니다."));
        }
        Long userId = Long.parseLong(user.getUserId());
        loanService.requestBorrow(userId, id);
        return ResponseEntity.ok(Map.of("message", "대출 신청이 완료되었습니다."));
    }

    @PostMapping("/{id}/reserve")
    public ResponseEntity<Map<String, String>> reserve(@PathVariable Long id, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) {
            return ResponseEntity.status(401).body(Map.of("message", "로그인이 필요합니다."));
        }
        Long userId = Long.parseLong(user.getUserId());
        reservationService.requestReservation(userId, id);
        return ResponseEntity.ok(Map.of("message", "예약 신청이 완료되었습니다."));
    }
}