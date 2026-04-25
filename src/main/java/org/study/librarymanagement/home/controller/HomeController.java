package org.study.librarymanagement.home.controller;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.study.librarymanagement.admin.dto.BookDto;
import org.study.librarymanagement.admin.dto.RecommendedDto;
import org.study.librarymanagement.admin.service.AdminRecommendedService;
import org.study.librarymanagement.event.service.EventService;
import org.study.librarymanagement.event.vo.EventVO;
import org.study.librarymanagement.home.mapper.SlideMapper;
import org.study.librarymanagement.home.mapper.WiseSayingMapper;
import org.study.librarymanagement.home.vo.SlideVO;
import org.study.librarymanagement.home.vo.WiseSayingVO;
import org.study.librarymanagement.notice.service.NoticeService;
import org.study.librarymanagement.notice.vo.NoticeVO;

import java.util.List;

@Slf4j
@Controller
public class HomeController {
    @Autowired
    private AdminRecommendedService adminRecommendedService;

    @Autowired
    private NoticeService noticeService;

    @Autowired
    private EventService eventService;

    @Autowired
    private WiseSayingMapper wiseSayingMapper;

    @Autowired
    private SlideMapper slideMapper;

    @GetMapping("/")
    public String home(Model model) {
        List<RecommendedDto> newBookList = adminRecommendedService.getByType("new");
        List<RecommendedDto> recommendedBookList = adminRecommendedService.getByType("staff");
        List<NoticeVO> NoticeList = noticeService.getRecentNotices();
        List<EventVO> EventList = eventService.selectRecentEvents();
        WiseSayingVO wiseSaying = wiseSayingMapper.getRandomWiseSaying();
        List<SlideVO> slides = slideMapper.getActiveSlides();
        model.addAttribute("newBookList", newBookList);
        model.addAttribute("recommendedBookList", recommendedBookList);
        model.addAttribute("noticeList", NoticeList);
        model.addAttribute("upcomingEvents", EventList);
        model.addAttribute("wiseSaying", wiseSaying);
        model.addAttribute("slides", slides);
        return "book/home";
    }
}
