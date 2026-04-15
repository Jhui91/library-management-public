package org.study.librarymanagement.mypage.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.loan.service.LoanService;

import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/mypage/loans")
public class MyLoanController {

    private final LoanService loanService;

    @GetMapping
    public String myLoans(Model model) {
        Long userId = 1L; // 임시
        model.addAttribute("pendingLoans", loanService.getMyPendingLoans(userId));
        model.addAttribute("borrowingLoans", loanService.getMyBorrowingLoans(userId));
        return "mypage/loans";
    }

    @PostMapping("/{id}/extend")
    @ResponseBody
    public Map<String, String> extend(@PathVariable Long id) {
        Long userId = 1L; // 임시
        loanService.extendLoan(userId, id);
        return Map.of("message", "대출 연장이 완료되었습니다.");
    }
}