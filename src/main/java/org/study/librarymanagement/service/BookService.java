package org.study.librarymanagement.service;

import org.study.librarymanagement.vo.booksVO;

import java.util.List;

public interface BookService {
    int getTotalBookCount();
    int getNewBookCountThisMonth();
    List<booksVO> getRecentBooks(int limit);
}
