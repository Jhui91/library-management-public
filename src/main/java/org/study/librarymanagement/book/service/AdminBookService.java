package org.study.librarymanagement.book.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.book.dto.AdminBookSearchRequest;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class AdminBookService {

    private final BookMapper bookMapper;

    public Map<String, Object> getBookList(AdminBookSearchRequest req) {
        List<Book> list = bookMapper.findAdminBooks(req);
        int totalCount = bookMapper.countAdminBooks(req);
        int totalPages = (int) Math.ceil((double) totalCount / req.getSize());

        Map<String, Object> result = new HashMap<>();
        result.put("bookList", list);
        result.put("totalCount", totalCount);
        result.put("totalPages", totalPages);
        result.put("currentPage", req.getPage());

        return result;
    }

    public void insertBook(Book book) {
        bookMapper.insertAdminBook(book);
    }

    public Book getBook(Long bookId) {
        return bookMapper.findById(bookId);
    }

    public void updateBook(Book book) {
        bookMapper.updateAdminBook(book);
    }

    public void deleteBook(Long bookId) {
        bookMapper.softDeleteBook(bookId);
    }

    public void updateStatus(Long bookId, String status) {
        bookMapper.updateBookStatus(bookId, status);
    }

    public Book checkByIsbn(String isbn) {
        if (isbn == null || isbn.isBlank()) return null;
        Book book = bookMapper.findByIsbn(isbn);
        if (book != null && book.getIsDeleted() != null && book.getIsDeleted() == 1) return null;
        return book;
    }

    public void addCopy(Long bookId) {
        bookMapper.incrementCopies(bookId);
    }
}