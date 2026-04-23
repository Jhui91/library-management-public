package org.study.librarymanagement.book.entity;

import lombok.Data;

@Data
public class Book {

    private Long bookId;

    private String title;
    private String author;
    private String publisher;
    private String pubdate;
    private String isbn;

    private String category;
    private String callNumber;
    private String location;

    private Integer totalCopies;
    private Integer availableCopies;
    private Integer loanCount;

    private String materialType;
    private String status;

    private String image;
    private String link;
    private Integer discount;
    private String description;

    private Integer isDeleted;
    private String createdAt;
}