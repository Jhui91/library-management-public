package org.study.librarymanagement.book.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.book.dto.BookDetailResponse;
import org.study.librarymanagement.book.service.BookService;
import org.study.librarymanagement.external.naver.NaverBookService;

@RestController
@RequiredArgsConstructor
@RequestMapping("/books")
public class BookController {

    private final NaverBookService naverService;
    private final BookService bookService;

    // 네이버 → DB 저장
    @PostMapping("/naver")
    public String fetchAndSave(@RequestParam String query) {
        bookService.saveAll(naverService.fetchBooks(query));
        return "저장 완료";
    }

    @GetMapping("/{bookId}")
    public BookDetailResponse getBook(@PathVariable Long bookId) {
        return bookService.getBookDetail(bookId);
    }
}