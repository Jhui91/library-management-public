package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.dto.BookDto;

import java.util.List;

public interface AdminBookService {
    int getTotalBookCount();
    int getNewBookCountThisMonth();
    List<BookDto> getRecentBooks(int limit);
}
