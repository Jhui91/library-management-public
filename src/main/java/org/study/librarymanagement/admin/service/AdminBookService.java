package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.dto.BookDto;

import java.util.List;
import java.util.Map;

public interface AdminBookService {
    int getTotalBookCount();
    int getNewBookCountThisMonth();
    List<BookDto> getRecentBooks(int limit);

    List<Map<String, Object>> getBookCountByCategory();
}
