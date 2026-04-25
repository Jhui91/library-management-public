package org.study.librarymanagement.admin.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.dto.LoanDto;
import org.study.librarymanagement.admin.service.AdminLoanService;
import org.study.librarymanagement.loan.service.LoanService;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/admin/loans")
public class LoanController {

    private final AdminLoanService adminLoanService;
    private final LoanService loanService;

    @GetMapping
    public String loanList(
            @RequestParam(required = false) String status,
            @RequestParam(required = false, name = "q") String keyword,
            Model model) {

        loanService.syncOverdueStatus();
        List<LoanDto> pendingList = adminLoanService.getPendingLoans();
        List<LoanDto> loanList    = adminLoanService.getLoanList(status, keyword);

        Map<String, Integer> stats = new HashMap<>();
        stats.put("total",   adminLoanService.getTotalCount());
        stats.put("pending", adminLoanService.getPendingCount());
        stats.put("active",  adminLoanService.getCurrentLoanCount());
        stats.put("overdue", adminLoanService.getOverdueCount());

        model.addAttribute("pendingList", pendingList);
        model.addAttribute("loanList",    loanList);
        model.addAttribute("stats",       stats);
        model.addAttribute("status",      status);
        model.addAttribute("keyword",     keyword);

        return "admin/loans";
    }

    @PostMapping("/{loanId}/approve")
    @ResponseBody
    public ResponseEntity<Map<String, String>> approveLoan(@PathVariable Long loanId) {
        loanService.approveLoan(loanId);
        return ResponseEntity.ok(Map.of("message", "대출이 승인되었습니다."));
    }

    @PostMapping("/{loanId}/reject")
    @ResponseBody
    public ResponseEntity<Map<String, String>> rejectLoan(@PathVariable Long loanId) {
        loanService.rejectLoan(loanId);
        return ResponseEntity.ok(Map.of("message", "대출 신청이 거절되었습니다."));
    }

    @PostMapping("/{loanId}/return")
    @ResponseBody
    public ResponseEntity<Map<String, String>> returnLoan(@PathVariable Long loanId) {
        adminLoanService.returnLoan(loanId);
        return ResponseEntity.ok(Map.of("message", "반납 처리되었습니다."));
    }

    @PostMapping
    public String createLoan(@RequestParam String userEmail, @RequestParam String isbn) {
        adminLoanService.createLoan(userEmail, isbn);
        return "redirect:/admin/loans";
    }
}
