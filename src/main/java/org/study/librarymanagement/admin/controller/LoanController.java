package org.study.librarymanagement.admin.controller;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.admin.dto.LoanDto;
import org.study.librarymanagement.admin.service.AdminLoanService;

import java.util.List;

@Slf4j
@Controller
@RequestMapping("/admin/loans")
@RequiredArgsConstructor
public class LoanController {

    @Autowired
    private AdminLoanService adminLoanService;

    //목록조회
    @GetMapping
    public String loanList(
        @RequestParam(required = false)String type,
        @RequestParam(required = false, name = "q") String keyword,
        Model model)
    {
        List<LoanDto> loanList = adminLoanService.getLoanList(type, keyword);
        int overdueCount = adminLoanService.getOverdueCount();

        model.addAttribute("loanList",loanList);
        model.addAttribute("overdueCount",overdueCount);
        model.addAttribute("type", type);
        model.addAttribute("keyword", keyword);

        return "admin/loans";

    }
    // 반납처리
    @PostMapping("/{loanId}/return")
    @ResponseBody
    public String returnLoan(@PathVariable Long loanId) {

        adminLoanService.returnLoan(loanId);
        return "success";
    }

    // 대출 등록
    @PostMapping("/loan")
    public String createLoan(
            @RequestParam String email,
            @RequestParam String isbn
    ) {

        adminLoanService.createLoan(email, isbn);

        return "redirect:/admin/loans";
    }
}
