package org.study.librarymanagement.admin.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class absence_reportsVO {
    private String report_id,
    user_id,
    book_id,
    memo,
    STATUS,
    approve_note ,
    reject_reason,
    processed_by,
    is_deleted,
    created_at,
    processed_at,
    fk_arep_user,
    fk_arep_book,
    fk_arep_admin;
}
