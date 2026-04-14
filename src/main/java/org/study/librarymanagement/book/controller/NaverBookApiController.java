package org.study.librarymanagement.book.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.external.naver.NaverBookService;

import java.util.List;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/books")
public class NaverBookApiController {

    private final NaverBookService naverBookService;

    @GetMapping("/naver")
    public List<Book> searchNaver(@RequestParam String q,
                                  @RequestParam(required = false) String type) {
        return naverBookService.fetchBooks(q);
    }
}