package org.study.librarymanagement.notice.controller;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import org.study.librarymanagement.notice.service.AdminNoticeService;
import org.study.librarymanagement.notice.vo.AdminNoticeVO;


import java.util.List;
@Slf4j
@Controller
@RequiredArgsConstructor
@RequestMapping("/admin/notices")
public class AdminNoticeController {

    private final AdminNoticeService noticeService; // @RequiredArgsConstructor 사용 시 final, @Autowired 제거

    /** 목록 조회 + 검색 (하나로 통합) */
    @GetMapping
    public String listNotices(@RequestParam(value = "q", defaultValue = "") String q,
                              Model model) {
        List<AdminNoticeVO> list = noticeService.searchNotices(q, "all", "latest", 100, 0);
        model.addAttribute("noticeList", list);
        return "admin/notices";
    }

    /** 수정 폼 진입 */
    @GetMapping("/{noticeId}/edit")
    public String editForm(@PathVariable Long noticeId, Model model) {
        AdminNoticeVO notice = noticeService.getNoticeById(noticeId);
        model.addAttribute("notice", notice);
        return "admin/noticesForm";  // /WEB-INF/views/admin/eventsForm.jsp
    }

    /** 등록 처리 */
    @PostMapping
    public String registerNotice(@ModelAttribute AdminNoticeVO noticeVO) {
        noticeService.insertNotice(noticeVO);
        return "redirect:/admin/notices";
    }

    /** 수정 처리 */
    @PostMapping("/update")
    public String update(@ModelAttribute AdminNoticeVO notice) {
        noticeService.updateNotice(notice);
        return "redirect:/admin/notices";
    }

    // 삭제: POST → DELETE 로 변경
    @DeleteMapping("/{noticeId}")
    public ResponseEntity<Void> delete(@PathVariable Long noticeId) {
        noticeService.deleteNotice(noticeId);
        return ResponseEntity.ok().build();
    }
}