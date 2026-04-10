package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.mapper.AdminBookMapper;
import org.study.librarymanagement.admin.vo.booksVO;

import java.util.List;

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
    public List<booksVO> getRecentBooks(int limit) {
        return adminBookMapper.getRecentBooks(limit);
    }
}
