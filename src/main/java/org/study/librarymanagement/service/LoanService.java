package org.study.librarymanagement.service;

import org.study.librarymanagement.dto.LoanDto;

import java.util.List;
import java.util.Map;

public interface LoanService {
    int getCurrentLoanCount();
    int getOverdueCount();
    List<Map<String, Object>> getLoanCountByCategory();
    List<LoanDto> getLoanList(String type, String keyword);

    void returnLoan(Long loanId);

    void createLoan(String userEmail, String isbn);
}
