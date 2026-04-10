package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.mapper.BookMapper;
import org.study.librarymanagement.admin.vo.booksVO;

import java.util.List;

@Service
public class BookServiceImpl implements BookService {

    @Autowired
    private BookMapper bookMapper;

    @Override
    public int getTotalBookCount() {
        return bookMapper.countAll();
    }

    @Override
    public int getNewBookCountThisMonth() {
        return bookMapper.countNewThisMonth();
    }

    @Override
    public List<booksVO> getRecentBooks(int limit) {
        return bookMapper.getRecentBooks(limit);
    }
}
