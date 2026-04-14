package org.study.librarymanagement.loan.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.loan.entity.Loan;

import java.util.List;

@Mapper
public interface LoanMapper {

    void insertPendingLoan(@Param("userId") Long userId, @Param("bookId") Long bookId);

    Loan findByLoanId(Long loanId);

    List<Loan> findMyPendingLoans(Long userId);

    List<Loan> findMyActiveAndOverdueLoans(Long userId);

    int extendLoan(@Param("loanId") Long loanId);

    int existsActiveOrPendingLoan(@Param("userId") Long userId, @Param("bookId") Long bookId);
}