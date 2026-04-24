package org.study.librarymanagement.admin.dto;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class RequestDto {
    private Long requestId;
    private Long userId;

    private String userName;
    private String title;
    private String author;
    private String publisher;
    private String isbn;
    private String reason;

    private String status;
    private String adminNote;

    private Long processedBy;
    private Long linkedBookId;
    private Long existingBookId;

    private LocalDateTime createdAt;
    private LocalDateTime processedAt;
}
