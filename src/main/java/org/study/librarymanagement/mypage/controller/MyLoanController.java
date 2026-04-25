package org.study.librarymanagement.mypage.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.loan.service.LoanService;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/mypage/loans")
public class MyLoanController {

    private final LoanService loanService;

    @GetMapping
    public String myLoans(Model model, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) return "redirect:/user/login";
        Long userId = Long.parseLong(user.getUserId());
        loanService.syncOverdueStatus();
        model.addAttribute("pendingLoans", loanService.getMyPendingLoans(userId));
        model.addAttribute("borrowingLoans", loanService.getMyBorrowingLoans(userId));
        return "mypage/loans";
    }

    @PostMapping("/{id}/extend")
    @ResponseBody
    public ResponseEntity<Map<String, String>> extend(@PathVariable Long id, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) {
            return ResponseEntity.status(401).body(Map.of("message", "로그인이 필요합니다."));
        }
        Long userId = Long.parseLong(user.getUserId());
        loanService.extendLoan(userId, id);
        return ResponseEntity.ok(Map.of("message", "대출 연장이 완료되었습니다."));
    }

    @PostMapping("/{id}/return")
    @ResponseBody
    public ResponseEntity<Map<String, String>> returnBook(@PathVariable Long id, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("uvo");
        if (user == null) {
            return ResponseEntity.status(401).body(Map.of("message", "로그인이 필요합니다."));
        }
        Long userId = Long.parseLong(user.getUserId());
        loanService.returnLoan(userId, id);
        return ResponseEntity.ok(Map.of("message", "반납 처리가 완료되었습니다."));
    }
}