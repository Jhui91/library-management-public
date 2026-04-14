package org.study.librarymanagement.report.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.study.librarymanagement.report.entity.AbsenceReport;
import org.study.librarymanagement.report.mapper.AbsenceReportMapper;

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
}