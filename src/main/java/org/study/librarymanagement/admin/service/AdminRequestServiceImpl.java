package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.dto.RequestDto;
import org.study.librarymanagement.admin.mapper.AdminRequestMapper;

import java.util.List;

@Service
public class AdminRequestServiceImpl implements AdminRequestService {

    @Autowired
    private AdminRequestMapper adminRequestMapper;

    @Override
    public int getPendingTotalCount() {
        return adminRequestMapper.countPendingRequests();
    }

    @Override
    public List<RequestDto> getRequestList(String status, String keyword) {
        return adminRequestMapper.selectRequestList(status, keyword);
    }

    @Override
    public void approveRequest(Long requestId, String adminNote, Long adminUserId) {
        adminRequestMapper.updateApproved(requestId, adminNote, adminUserId);
    }

    @Override
    public void rejectRequest(Long requestId, String adminNote, Long adminUserId) {
        adminRequestMapper.updateRejected(requestId, adminNote, adminUserId);
    }

    @Override
    public void orderRequest(Long requestId, Long adminUserId) {
        adminRequestMapper.updateOrdered(requestId, adminUserId);
    }

    @Override
    public void completeRequest(Long requestId, Long linkedBookId, Long adminUserId) {
        adminRequestMapper.updateCompleted(requestId, linkedBookId, adminUserId);
    }
}
