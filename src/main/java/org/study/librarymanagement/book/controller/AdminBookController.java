package org.study.librarymanagement.book.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.book.dto.AdminBookSearchRequest;
import org.study.librarymanagement.book.service.AdminBookService;
import org.study.librarymanagement.book.entity.Book;

import java.util.Map;

@Controller
@RequiredArgsConstructor
@RequestMapping("/admin/books")
public class AdminBookController {

    private final AdminBookService adminBookService;

    // 1. 도서 목록 조회
    @GetMapping
    public String list(@ModelAttribute AdminBookSearchRequest req, Model model) {
        Map<String, Object> result = adminBookService.getBookList(req);

        model.addAttribute("bookList", result.get("bookList"));
        model.addAttribute("totalCount", result.get("totalCount"));
        model.addAttribute("totalPages", result.get("totalPages"));
        model.addAttribute("currentPage", result.get("currentPage"));
        model.addAttribute("req", req);

        return "admin/books";
    }

    // 2. 도서 등록 페이지
    @GetMapping("/new")
    public String newForm(Model model) {
        model.addAttribute("book", new Book());
        return "admin/bookForm";
    }

    // 2. 도서 등록 처리
    @PostMapping
    public String create(@ModelAttribute Book book) {
        adminBookService.insertBook(book);
        return "redirect:/admin/books";
    }

    // 3. 도서 수정 페이지
    @GetMapping("/{id}/edit")
    public String editForm(@PathVariable Long id, Model model) {
        model.addAttribute("book", adminBookService.getBook(id));
        return "admin/bookForm";
    }

    // 3. 도서 수정 처리
    @PostMapping("/{id}/edit")
    public String edit(@PathVariable Long id, @ModelAttribute Book book) {
        book.setBookId(id);
        adminBookService.updateBook(book);
        return "redirect:/admin/books";
    }

    // 4. 도서 삭제
    @DeleteMapping("/{id}")
    @ResponseBody
    public Map<String, String> delete(@PathVariable Long id) {
        adminBookService.deleteBook(id);
        return Map.of("message", "삭제되었습니다.");
    }

    // 5. 도서 상태 변경
    @PostMapping("/{id}/status")
    @ResponseBody
    public Map<String, String> updateStatus(@PathVariable Long id,
                                            @RequestParam String status) {
        adminBookService.updateStatus(id, status);
        return Map.of("message", "상태가 변경되었습니다.");
    }

    // 6. ISBN 중복 체크
    @GetMapping("/isbn-check")
    @ResponseBody
    public ResponseEntity<?> isbnCheck(@RequestParam String isbn) {
        Book existing = adminBookService.checkByIsbn(isbn);
        if (existing != null) {
            return ResponseEntity.ok(Map.of(
                    "exists", true,
                    "bookId", existing.getBookId(),
                    "title", existing.getTitle() != null ? existing.getTitle() : "",
                    "author", existing.getAuthor() != null ? existing.getAuthor() : "",
                    "totalCopies", existing.getTotalCopies() != null ? existing.getTotalCopies() : 0,
                    "availableCopies", existing.getAvailableCopies() != null ? existing.getAvailableCopies() : 0
            ));
        }
        return ResponseEntity.ok(Map.of("exists", false));
    }

    // 7. 수량 추가
    @PostMapping("/{id}/add-copy")
    @ResponseBody
    public ResponseEntity<Map<String, String>> addCopy(@PathVariable Long id) {
        adminBookService.addCopy(id);
        return ResponseEntity.ok(Map.of("message", "수량이 추가되었습니다."));
    }
}