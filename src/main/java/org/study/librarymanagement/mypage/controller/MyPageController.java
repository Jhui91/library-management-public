package org.study.librarymanagement.mypage.controller;

import jakarta.servlet.http.HttpSession;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.study.librarymanagement.admin.dto.BookDto;
import org.study.librarymanagement.mypage.service.MyPageService;
import org.study.librarymanagement.user.vo.UserVO;

import java.util.List;

@Slf4j
@Controller
public class MyPageController {
    @Autowired
    private MyPageService myPageService;

    @GetMapping("/mypage")
    public String myPage(HttpSession session, Model model) {
        UserVO uvo = (UserVO) session.getAttribute("uvo");
        List<BookDto> recentLoans = myPageService.getRecentLoans(uvo);
        model.addAttribute("loanCount", myPageService.getCountLoan(uvo));
        model.addAttribute("reserveCount", myPageService.getCountReserve(uvo));
        model.addAttribute("wishCount", myPageService.getCountWish(uvo));
        model.addAttribute("requestCount", myPageService.getCountRequest(uvo));
        model.addAttribute("recentLoans", recentLoans);
        model.addAttribute("uvo", uvo);
        return "/mypage/index";
    }

    @GetMapping("/mypage/profile")
    public String myPageProfile(HttpSession session, Model model) {
        try{
            String logInChk =  (String) session.getAttribute("logInChk");
            if (logInChk == null) {
                return "redirect:/user/login";
            }
        }catch(Exception e){
            model.addAttribute("logInChk","false");
            return "/mypage/index";
        }
        return "/mypage/profile";
    }
}
