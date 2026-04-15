package org.study.librarymanagement.loan.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;
import org.study.librarymanagement.loan.entity.Loan;
import org.study.librarymanagement.loan.mapper.LoanMapper;
import org.study.librarymanagement.reservation.entity.Reservation;
import org.study.librarymanagement.reservation.mapper.ReservationMapper;

import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class LoanService {

    private final LoanMapper loanMapper;
    private final BookMapper bookMapper;
    private final ReservationMapper reservationMapper;

    public void requestBorrow(Long userId, Long bookId) {
        Book book = bookMapper.findById(bookId);
        if (book == null) {
            throw new RuntimeException("도서를 찾을 수 없습니다.");
        }
        if (!"available".equals(book.getStatus())) {
            throw new RuntimeException("대출 가능한 도서가 아닙니다.");
        }
        if (loanMapper.existsActiveOrPendingLoan(userId, bookId) > 0) {
            throw new RuntimeException("이미 신청했거나 대출 중인 도서입니다.");
        }

        loanMapper.insertPendingLoan(userId, bookId);
    }

    public void requestBorrowFromReadyReservation(Long userId, Long reserveId) {
        Reservation reservation = reservationMapper.findByReserveId(reserveId);
        if (reservation == null || !reservation.getUserId().equals(userId)) {
            throw new RuntimeException("예약 정보를 찾을 수 없습니다.");
        }
        if (!"ready".equals(reservation.getStatus())) {
            throw new RuntimeException("대출 가능한 예약 상태가 아닙니다.");
        }

        loanMapper.insertPendingLoan(userId, reservation.getBookId());
    }

    public void extendLoan(Long userId, Long loanId) {
        Loan loan = loanMapper.findByLoanId(loanId);
        if (loan == null || !loan.getUserId().equals(userId)) {
            throw new RuntimeException("대출 정보를 찾을 수 없습니다.");
        }
        if (!"active".equals(loan.getStatus())) {
            throw new RuntimeException("대출 연장은 active 상태만 가능합니다.");
        }
        if (loan.getExtended() != null && loan.getExtended() == 1) {
            throw new RuntimeException("연장은 1회만 가능합니다.");
        }

        int updated = loanMapper.extendLoan(loanId);
        if (updated == 0) {
            throw new RuntimeException("대출 연장에 실패했습니다.");
        }
    }

    public List<Loan> getMyPendingLoans(Long userId) {
        return loanMapper.findMyPendingLoans(userId);
    }

    public List<Loan> getMyBorrowingLoans(Long userId) {
        return loanMapper.findMyActiveAndOverdueLoans(userId);
    }

    public List<Loan> getPendingLoansForAdmin() {
        return loanMapper.findPendingLoansForAdmin();
    }

    public void approveLoan(Long loanId) {
        Loan loan = loanMapper.findByLoanId(loanId);
        if (loan == null) {
            throw new RuntimeException("대출 정보를 찾을 수 없습니다.");
        }
        if (!"pending".equals(loan.getStatus())) {
            throw new RuntimeException("승인 가능한 상태가 아닙니다.");
        }

        int updated = loanMapper.approveLoan(loanId);
        if (updated == 0) {
            throw new RuntimeException("대출 승인에 실패했습니다.");
        }

        bookMapper.updateBookStatus(loan.getBookId(), "borrowed");
    }

    public void rejectLoan(Long loanId) {
        Loan loan = loanMapper.findByLoanId(loanId);
        if (loan == null) {
            throw new RuntimeException("대출 정보를 찾을 수 없습니다.");
        }
        if (!"pending".equals(loan.getStatus())) {
            throw new RuntimeException("반려 가능한 상태가 아닙니다.");
        }

        int deleted = loanMapper.rejectLoan(loanId);
        if (deleted == 0) {
            throw new RuntimeException("대출 반려에 실패했습니다.");
        }
    }

    public List<Loan> getAdminLoanList() {
        return loanMapper.findAdminLoanList();
    }

    public Map<String, Integer> getAdminLoanStatus() {
        return null;
        // return loanMapper.countAdminLoanStatus();
    }
}