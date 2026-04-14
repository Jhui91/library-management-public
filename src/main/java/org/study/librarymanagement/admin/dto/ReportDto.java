package org.study.librarymanagement.admin.dto;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class ReportDto {

    private Long reportId;
    private Long userId;
    private Long bookId;

    private String reporterName;
    private String bookTitle;

    private String memo;
    private String status;

    private String approveNote;
    private String rejectReason;

    private Long processedBy;

    private LocalDateTime createdAt;
    private LocalDateTime processedAt;
}
