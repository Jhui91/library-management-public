package org.study.librarymanagement.report.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.report.entity.AbsenceReport;
import org.study.librarymanagement.report.mapper.AbsenceReportMapper;

import java.util.List;

@Service
@RequiredArgsConstructor
public class AbsenceReportService {

    private final AbsenceReportMapper absenceReportMapper;

    public void report(Long userId, Long bookId, String memo) {
        absenceReportMapper.insertReport(userId, bookId, memo);
    }

    public AbsenceReport getLatestReport(Long bookId) {
        return absenceReportMapper.findLatestByBookId(bookId);
    }

    public AbsenceReport getLatestReportByUser(Long userId, Long bookId) {
        return absenceReportMapper.findLatestByUserAndBook(userId, bookId);
    }

    public List<AbsenceReport> getMyReports(Long userId) {
        return absenceReportMapper.findMyReports(userId);
    }
}