package org.study.librarymanagement.admin.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class reservationsVO {
    private String reserve_id,
            user_id,
            book_id,
            STATUS,
            reserved_at,
            expired_at,
            cancelled_at,
            is_deleted,
            created_at,
            fk_reserv_user,
            fk_reserv_book;
}