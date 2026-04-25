package org.study.librarymanagement.admin.dto;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class LoanDto {
    private Long loanId;
    private Long userId;
    private Long bookId;

    private String userName;
    private String bookTitle;
    private String author;
    private String isbn;

    private LocalDateTime loanDate;
    private LocalDateTime createdAt;
    private LocalDateTime dueDate;
    private LocalDateTime returnDate;

    private String status;
    private boolean overdue;
    private Integer overdueDays;
    private Integer remainingDays;
}
