package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.mapper.AdminEventMapper;

import java.util.List;
import java.util.Map;

@Service
public class AdminEventServiceImpl implements AdminEventService {

    @Autowired
    private AdminEventMapper adminEventMapper;

    @Override
    public List<Map<String, Object>> getRecentNotices(int limit) {
        return adminEventMapper.selectRecentNotices(limit);
    }
}
