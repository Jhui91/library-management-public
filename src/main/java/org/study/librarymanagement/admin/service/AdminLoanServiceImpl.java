package org.study.librarymanagement.admin.service;

import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.dto.LoanDto;
import org.study.librarymanagement.admin.mapper.AdminLoanMapper;

import java.util.List;
import java.util.Map;

@Service
public class AdminLoanServiceImpl implements AdminLoanService {

    private final AdminLoanMapper adminLoanMapper;

    public AdminLoanServiceImpl(AdminLoanMapper adminLoanMapper) {
        this.adminLoanMapper = adminLoanMapper;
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
        return adminLoanMapper.selectLoanList(type, keyword);
    }

    @Override
    public void returnLoan(Long loanId) {
        adminLoanMapper.updateReturn(loanId);
        adminLoanMapper.increaseBookStock(loanId);
    }

    @Override
    public void createLoan(String userEmail, String isbn) {
        Long userId = adminLoanMapper.findUserIdByEmail(userEmail);
        Long bookId = adminLoanMapper.findBookIdByIsbn(isbn);

        if (userId == null) {
            throw new IllegalArgumentException("존재하지 않는 회원 이메일입니다.");
        }
        if (bookId == null) {
            throw new IllegalArgumentException("존재하지 않는 ISBN입니다.");
        }

        adminLoanMapper.decreaseBookStock(bookId);
        adminLoanMapper.insertLoan(userId, bookId);
    }
}