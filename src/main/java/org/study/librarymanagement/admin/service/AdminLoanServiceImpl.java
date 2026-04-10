package org.study.librarymanagement.admin.service;

import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.dto.LoanDto;
import org.study.librarymanagement.admin.mapper.AdminLoanMapper;

import java.util.List;
import java.util.Map;

@Service
public class AdminLoanServiceImpl implements AdminLoanService {

    private final AdminLoanMapper adminLoanMapper;

    public AdminLoanServiceImpl(AdminLoanMapper loanMapper) {
        this.adminLoanMapper = loanMapper;
    }

    @Override
    public int getCurrentLoanCount() {
        return adminLoanMapper.countCurrentLoans();
    }

    @Override
    public int getOverdueCount() {
        return adminLoanMapper.countOverdue();
    }

    @Override
    public List<Map<String, Object>> getLoanCountByCategory() {
        return adminLoanMapper.selectLoanCountByCategory();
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
