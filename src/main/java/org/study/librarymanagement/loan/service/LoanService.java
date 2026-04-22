package org.study.librarymanagement.loan.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;
import org.study.librarymanagement.loan.entity.Loan;
import org.study.librarymanagement.loan.mapper.LoanMapper;
import org.study.librarymanagement.reservation.entity.Reservation;
import org.study.librarymanagement.reservation.mapper.ReservationMapper;
import org.study.librarymanagement.user.mapper.UserMapper;

import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class LoanService {

    private final LoanMapper loanMapper;
    private final BookMapper bookMapper;
    private final ReservationMapper reservationMapper;
    private final UserMapper userMapper;

    private int getLoanLimit(String grade) {
        return "associate".equals(grade) ? 3 : 5;
    }

    private int getLoanDays(String grade) {
        return "associate".equals(grade) ? 7 : 14;
    }

    @Transactional
    public void requestBorrow(Long userId, Long bookId) {
        Book book = bookMapper.findById(bookId);
        if (book == null) {
            throw new RuntimeException("도서를 찾을 수 없습니다.");
        }
        if (!"available".equals(book.getStatus())) {
            throw new RuntimeException("대출 가능한 도서가 아닙니다.");
        }
        if (book.getAvailableCopies() == null || book.getAvailableCopies() <= 0) {
            throw new RuntimeException("현재 대출 신청 가능한 재고가 없습니다. 예약을 이용해 주세요.");
        }
        if (loanMapper.existsActiveOrPendingLoan(userId, bookId) > 0) {
            throw new RuntimeException("이미 신청했거나 대출 중인 도서입니다.");
        }

        String grade = userMapper.findGradeByUserId(userId);
        int limit = getLoanLimit(grade);
        int current = loanMapper.countCurrentLoansByUser(userId);
        if (current >= limit) {
            throw new RuntimeException("대출 한도(" + limit + "권)를 초과하였습니다. (현재 " + current + "권)");
        }

        // 재고 차감(신청 시 즉시) — 승인/거절로 확정 전까지 재고 선점
        bookMapper.decreaseAvailableCopies(bookId);
        loanMapper.insertPendingLoan(userId, bookId);
    }

    @Transactional
    public void requestBorrowFromReadyReservation(Long userId, Long reserveId) {
        Reservation reservation = reservationMapper.findByReserveId(reserveId);
        if (reservation == null || !reservation.getUserId().equals(userId)) {
            throw new RuntimeException("예약 정보를 찾을 수 없습니다.");
        }
        if (!"ready".equals(reservation.getStatus())) {
            throw new RuntimeException("대출 가능한 예약 상태가 아닙니다.");
        }

        String grade = userMapper.findGradeByUserId(userId);
        int limit = getLoanLimit(grade);
        int current = loanMapper.countCurrentLoansByUser(userId);
        if (current >= limit) {
            throw new RuntimeException("대출 한도(" + limit + "권)를 초과하였습니다.");
        }

        loanMapper.insertPendingLoan(userId, reservation.getBookId());
    }

    public void extendLoan(Long userId, Long loanId) {
        Loan loan = loanMapper.findByLoanId(loanId);
        if (loan == null || !loan.getUserId().equals(userId)) {
            throw new RuntimeException("대출 정보를 찾을 수 없습니다.");
        }
        if (!"active".equals(loan.getStatus())) {
            throw new RuntimeException("연체 중이거나 이미 반납된 도서는 연장할 수 없습니다.");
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

    @Transactional
    public void approveLoan(Long loanId) {
        Loan loan = loanMapper.findByLoanId(loanId);
        if (loan == null) {
            throw new RuntimeException("대출 정보를 찾을 수 없습니다.");
        }
        if (!"pending".equals(loan.getStatus())) {
            throw new RuntimeException("승인 가능한 상태가 아닙니다.");
        }

        String grade = userMapper.findGradeByUserId(loan.getUserId());
        int days = getLoanDays(grade);

        int updated = loanMapper.approveLoan(loanId, days);
        if (updated == 0) {
            throw new RuntimeException("대출 승인에 실패했습니다.");
        }

        bookMapper.updateBookStatus(loan.getBookId(), "borrowed");
    }

    @Transactional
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
        // 신청 시 차감한 재고 복구
        bookMapper.increaseAvailableCopies(loan.getBookId());
    }

    public List<Loan> getAdminLoanList() {
        return loanMapper.findAdminLoanList();
    }

    public Map<String, Integer> getAdminLoanStatus() {
        return null;
    }
}