package org.study.librarymanagement.book.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;

import java.util.List;

@Service
@RequiredArgsConstructor
public class BookService {

    private final BookMapper bookMapper;

    public void saveAll(List<Book> books) {
        for (Book b : books) {
            bookMapper.insert(b);
        }
    }
}