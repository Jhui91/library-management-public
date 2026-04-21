package org.study.librarymanagement.report.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class AbsenceReport {
    private Long reportId;
    private Long userId;
    private Long bookId;
    private String memo;
    private String status;
    private String approveNote;
    private String rejectReason;
    private Long processedBy;
    private Integer isDeleted;
    private LocalDateTime createdAt;
    private LocalDateTime processedAt;

    private String bookTitle;
    private String bookImage;
}