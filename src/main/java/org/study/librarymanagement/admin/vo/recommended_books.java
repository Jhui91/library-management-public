package org.study.librarymanagement.admin.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class recommended_books {
    private String rec_id,
    book_id,
    rec_type,
    display_order,
    is_active,
    added_by,
    created_at ,
    fk_rec_book,
    fk_rec_admin;

}
