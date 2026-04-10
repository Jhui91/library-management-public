package org.study.librarymanagement.admin.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class loansVO {
    private String	loan_id,
    user_id,
    book_id,
    loan_date,
    due_date,
    returned_date,
    extended,
    overdue_days,
    status,
    created_at,
    fk_loans_user,
    fk_loans_book;
}
