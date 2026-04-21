package org.study.librarymanagement.admin.dto;

import lombok.Data;

@Data
public class AdminUserSearchRequest {
    private String q;
    private String role;
    private String status;
    private int page = 1;
    private int size = 20;

    public int getOffset() {
        return (page - 1) * size;
    }
}