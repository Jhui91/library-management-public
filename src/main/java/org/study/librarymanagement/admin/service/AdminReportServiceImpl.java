package org.study.librarymanagement.admin.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.study.librarymanagement.admin.dto.ReportDto;
import org.study.librarymanagement.admin.mapper.AdminReportMapper;
import org.study.librarymanagement.admin.vo.absence_reportsVO;

import java.util.List;

@Service
public class AdminReportServiceImpl implements AdminReportService {

    @Autowired
    private AdminReportMapper adminReportMapper;

    @Override
    public List<ReportDto> getReportList(String status) {
        return adminReportMapper.selectReportList(status);
    }

    @Override
    @Transactional
    public void approveReport(String reportId, String approveNote, String adminUserId) {
        adminReportMapper.updateApproved(reportId, approveNote, adminUserId);
        adminReportMapper.updateBookLost(reportId);
    }

    @Override
    @Transactional
    public void rejectReport(String reportId, String rejectReason, String adminUserId) {
        adminReportMapper.updateRejected(reportId, rejectReason, adminUserId);
    }
}
