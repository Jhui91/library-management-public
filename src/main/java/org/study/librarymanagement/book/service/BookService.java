package org.study.librarymanagement.book.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.book.dto.BookDetailResponse;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;

import java.util.List;

@Service
@RequiredArgsConstructor
public class BookService {

    private final BookMapper bookMapper;

    // 📌 1. 여러 권 저장
    public void saveAll(List<Book> books) {

        for (Book book : books) {

            // 👉 ISBN 중복 체크 (선택 but 강력 추천)
            Book existing = bookMapper.findByIsbn(book.getIsbn());

            if (existing == null) {
                bookMapper.insert(book);
            }
        }
    }

    // 📌 2. 상세 조회
    public BookDetailResponse getBookDetail(Long bookId) {
        Book book = bookMapper.findById(bookId);

        if (book == null) {
            throw new RuntimeException("도서 없음: " + bookId);
        }

        return BookDetailResponse.of(book);
    }

    public Book getBookByIsbn(String isbn) {
        if (isbn == null || isbn.isBlank()) return null;
        Book book = bookMapper.findByIsbn(isbn);
        if (book != null && book.getIsDeleted() != null && book.getIsDeleted() == 1) return null;
        return book;
    }
}