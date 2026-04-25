package org.study.librarymanagement.admin.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.study.librarymanagement.admin.dto.ReportDto;
import org.study.librarymanagement.admin.mapper.AdminReportMapper;
import org.study.librarymanagement.admin.vo.absence_reportsVO;

import java.util.List;

@Slf4j
@Service
public class AdminReportServiceImpl implements AdminReportService {

    @Autowired
    private AdminReportMapper adminReportMapper;
    @Autowired
    private AdminNotificationService adminNotificationService;

    @Override
    public List<ReportDto> getReportList(String status) {
        return adminReportMapper.selectReportList(status);
    }

    @Override
    @Transactional
    public void approveReport(String reportId, String approveNote, String adminUserId) {
        Long userId = adminReportMapper.findUserIdByReportId(reportId);
        adminReportMapper.updateApproved(reportId, approveNote, adminUserId);
        adminReportMapper.updateBookLost(reportId);

        if (userId != null) {
            try {
                String note = (approveNote != null && !approveNote.isBlank())
                        ? "사유: " + approveNote : "";
                adminNotificationService.sendEventNotification(
                        userId.toString(), "report_result",
                        "서가부재 신고 승인",
                        "신고하신 서가부재 신고가 승인되었습니다." + (note.isEmpty() ? "" : "\n" + note),
                        reportId, "report");
            } catch (Exception e) {
                log.warn("서가부재 승인 알림 실패 reportId={}: {}", reportId, e.getMessage());
            }
        }
    }

    @Override
    @Transactional
    public void rejectReport(String reportId, String rejectReason, String adminUserId) {
        Long userId = adminReportMapper.findUserIdByReportId(reportId);
        adminReportMapper.updateRejected(reportId, rejectReason, adminUserId);

        if (userId != null) {
            try {
                String reason = (rejectReason != null && !rejectReason.isBlank())
                        ? "사유: " + rejectReason : "";
                adminNotificationService.sendEventNotification(
                        userId.toString(), "report_result",
                        "서가부재 신고 반려",
                        "신고하신 서가부재 신고가 반려되었습니다." + (reason.isEmpty() ? "" : "\n" + reason),
                        reportId, "report");
            } catch (Exception e) {
                log.warn("서가부재 반려 알림 실패 reportId={}: {}", reportId, e.getMessage());
            }
        }
    }
}
