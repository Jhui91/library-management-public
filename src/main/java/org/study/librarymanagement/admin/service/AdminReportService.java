package org.study.librarymanagement.admin.service;

import org.study.librarymanagement.admin.dto.ReportDto;
import org.study.librarymanagement.admin.vo.absence_reportsVO;

import java.util.List;

public interface AdminReportService {
    List<ReportDto> getReportList(String status);

    void approveReport(String reportId, String approveNote, String adminUserId);

    void rejectReport(String reportId, String rejectReason, String adminUserId);
}
