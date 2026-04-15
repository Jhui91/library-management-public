package org.study.librarymanagement.admin.dto;

import lombok.Data;

@Data
public class BookDto {
    private String bookId,
            title,
            author ,
            publisher,
            pubdate ,
            isbn ,
            category ,
            callNumber ,
            location ,
            image ,
            link ,
            discount,
            description,
            materialType,
            status,
            totalCopies,
            availableCopies,
            loanCount,
            isDeleted ,
            createdAt;
}
