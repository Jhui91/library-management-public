package org.study.librarymanagement.admin.service;

import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.dto.LoanDto;
import org.study.librarymanagement.admin.mapper.LoanMapper;

import java.util.List;
import java.util.Map;

@Service
public class LoanServiceImpl implements LoanService{

    private final LoanMapper loanMapper;

    public LoanServiceImpl(LoanMapper loanMapper) {
        this.loanMapper = loanMapper;
    }

    @Override
    public int getCurrentLoanCount() {
        return loanMapper.countCurrentLoans();
    }

    @Override
    public int getOverdueCount() {
        return loanMapper.countOverdue();
    }

    @Override
    public List<Map<String, Object>> getLoanCountByCategory() {
        return loanMapper.selectLoanCountByCategory();
    }

    @Override
    public List<LoanDto> getLoanList(String type, String keyword) {
        return List.of();
    }

    @Override
    public void returnLoan(Long loanId) {

    }

    @Override
    public void createLoan(String userEmail, String isbn) {

    }
}
