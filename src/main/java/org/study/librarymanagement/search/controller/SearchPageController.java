package org.study.librarymanagement.search.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.search.dto.SearchRequest;
import org.study.librarymanagement.search.service.SearchService;

import java.util.List;

@Controller
@RequiredArgsConstructor
public class SearchPageController {

    private final SearchService searchService;

    @GetMapping("/search")
    public String searchPage(Model model) {
        model.addAttribute("popularKeywords", searchService.getPopularKeywords());
        return "book/search";
    }

    @GetMapping("/search-results")
    public String searchResults(@ModelAttribute SearchRequest req, Model model) {
        if (req.getField() == null || req.getField().isBlank()) req.setField("all");
        if (req.getSort() == null || req.getSort().isBlank()) req.setSort("relevance");
        if (req.getPage() < 1) req.setPage(1);

        List<Book> list = searchService.search(req);
        int totalCount = searchService.count(req);
        int totalPages = (int) Math.ceil((double) totalCount / req.getSize());

        model.addAttribute("bookList", list);
        model.addAttribute("totalCount", totalCount);
        model.addAttribute("totalPages", Math.max(totalPages, 1));
        model.addAttribute("currentPage", req.getPage());
        model.addAttribute("req", req);
        return "book/searchResults";
    }
}