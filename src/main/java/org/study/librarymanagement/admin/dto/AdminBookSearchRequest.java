package org.study.librarymanagement.admin.dto;

import lombok.Data;

@Data
public class AdminBookSearchRequest {

    private String q;
    private String status;

    private int page = 1;
    private int size = 10;

    public int getOffset() {
        return (page - 1) * size;
    }
}