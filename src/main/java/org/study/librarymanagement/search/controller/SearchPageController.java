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
    public String searchPage() {
        return "book/search";
    }

    @GetMapping("/search-results")
    public String searchResults(@ModelAttribute SearchRequest req, Model model) {
        List<Book> list = searchService.search(req);

        System.out.println("q = " + req.getQ());
        System.out.println("field = " + req.getField());
        System.out.println("bookList size = " + list.size());

        model.addAttribute("bookList", list);
        return "book/searchResults";
    }
}