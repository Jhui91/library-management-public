package org.study.librarymanagement.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.mapper.RequestMapper;

@Service
public class RequestServiceImpl implements RequestService {

    @Autowired
    private RequestMapper requestMapper;

    @Override
    public int getPendingTotalCount() {
        return requestMapper.countPendingRequests();
    }
}
