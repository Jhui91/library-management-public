package org.study.librarymanagement.loan.entity;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class Loan {
    private Long loanId;
    private Long userId;
    private Long bookId;

    private LocalDateTime loanDate;
    private LocalDateTime dueDate;
    private LocalDateTime returnedDate;

    private Integer extended;
    private Integer overdueDays;
    private Integer remainingDays;
    private String status;
    private LocalDateTime createdAt;

    private String userName;
    private String bookTitle;
    private String isbn;

    // 화면용
    private String title;
    private String author;
    private String image;
    private String location;
    private String callNumber;
}