package org.study.librarymanagement.loan.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.loan.entity.Loan;

import java.util.List;
import java.util.Map;

@Mapper
public interface LoanMapper {

    void insertPendingLoan(@Param("userId") Long userId, @Param("bookId") Long bookId);

    Loan findByLoanId(Long loanId);

    List<Loan> findMyPendingLoans(Long userId);

    List<Loan> findMyActiveAndOverdueLoans(Long userId);

    int extendLoan(@Param("loanId") Long loanId);

    int existsActiveOrPendingLoan(@Param("userId") Long userId, @Param("bookId") Long bookId);

    int countCurrentLoansByUser(Long userId);

    List<Loan> findPendingLoansForAdmin();

    int approveLoan(@Param("loanId") Long loanId, @Param("days") int days);

    int rejectLoan(@Param("loanId") Long loanId);

    List<Loan> findAdminLoanList();

    String findMyLoanStatusByBook(@Param("userId") Long userId, @Param("bookId") Long bookId);

    int returnLoan(@Param("loanId") Long loanId);

    Long findUserIdByLoanId(@Param("loanId") Long loanId);

    int countPendingLoansByBook(@Param("bookId") Long bookId);

    void syncOverdueStatus();
}