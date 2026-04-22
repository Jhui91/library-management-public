package org.study.librarymanagement.book.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.reservation.service.ReservationService;

import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/admin")
public class AdminLoanController {

    private final ReservationService reservationService;

    @GetMapping("/reservations")
    public String reservationManage(Model model) {
        model.addAttribute("waitingReservationList", reservationService.getWaitingReservationsForAdmin());
        return "admin/reservations";
    }

    @PostMapping("/reservations/{id}/ready")
    @ResponseBody
    public Map<String, String> markReady(@PathVariable Long id) {
        reservationService.markReady(id);
        return Map.of("message", "예약 도서를 준비 상태로 변경했습니다.");
    }

    @PostMapping("/reservations/{id}/complete")
    @ResponseBody
    public Map<String, String> completeReservation(@PathVariable Long id) {
        reservationService.completeReservation(id);
        return Map.of("message", "예약이 완료 처리되었습니다.");
    }
}