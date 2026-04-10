package org.study.librarymanagement.search.dto;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class SearchRequest {
    private String q;        // 검색어
    private String field;    // title, author, publisher, isbn, all

    private String type;     // book, ebook...
    private Integer yearFrom;
    private Integer yearTo;
    private String category;

    private String sort;     // relevance, latest, title, author
    private Integer page = 0;
    private Integer size = 10;
}