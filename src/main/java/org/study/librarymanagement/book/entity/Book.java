package org.study.librarymanagement.book.entity;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class Book {
    private Long id;
    private String title;
    private String author;
    private String publisher;
    private String isbn;
    private Integer pubdate;
    private String category;
    private String materialType;
    private String description;
    private String image;
}