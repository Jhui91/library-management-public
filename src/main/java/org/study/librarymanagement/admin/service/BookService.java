package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.vo.booksVO;

import java.util.List;

public interface BookService {
    int getTotalBookCount();
    int getNewBookCountThisMonth();
    List<booksVO> getRecentBooks(int limit);
}
