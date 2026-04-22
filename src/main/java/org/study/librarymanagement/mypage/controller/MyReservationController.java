package org.study.librarymanagement.mypage.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.loan.service.LoanService;
import org.study.librarymanagement.reservation.service.ReservationService;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/mypage/reservations")
public class MyReservationController {

    private final ReservationService reservationService;
    private final LoanService loanService;

    @GetMapping
    public String myReservations(Model model, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) return "redirect:/user/login";
        Long userId = Long.parseLong(user.getUserId());
        model.addAttribute("reservationList", reservationService.getMyReservations(userId));
        return "mypage/reservations";
    }

    @PostMapping("/{id}")
    @ResponseBody
    public ResponseEntity<Map<String, String>> cancel(@PathVariable Long id, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) {
            return ResponseEntity.status(401).body(Map.of("message", "로그인이 필요합니다."));
        }
        Long userId = Long.parseLong(user.getUserId());
        reservationService.cancelReservation(userId, id);
        return ResponseEntity.ok(Map.of("message", "예약이 취소되었습니다."));
    }

    @PostMapping("/{id}/borrow")
    @ResponseBody
    public ResponseEntity<Map<String, String>> borrowReady(@PathVariable Long id, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) {
            return ResponseEntity.status(401).body(Map.of("message", "로그인이 필요합니다."));
        }
        Long userId = Long.parseLong(user.getUserId());
        loanService.requestBorrowFromReadyReservation(userId, id);
        return ResponseEntity.ok(Map.of("message", "예약 도서 대출 신청이 완료되었습니다."));
    }
}