package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.dto.BookDto;
import org.study.librarymanagement.admin.mapper.AdminBookMapper;

import java.util.List;
import java.util.Map;

@Service
public class AdminBookServiceImpl implements AdminBookService {

    @Autowired
    private AdminBookMapper adminBookMapper;

    @Override
    public int getTotalBookCount() {
        return adminBookMapper.countAll();
    }

    @Override
    public int getNewBookCountThisMonth() {
        return adminBookMapper.countNewThisMonth();
    }

    @Override
    public List<BookDto> getRecentBooks(int limit) {
        return adminBookMapper.getRecentBooks(limit);
    }

    @Override
    public List<Map<String, Object>> getBookCountByCategory() {
        return adminBookMapper.getBookCountByCategory();
    }
}
