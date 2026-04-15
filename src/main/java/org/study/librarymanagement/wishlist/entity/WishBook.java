package org.study.librarymanagement.wishlist.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class WishBook {
    private Long wishId;
    private Long userId;
    private Long bookId;
    private LocalDateTime createdAt;

    // 화면용
    private String title;
    private String author;
    private String image;
    private String status;
}