package org.study.librarymanagement.book.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.study.librarymanagement.book.dto.BookDetailResponse;
import org.study.librarymanagement.book.service.BookService;
import org.study.librarymanagement.report.service.AbsenceReportService;

@Controller
@RequiredArgsConstructor
public class BookPageController {

    private final BookService bookService;
    private final AbsenceReportService absenceReportService;


    @GetMapping("/book/{bookId}/view")
    public String bookDetailPage(@PathVariable Long bookId, Model model) {
        BookDetailResponse book = bookService.getBookDetail(bookId);
        model.addAttribute("book", book);
        model.addAttribute("latestReport", absenceReportService.getLatestReport(bookId));
        return "book/detail";
    }
}