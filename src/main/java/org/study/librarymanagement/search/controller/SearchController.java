package org.study.librarymanagement.search.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.search.dto.SearchRequest;
import org.study.librarymanagement.search.service.SearchService;

import java.util.List;
import java.util.Map;

@RestController
@RequiredArgsConstructor
public class SearchController {

    private final SearchService searchService;

    // 검색 페이지 + 인기 검색어
    @GetMapping("/search")
    public Map<String, Object> searchPage() {
        return Map.of(
                "popularKeywords", searchService.getPopularKeywords()
        );
    }

    // 검색 결과
    @GetMapping("/search-results")
    public List<?> search(SearchRequest req) {
        return searchService.search(req);
    }
}