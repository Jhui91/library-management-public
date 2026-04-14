package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.dto.RequestDto;

import java.util.List;

public interface AdminRequestService {
    int getPendingTotalCount();

    List<RequestDto> getRequestList(String status, String keyword);

    void approveRequest(Long requestId, String adminNote, Long adminUserId);

    void rejectRequest(Long requestId, String adminNote, Long adminUserId);

    void orderRequest(Long requestId, Long adminUserId);

    void completeRequest(Long requestId, Long linkedBookId, Long adminUserId);
}
