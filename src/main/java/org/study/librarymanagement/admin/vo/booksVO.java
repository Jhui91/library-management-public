package org.study.librarymanagement.admin.vo;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor

public class booksVO {
    private String 	book_id,
    title,
    author ,
    publisher,
    pubdate ,
    isbn ,
    category ,
    call_number ,
    location ,
    image ,
    link ,
    discount,
    description,
    material_type,
    status,
    total_copies,
    available_copies,
    loan_count,
    is_deleted ,
    created_at;

}
