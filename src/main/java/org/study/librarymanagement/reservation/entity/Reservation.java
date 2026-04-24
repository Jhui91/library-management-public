package org.study.librarymanagement.reservation.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class Reservation {
    private Long reserveId;
    private Long userId;
    private Long bookId;

    private String status;
    private LocalDateTime reservedAt;
    private LocalDateTime expiredAt;
    private LocalDateTime cancelledAt;
    private Integer isDeleted;
    private LocalDateTime createdAt;

    // 화면용
    private String title;
    private String author;
    private String image;
    private String userName;
    private Integer waitRank;
}