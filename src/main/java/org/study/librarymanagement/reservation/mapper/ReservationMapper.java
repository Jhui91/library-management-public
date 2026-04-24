package org.study.librarymanagement.reservation.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.study.librarymanagement.reservation.entity.Reservation;

import java.util.List;

@Mapper
public interface ReservationMapper {

    void insertWaitingReservation(@Param("userId") Long userId, @Param("bookId") Long bookId);

    Reservation findByReserveId(Long reserveId);

    List<Reservation> findMyReservations(Long userId);

    int cancelWaitingReservation(@Param("reserveId") Long reserveId, @Param("userId") Long userId);

    int cancelReadyReservation(@Param("reserveId") Long reserveId, @Param("userId") Long userId);

    int existsWaitingReservation(@Param("userId") Long userId, @Param("bookId") Long bookId);

    int countWaitingBefore(@Param("bookId") Long bookId, @Param("reservedAt") String reservedAt, @Param("reserveId") Long reserveId);

    Reservation findFirstWaitingByBookId(Long bookId);

    int countWaitingByBook(@Param("bookId") Long bookId);

    String findMyReservationStatusByBook(@Param("userId") Long userId, @Param("bookId") Long bookId);

    // 관리자용
    List<Reservation> findWaitingReservationsForAdmin();

    List<Reservation> findAllActiveReservationsForAdmin();

    int markReady(@Param("reserveId") Long reserveId, @Param("days") int days);

    int completeReservation(@Param("reserveId") Long reserveId);

}