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
    @Autowired
    private AdminNotificationService adminNotificationService;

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
        notifyRequestUser(requestId, "book_request", "희망도서 신청 검토 완료",
                "신청하신 희망도서가 검토 완료되어 발주 예정입니다.");
    }

    @Override
    public void rejectRequest(Long requestId, String adminNote, Long adminUserId) {
        adminRequestMapper.updateRejected(requestId, adminNote, adminUserId);
        notifyRequestUser(requestId, "book_request", "희망도서 신청 반려",
                "신청하신 희망도서가 반려되었습니다. 사유: " + (adminNote != null ? adminNote : "관리자 검토 후 결정"));
    }

    @Override
    public void orderRequest(Long requestId, Long adminUserId) {
        adminRequestMapper.updateOrdered(requestId, adminUserId);
        notifyRequestUser(requestId, "book_request", "희망도서 발주 완료",
                "신청하신 희망도서가 발주되었습니다. 구비 완료 후 대출 가능합니다.");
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
                notifyRequestUser(requestId, "book_request", "희망도서 구비 완료",
                        "'" + bookInfo.getTitle() + "' 도서가 구비되었습니다. 이제 대출 신청이 가능합니다.");
                return;
            }
        }

        // 신규 등록
        bookMapper.insertRequestBook(bookInfo);
        adminRequestMapper.updateCompleted(requestId, linkedBookId, adminUserId);
        notifyRequestUser(requestId, "book_request", "희망도서 구비 완료",
                "'" + bookInfo.getTitle() + "' 도서가 새로 등록되었습니다. 이제 대출 신청이 가능합니다.");
    }

    private void notifyRequestUser(Long requestId, String type, String title, String message) {
        try {
            Long userId = adminRequestMapper.findUserIdByRequestId(requestId);
            if (userId != null) {
                adminNotificationService.sendEventNotification(
                        userId.toString(), type, title, message,
                        requestId.toString(), "book_request");
            }
        } catch (Exception e) {
            log.warn("희망도서 알림 발송 실패 requestId={}: {}", requestId, e.getMessage());
        }
    }
}
