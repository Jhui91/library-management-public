package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.mapper.AdminRequestMapper;

@Service
public class AdminRequestServiceImpl implements AdminRequestService {

    @Autowired
    private AdminRequestMapper adminRequestMapper;

    @Override
    public int getPendingTotalCount() {
        return adminRequestMapper.countPendingRequests();
    }
}
