package org.study.librarymanagement.search.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.search.dto.SearchRequest;
import org.study.librarymanagement.search.service.SearchService;

import java.util.List;
import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/search")
public class SearchController {

    private final SearchService searchService;

    @GetMapping("/results")
    public List<Book> search(SearchRequest req) {
        return searchService.search(req);
    }

    @GetMapping("/suggest")
    public List<Book> suggest(@RequestParam String keyword) {
        return searchService.suggest(keyword);
    }

    @GetMapping("/popular")
    public Map<String, Object> getPopular() {
        return Map.of(
                "popularKeywords", searchService.getPopularKeywords()
        );
    }
}