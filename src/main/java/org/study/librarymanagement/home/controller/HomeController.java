package org.study.librarymanagement.home.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.study.librarymanagement.admin.dto.BookDto;
import org.study.librarymanagement.admin.service.AdminBookService;
import org.study.librarymanagement.event.service.EventService;
import org.study.librarymanagement.event.vo.EventVO;
import org.study.librarymanagement.home.mapper.WiseSayingMapper;
import org.study.librarymanagement.home.vo.WiseSayingVO;
import org.study.librarymanagement.notice.service.NoticeService;
import org.study.librarymanagement.notice.vo.NoticeVO;

import java.util.List;

@Slf4j
@Controller
public class HomeController {
    @Autowired
    private AdminBookService adminBookService;

    @Autowired
    private NoticeService noticeService;

    @Autowired
    private EventService eventService;

    @Autowired
    private WiseSayingMapper wiseSayingMapper;

    @GetMapping("/")
    public String home(Model model) {
        List<BookDto> bookList = adminBookService.getRecentBooks(4);
        List<NoticeVO> NoticeList = noticeService.getRecentNotices();
        List<EventVO> EventList = eventService.selectRecentEvents();
        WiseSayingVO wiseSaying = wiseSayingMapper.getRandomWiseSaying();
        model.addAttribute("newBookList", bookList);
        model.addAttribute("noticeList", NoticeList);
        model.addAttribute("upcomingEvents", EventList);
        model.addAttribute("wiseSaying", wiseSaying);
        return "book/home";
    }
}
