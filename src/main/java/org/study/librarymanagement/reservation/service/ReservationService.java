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

    private final ReservationMapper reservationMapper;
    private final BookMapper bookMapper;

    public void requestReservation(Long userId, Long bookId) {
        Book book = bookMapper.findById(bookId);
        if (book == null) {
            throw new RuntimeException("도서를 찾을 수 없습니다.");
        }
        if (!"borrowed".equals(book.getStatus()) && !"reserved".equals(book.getStatus())) {
            throw new RuntimeException("예약 가능한 도서가 아닙니다.");
        }
        if (reservationMapper.existsWaitingReservation(userId, bookId) > 0) {
            throw new RuntimeException("이미 예약 중인 도서입니다.");
        }

        reservationMapper.insertWaitingReservation(userId, bookId);
        bookMapper.updateBookStatus(bookId, "reserved");
    }

    public void cancelReservation(Long userId, Long reserveId) {
        int updated = reservationMapper.cancelWaitingReservation(reserveId, userId);
        if (updated == 0) {
            throw new RuntimeException("취소 가능한 예약이 아닙니다.");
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

    public void markReady(Long reserveId) {
        Reservation reservation = reservationMapper.findByReserveId(reserveId);
        if (reservation == null) {
            throw new RuntimeException("예약 정보를 찾을 수 없습니다.");
        }
        if (!"waiting".equals(reservation.getStatus())) {
            throw new RuntimeException("ready 처리 가능한 상태가 아닙니다.");
        }

        int updated = reservationMapper.markReady(reserveId, 3); // 3일 보관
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

}