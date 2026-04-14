package org.study.librarymanagement.notice.controller;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.study.librarymanagement.notice.service.NoticeService;
import org.study.librarymanagement.notice.vo.NoticeVO;

import java.util.List;

@Slf4j
@Controller
@RequiredArgsConstructor
@RequestMapping("/notices")
public class NoticeController {

    private final NoticeService noticeService;

    @GetMapping
    public String list(@RequestParam(value = "q",        defaultValue = "")       String q,
                       @RequestParam(value = "category",  defaultValue = "all")    String category,
                       @RequestParam(value = "sort",      defaultValue = "latest") String sort,
                       @RequestParam(value = "size",      defaultValue = "10")     int size,
                       @RequestParam(value = "page",      defaultValue = "1")      int page,
                       Model model) {

        int offset     = (page - 1) * size;
        int totalCount = noticeService.countNotices(q, category);
        int totalPages = (int) Math.ceil((double) totalCount / size);

        List<NoticeVO> list = noticeService.searchNotices(q, category, sort, size, offset);

        model.addAttribute("noticeList",  list);
        model.addAttribute("totalCount",  totalCount);
        model.addAttribute("totalPages",  totalPages);
        model.addAttribute("currentPage", page);
        model.addAttribute("startPage",   Math.max(1, page - 2));
        model.addAttribute("endPage",     Math.min(totalPages, page + 2));
        return "notice/list";
    }

    /* 상세 */
    @GetMapping("/{noticeId}")
    public String detail(@PathVariable Long noticeId, Model model) {
        noticeService.incrementViewCount(noticeId);
        model.addAttribute("notice",     noticeService.getNoticeById(noticeId));
        model.addAttribute("prevNotice", noticeService.getPrevNotice(noticeId));
        model.addAttribute("nextNotice", noticeService.getNextNotice(noticeId));
        return "notice/detail";
    }
    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("noticeList", noticeService.getRecentNotices());
        return "index";
    }
}