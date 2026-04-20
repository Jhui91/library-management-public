package org.study.librarymanagement.request.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class BookRequest {
    private Long requestId;
    private Long userId;
    private String title;
    private String author;
    private String publisher;
    private String pubdate;
    private String isbn;
    private String image;
    private String link;
    private Integer discount;
    private String description;
    private String reason;
    private String status;
    private String adminNote;
    private Long processedBy;
    private Long linkedBookId;
    private LocalDateTime createdAt;
    private LocalDateTime processedAt;
}