package org.study.librarymanagement.book.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.study.librarymanagement.book.dto.BookDetailResponse;
import org.study.librarymanagement.book.service.BookService;
import org.study.librarymanagement.report.service.AbsenceReportService;
import org.study.librarymanagement.user.vo.UserVO;
import org.study.librarymanagement.wishlist.service.WishBookService;

@Slf4j
@Controller
@RequiredArgsConstructor
public class BookPageController {

    private final BookService bookService;
    private final AbsenceReportService absenceReportService;
    private final WishBookService wishBookService;

    @GetMapping("/book/{bookId}/view")
    public String bookDetailPage(@PathVariable Long bookId, HttpSession session, Model model) {
        BookDetailResponse book = bookService.getBookDetail(bookId);
        model.addAttribute("book", book);

        UserVO uvo = (UserVO) session.getAttribute("uvo");
        if (uvo != null) {
            Long userId = Long.parseLong(uvo.getUserId());
            model.addAttribute("isInWishlist", wishBookService.isInWishlist(userId, bookId));
            model.addAttribute("myReport", absenceReportService.getLatestReportByUser(userId, bookId));
        } else {
            model.addAttribute("isInWishlist", false);
            model.addAttribute("myReport", null);
        }

        return "book/detail";
    }
}