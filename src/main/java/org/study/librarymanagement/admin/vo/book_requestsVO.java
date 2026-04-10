package org.study.librarymanagement.admin.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class book_requestsVO {
    private String request_id,
    user_id,
    title,
    author,
    publisher,
    pubdate,
    isbn,
    image,
    link,
    discount,
    reason,
    status,
    admin_note,
    processed_by,
    linked_book_id,
    created_at,
    processed_at,
    fk_breq_user,
    fk_breq_admin,
    fk_breq_book;
}
