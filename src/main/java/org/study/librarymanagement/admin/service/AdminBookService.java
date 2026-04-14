package org.study.librarymanagement.admin.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.dto.AdminBookSearchRequest;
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
}