package org.study.librarymanagement.book.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.report.service.AbsenceReportService;

import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/book")
public class BookReportController {

    private final AbsenceReportService absenceReportService;

    @PostMapping("/{id}/report")
    public Map<String, String> report(@PathVariable Long id,
                                      @RequestParam(required = false) String memo) {
        Long userId = 1L; // 임시
        absenceReportService.report(userId, id, memo);
        return Map.of("message", "서가 부재 신고가 접수되었습니다.");
    }
}