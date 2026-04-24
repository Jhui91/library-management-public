package org.study.librarymanagement.mypage.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.service.BookService;
import org.study.librarymanagement.request.entity.BookRequest;
import org.study.librarymanagement.request.service.BookRequestService;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/mypage/requests")
public class MyRequestController {

    private final BookRequestService bookRequestService;
    private final BookService bookService;

    @GetMapping
    public String requests(Model model, HttpSession session) {
        UserVO uvo = (UserVO) session.getAttribute("uvo");
        Long userId = uvo != null ? Long.parseLong(uvo.getUserId()) : 1L;
        model.addAttribute("requestList", bookRequestService.getMyRequests(userId));
        return "mypage/requests";
    }

    @GetMapping("/isbn-check")
    @ResponseBody
    public ResponseEntity<?> isbnCheck(@RequestParam String isbn) {
        Book book = bookService.getBookByIsbn(isbn);
        if (book == null) {
            return ResponseEntity.ok(Map.of("exists", false));
        }
        boolean available = "available".equals(book.getStatus())
                && book.getAvailableCopies() != null && book.getAvailableCopies() > 0;
        return ResponseEntity.ok(Map.of(
                "exists", true,
                "bookId", book.getBookId(),
                "title", book.getTitle() != null ? book.getTitle() : "",
                "available", available,
                "status", book.getStatus() != null ? book.getStatus() : ""
        ));
    }

    @PostMapping
    @ResponseBody
    public Map<String, String> submit(@ModelAttribute BookRequest request, HttpSession session) {
        UserVO uvo = (UserVO) session.getAttribute("uvo");
        Long userId = uvo != null ? Long.parseLong(uvo.getUserId()) : 1L;
        bookRequestService.submitRequest(request, userId);
        return Map.of("message", "희망도서 신청이 완료되었습니다.");
    }
}