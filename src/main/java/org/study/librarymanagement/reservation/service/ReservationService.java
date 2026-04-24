package org.study.librarymanagement.reservation.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;
import org.study.librarymanagement.reservation.entity.Reservation;
import org.study.librarymanagement.reservation.mapper.ReservationMapper;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ReservationService {

    private static final int MAX_RESERVATIONS_PER_BOOK = 3;

    private final ReservationMapper reservationMapper;
    private final BookMapper bookMapper;

    public void requestReservation(Long userId, Long bookId) {
        Book book = bookMapper.findById(bookId);
        if (book == null) {
            throw new RuntimeException("도서를 찾을 수 없습니다.");
        }
        if (!"borrowed".equals(book.getStatus()) && !"reserved".equals(book.getStatus())) {
            throw new RuntimeException("예약 가능한 도서가 아닙니다. (대출 중이거나 예약 중인 도서만 예약 가능합니다.)");
        }
        if (reservationMapper.existsWaitingReservation(userId, bookId) > 0) {
            throw new RuntimeException("이미 예약 중인 도서입니다.");
        }

        int waitingCount = reservationMapper.countWaitingByBook(bookId);
        if (waitingCount >= MAX_RESERVATIONS_PER_BOOK) {
            throw new RuntimeException("해당 도서의 예약이 마감되었습니다. (최대 " + MAX_RESERVATIONS_PER_BOOK + "명)");
        }

        reservationMapper.insertWaitingReservation(userId, bookId);
        bookMapper.updateBookStatus(bookId, "reserved");
    }

    public void cancelReservation(Long userId, Long reserveId) {
        int updated = reservationMapper.cancelWaitingReservation(reserveId, userId);
        if (updated == 0) {
            // 대기(waiting) 취소 실패 → 대출가능(ready) 상태 취소 시도
            Reservation reservation = reservationMapper.findByReserveId(reserveId);
            if (reservation == null || !reservation.getUserId().equals(userId)) {
                throw new RuntimeException("취소 가능한 예약이 아닙니다.");
            }
            updated = reservationMapper.cancelReadyReservation(reserveId, userId);
            if (updated == 0) {
                throw new RuntimeException("취소 가능한 예약이 아닙니다.");
            }
            // ready 취소 후 다음 대기자 ready 처리 또는 도서 상태 복원
            Reservation nextWaiting = reservationMapper.findFirstWaitingByBookId(reservation.getBookId());
            if (nextWaiting != null) {
                reservationMapper.markReady(nextWaiting.getReserveId(), 3);
            } else {
                bookMapper.updateBookStatus(reservation.getBookId(), "available");
            }
        }
    }

    public List<Reservation> getMyReservations(Long userId) {
        List<Reservation> list = reservationMapper.findMyReservations(userId);
        for (Reservation r : list) {
            if ("waiting".equals(r.getStatus())) {
                int before = reservationMapper.countWaitingBefore(
                        r.getBookId(),
                        r.getReservedAt().toString(),
                        r.getReserveId()
                );
                r.setWaitRank(before + 1);
            } else {
                r.setWaitRank(0);
            }
        }
        return list;
    }

    public List<Reservation> getWaitingReservationsForAdmin() {
        return reservationMapper.findWaitingReservationsForAdmin();
    }

    public List<Reservation> getAllActiveReservationsForAdmin() {
        List<Reservation> list = reservationMapper.findAllActiveReservationsForAdmin();
        for (Reservation r : list) {
            if ("waiting".equals(r.getStatus())) {
                int before = reservationMapper.countWaitingBefore(
                        r.getBookId(),
                        r.getReservedAt().toString(),
                        r.getReserveId()
                );
                r.setWaitRank(before + 1);
            } else {
                r.setWaitRank(0);
            }
        }
        return list;
    }

    public void markReady(Long reserveId) {
        Reservation reservation = reservationMapper.findByReserveId(reserveId);
        if (reservation == null) {
            throw new RuntimeException("예약 정보를 찾을 수 없습니다.");
        }
        if (!"waiting".equals(reservation.getStatus())) {
            throw new RuntimeException("ready 처리 가능한 상태가 아닙니다.");
        }

        int updated = reservationMapper.markReady(reserveId, 3);
        if (updated == 0) {
            throw new RuntimeException("예약 ready 처리에 실패했습니다.");
        }
    }

    public void completeReservation(Long reserveId) {
        int updated = reservationMapper.completeReservation(reserveId);
        if (updated == 0) {
            throw new RuntimeException("예약 완료 처리에 실패했습니다.");
        }
    }

    public String getMyReservationStatusByBook(Long userId, Long bookId) {
        return reservationMapper.findMyReservationStatusByBook(userId, bookId);
    }

    public int getWaitingCountByBook(Long bookId) {
        return reservationMapper.countWaitingByBook(bookId);
    }
}
