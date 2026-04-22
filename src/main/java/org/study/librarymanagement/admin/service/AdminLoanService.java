package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.dto.LoanDto;

import java.util.List;
import java.util.Map;

public interface AdminLoanService {
    int getCurrentLoanCount();
    int getOverdueCount();
    int getPendingCount();
    int getTotalCount();
    List<Map<String, Object>> getLoanCountByCategory();
    List<LoanDto> getLoanList(String status, String keyword);
    List<LoanDto> getPendingLoans();

    void returnLoan(Long loanId);

    void createLoan(String userEmail, String isbn);
}
