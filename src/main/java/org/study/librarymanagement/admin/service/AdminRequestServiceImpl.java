package org.study.librarymanagement.admin.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.admin.dto.RequestDto;
import org.study.librarymanagement.admin.mapper.AdminRequestMapper;
import org.study.librarymanagement.book.entity.Book;
import org.study.librarymanagement.book.mapper.BookMapper;

import java.util.List;

@Slf4j
@Service
public class AdminRequestServiceImpl implements AdminRequestService {

    @Autowired
    private AdminRequestMapper adminRequestMapper;
    @Autowired
    private BookMapper bookMapper;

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
        Book bookInfo = adminRequestMapper.getBookInfo(requestId);

        if (bookInfo.getIsbn() != null && !bookInfo.getIsbn().isBlank()) {
            Book existing = bookMapper.findByIsbn(bookInfo.getIsbn());
            if (existing != null && (existing.getIsDeleted() == null || existing.getIsDeleted() == 0)) {
                // 수량 추가
                bookMapper.incrementCopies(existing.getBookId());
                adminRequestMapper.updateCompleted(requestId, existing.getBookId(), adminUserId);
                return;
            }
        }

        // 신규 등록
        bookMapper.insertRequestBook(bookInfo);
        adminRequestMapper.updateCompleted(requestId, linkedBookId, adminUserId);
    }
}
