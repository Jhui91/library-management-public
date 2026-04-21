package org.study.librarymanagement.book.controller;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import org.study.librarymanagement.report.service.AbsenceReportService;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/book")
public class BookReportController {

    private final AbsenceReportService absenceReportService;

    @PostMapping("/{id}/report")
    public Map<String, String> report(@PathVariable Long id,
                                      @RequestParam(required = false) String memo,
                                      HttpSession session) {
        UserVO uvo = (UserVO) session.getAttribute("uvo");
        if (uvo == null) {
            return Map.of("error", "로그인이 필요합니다.");
        }
        Long userId = Long.parseLong(uvo.getUserId());
        absenceReportService.report(userId, id, memo);
        return Map.of("message", "서가 부재 신고가 접수되었습니다.");
    }
}