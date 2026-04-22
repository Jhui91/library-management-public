package org.study.librarymanagement.search.dto;

import lombok.Data;

import java.util.ArrayList;
import java.util.List;

@Data
public class SearchRequest {
    private String q;
    private String field = "all";
    private List<String> type = new ArrayList<>();
    private Integer yearFrom;
    private Integer yearTo;
    private List<String> category = new ArrayList<>();
    private String sort = "relevance";

    private int page = 1;
    private int size = 10;

    public int getOffset() {
        return (page - 1) * size;
    }
}