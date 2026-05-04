package org.study.librarymanagement.admin.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.study.librarymanagement.admin.dto.LoanDto;
import org.study.librarymanagement.admin.mapper.AdminLoanMapper;
import org.study.librarymanagement.admin.mapper.AdminNotificationMapper;
import org.study.librarymanagement.book.mapper.BookMapper;
import org.study.librarymanagement.reservation.entity.Reservation;
import org.study.librarymanagement.reservation.mapper.ReservationMapper;
import org.study.librarymanagement.user.mapper.UserMapper;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;

@Service
public class AdminLoanServiceImpl implements AdminLoanService {

    private final AdminLoanMapper adminLoanMapper;
    private final ReservationMapper reservationMapper;
    private final AdminNotificationMapper notificationMapper;
    private final BookMapper bookMapper;
    private final UserMapper userMapper;

    public AdminLoanServiceImpl(AdminLoanMapper adminLoanMapper,
                                ReservationMapper reservationMapper,
                                AdminNotificationMapper notificationMapper,
                                BookMapper bookMapper,
                                UserMapper userMapper) {
        this.adminLoanMapper = adminLoanMapper;
        this.reservationMapper = reservationMapper;
        this.notificationMapper = notificationMapper;
        this.bookMapper = bookMapper;
        this.userMapper = userMapper;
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
    public int getPendingCount() {
        return adminLoanMapper.countPending();
    }

    @Override
    public int getTotalCount() {
        return adminLoanMapper.countAllLoans();
    }

    @Override
    public List<LoanDto> getLoanList(String status, String keyword) {
        return adminLoanMapper.selectLoanList(status, keyword);
    }

    @Override
    public List<LoanDto> getPendingLoans() {
        return adminLoanMapper.selectPendingLoans();
    }

    @Override
    @Transactional
    public void returnLoan(Long loanId) {
        // 1. user_id 조회 (current_loan_count 갱신용)
        Long userId = adminLoanMapper.findUserIdByLoanId(loanId);

        // 2. 대출 반납 처리
        adminLoanMapper.updateReturn(loanId);

        // 3. book_id 조회 후 재고 증가
        Long bookId = adminLoanMapper.findBookIdByLoanId(loanId);
        adminLoanMapper.increaseBookStock(loanId);

        // 3. 예약 대기자 확인 (가장 먼저 신청한 1명)
        Reservation waiting = reservationMapper.findFirstWaitingByBookId(bookId);

        if (waiting != null) {
            // 4a. 예약 상태 → ready, 수령 기한 3일
            reservationMapper.markReady(waiting.getReserveId(), 3);

            // 4b. 도서 상태 → reserved (대기자가 픽업 대기 중)
            bookMapper.updateBookStatus(bookId, "reserved");

            // 4c. 알림 생성
            String expiredAt = LocalDate.now(ZoneId.of("Asia/Seoul")).plusDays(3)
                    .format(DateTimeFormatter.ofPattern("yyyy년 M월 d일"));
            notificationMapper.insertNotification(
                    String.valueOf(waiting.getUserId()),
                    "reserve_ready",
                    "예약 도서 대출 가능 안내",
                    "예약하신 도서가 반납되어 대출이 가능합니다. " + expiredAt + "까지 방문해 주세요.",
                    String.valueOf(waiting.getReserveId()),
                    "reservation"
            );
        } else {
            // 4b. 대기자 없음 → 도서 상태 → available
            bookMapper.updateBookStatus(bookId, "available");
        }

        // 5. current_loan_count 갱신
        if (userId != null) {
            userMapper.updateCurrentLoanCount(userId);
        }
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

        String grade = userMapper.findGradeByUserId(userId);
        int days = "associate".equals(grade) ? 7 : 14;

        adminLoanMapper.decreaseBookStock(bookId);
        adminLoanMapper.insertLoan(userId, bookId, days);
    }
}