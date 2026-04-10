package org.study.librarymanagement.admin.dto;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class LoanDto {

    private Long loanId;
    private Long userId;
    private Long bookId;

    private LocalDateTime loanDate;
    private LocalDateTime dueDate;
    private LocalDateTime returnedDate;

    private String status;


    private String email;
    private String title;
}
