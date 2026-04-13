package org.study.librarymanagement.search.dto;

import lombok.Data;

@Data
public class SearchRequest {

    private String q;        // 검색어
    private String field;    // title, author, publisher 등

    private String type;     // 자료 유형
    private Integer yearFrom;
    private Integer yearTo;
    private String category;

    private int page = 0;
    private int size = 10;
    private int offset;

    public int getOffset() {
        return page * size;
    }
}