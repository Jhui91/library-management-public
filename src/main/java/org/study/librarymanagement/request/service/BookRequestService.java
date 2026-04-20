package org.study.librarymanagement.request.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.request.entity.BookRequest;
import org.study.librarymanagement.request.mapper.BookRequestMapper;

import java.util.List;

@Service
@RequiredArgsConstructor
public class BookRequestService {

    private final BookRequestMapper bookRequestMapper;

    public void submitRequest(BookRequest request, Long userId) {
        request.setUserId(userId);
        request.setStatus("pending");
        bookRequestMapper.insertRequest(request);
    }

    public List<BookRequest> getMyRequests(Long userId) {
        return bookRequestMapper.findMyRequests(userId);
    }
}