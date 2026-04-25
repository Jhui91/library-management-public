package org.study.librarymanagement.loan.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.study.librarymanagement.admin.service.AdminNotificationService;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;
import org.study.librarymanagement.loan.entity.Loan;
import org.study.librarymanagement.loan.mapper.LoanMapper;
import org.study.librarymanagement.reservation.entity.Reservation;
import org.study.librarymanagement.reservation.mapper.ReservationMapper;
import org.study.librarymanagement.user.mapper.UserMapper;

import java.util.List;
import java.util.Map;

@Slf4j
@Service
@RequiredArgsConstructor
public class LoanService {

    private final LoanMapper loanMapper;
    private final BookMapper bookMapper;
    private final ReservationMapper reservationMapper;
    private final UserMapper userMapper;
    private final AdminNotificationService adminNotificationService;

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

        bookMapper.decreaseAvailableCopies(bookId);
        loanMapper.insertPendingLoan(userId, bookId);

        // 재고가 0이 되면 도서 상태를 borrowed로 변경 (다른 사람이 예약 신청 가능하도록)
        Book updated = bookMapper.findById(bookId);
        if (updated.getAvailableCopies() != null && updated.getAvailableCopies() == 0) {
            bookMapper.updateBookStatus(bookId, "borrowed");
        }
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
        // 예약 → 대출 신청 전환 시 재고 차감
        bookMapper.decreaseAvailableCopies(reservation.getBookId());
        // 중복 신청 방지: 예약 완료 처리
        reservationMapper.completeReservation(reservation.getReserveId());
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

    @Transactional
    public void returnLoan(Long userId, Long loanId) {
        Loan loan = loanMapper.findByLoanId(loanId);
        if (loan == null || !loan.getUserId().equals(userId)) {
            throw new RuntimeException("대출 정보를 찾을 수 없습니다.");
        }
        if (!"active".equals(loan.getStatus()) && !"overdue".equals(loan.getStatus())) {
            throw new RuntimeException("반납할 수 없는 상태입니다.");
        }

        int updated = loanMapper.returnLoan(loanId);
        if (updated == 0) {
            throw new RuntimeException("반납 처리에 실패했습니다.");
        }

        Book returnedBook = bookMapper.findById(loan.getBookId());
        bookMapper.increaseAvailableCopies(loan.getBookId());

        // 예약 대기자 1순위 → ready 처리
        Reservation waiting = reservationMapper.findFirstWaitingByBookId(loan.getBookId());
        if (waiting != null) {
            reservationMapper.markReady(waiting.getReserveId(), 3);
            bookMapper.updateBookStatus(loan.getBookId(), "reserved");
            try {
                String bookTitle = returnedBook != null ? returnedBook.getTitle() : "예약 도서";
                adminNotificationService.sendEventNotification(
                        waiting.getUserId().toString(), "reserve_ready",
                        "예약 도서 대출 신청 가능",
                        "'" + bookTitle + "' 도서가 반납되어 대출 신청이 가능합니다. 3일 내로 신청해 주세요.",
                        waiting.getReserveId().toString(), "reservation");
            } catch (Exception e) {
                log.warn("예약 준비 알림 발송 실패: {}", e.getMessage());
            }
        } else {
            bookMapper.updateBookStatus(loan.getBookId(), "available");
        }

        userMapper.updateCurrentLoanCount(userId);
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

        Book book = bookMapper.findById(loan.getBookId());
        if (book == null || (book.getAvailableCopies() != null && book.getAvailableCopies() < 0)) {
            throw new RuntimeException("대출 가능한 재고가 없습니다. 승인할 수 없습니다.");
        }

        String grade = userMapper.findGradeByUserId(loan.getUserId());
        int days = getLoanDays(grade);

        int updated = loanMapper.approveLoan(loanId, days);
        if (updated == 0) {
            throw new RuntimeException("대출 승인에 실패했습니다.");
        }

        bookMapper.updateBookStatus(loan.getBookId(), "borrowed");
        userMapper.updateCurrentLoanCount(loan.getUserId());

        try {
            String bookTitle = book.getTitle() != null ? book.getTitle() : "신청 도서";
            adminNotificationService.sendEventNotification(
                    loan.getUserId().toString(), "loan_approved",
                    "대출 신청 승인",
                    "'" + bookTitle + "' 도서 대출이 승인되었습니다. 반납 예정일을 확인해 주세요.",
                    loanId.toString(), "loan");
        } catch (Exception e) {
            log.warn("대출 승인 알림 실패: {}", e.getMessage());
        }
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
        // 재고 복구 후 도서 상태 확인
        Book book = bookMapper.findById(loan.getBookId());
        if (book.getAvailableCopies() != null && book.getAvailableCopies() > 0
                && "borrowed".equals(book.getStatus())) {
            bookMapper.updateBookStatus(loan.getBookId(), "available");
        }

        try {
            String bookTitle = book.getTitle() != null ? book.getTitle() : "신청 도서";
            adminNotificationService.sendEventNotification(
                    loan.getUserId().toString(), "loan_rejected",
                    "대출 신청 반려",
                    "'" + bookTitle + "' 도서 대출 신청이 반려되었습니다.",
                    loanId.toString(), "loan");
        } catch (Exception e) {
            log.warn("대출 반려 알림 실패: {}", e.getMessage());
        }
    }

    public List<Loan> getAdminLoanList() {
        return loanMapper.findAdminLoanList();
    }

    public Map<String, Integer> getAdminLoanStatus() {
        return null;
    }

    public String getMyLoanStatusByBook(Long userId, Long bookId) {
        return loanMapper.findMyLoanStatusByBook(userId, bookId);
    }

    public boolean hasPendingLoanForBook(Long bookId) {
        return loanMapper.countPendingLoansByBook(bookId) > 0;
    }

    public void syncOverdueStatus() {
        loanMapper.syncOverdueStatus();
    }
}
